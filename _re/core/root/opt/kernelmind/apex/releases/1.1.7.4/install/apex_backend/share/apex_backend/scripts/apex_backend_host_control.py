#!/usr/bin/env python3
"""Restricted host-side controller for the fixed Apex Compose stack."""

from __future__ import annotations

import errno
import json
import os
import re
import select
import signal
import stat
import socket
import socketserver
import struct
import subprocess
import sys
import threading
from pathlib import Path
from typing import Any

try:
    from apex_backend.module_config_provider import ProviderRegistry
except ImportError:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    try:
        from apex_backend.module_config_provider import ProviderRegistry
    except ImportError:
        from module_config_provider import ProviderRegistry


SOCKET_PATH = os.environ.get(
    "APEX_HOST_CONTROL_SOCKET", "/run/apex-host-control/backend.sock"
)
ALLOWED_UID = int(os.environ.get("APEX_HOST_CONTROL_UID", "1000"))
APEXCTL = os.environ.get("APEX_CONTROL_COMMAND", "/usr/local/libexec/apex/apexctl")
ALLOWED_SERVICES = {"backend", "camera", "dnsmasq", "robot", "teleop", "tool"}
ALLOWED_ACTIONS = {"start", "stop", "restart", "status", "health"}
MODULE_NAME_RE = re.compile(r"^[a-z][a-z0-9_-]{0,63}$")


def send_message(stream: Any, payload: dict[str, Any]) -> None:
    stream.write((json.dumps(payload, separators=(",", ":")) + "\n").encode())
    stream.flush()


def run_command(command: list[str], timeout: int) -> dict[str, Any]:
    result = subprocess.run(
        command,
        capture_output=True,
        text=True,
        timeout=timeout,
        check=False,
    )
    return {
        "ok": result.returncode == 0,
        "returncode": result.returncode,
        "stdout": result.stdout,
        "stderr": result.stderr,
        "error": (result.stderr or result.stdout).strip() if result.returncode else "",
    }


def validate_service(value: Any) -> str:
    service = str(value or "")
    if not MODULE_NAME_RE.fullmatch(service):
        raise ValueError(f"Invalid module name: {service}")
    return service


class HostControlHandler(socketserver.StreamRequestHandler):
    def handle(self) -> None:
        try:
            peer = self.request.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED, 12)
            _, uid, _ = struct.unpack("3i", peer)
            if uid not in {0, ALLOWED_UID}:
                raise PermissionError(f"UID {uid} is not authorized")
            encoded = self.rfile.readline(2 * 1024 * 1024 + 1)
            if not encoded:
                return
            if len(encoded) > 2 * 1024 * 1024:
                raise ValueError("Host control request exceeds 2 MiB")
            request = json.loads(encoded)
            operation = request.get("op")
            if operation == "module_config":
                registry = ProviderRegistry(uid=ALLOWED_UID)
                result = ({"ok": True, "data": registry.discover()}
                          if request.get("action") == "discover"
                          else registry.invoke(request.get("module"), request.get("action"), request.get("payload")))
                send_message(self.wfile, {"ok": True, "provider_result": result})
            elif operation in {"module", "compose"}:
                self.handle_module(request)
            elif operation == "logs":
                self.handle_logs(request)
            elif operation == "permissions":
                send_message(
                    self.wfile,
                    {
                        "ok": True,
                        "ready": Path(APEXCTL).is_file(),
                        "mode": "compose-control-socket",
                        "socket": SOCKET_PATH,
                        "project": "apex",
                        "services": sorted(ALLOWED_SERVICES),
                    },
                )
            else:
                raise ValueError(f"Unsupported operation: {operation}")
        except (BrokenPipeError, ConnectionResetError):
            return
        except Exception as exc:
            try:
                send_message(self.wfile, {"ok": False, "error": str(exc)})
            except (BrokenPipeError, ConnectionResetError):
                return

    def handle_module(self, request: dict[str, Any]) -> None:
        action = str(request.get("action", ""))
        service = validate_service(request.get("service"))
        if action not in ALLOWED_ACTIONS | {"restart_async", "prepare_storage"}:
            raise ValueError(f"Module action is not allowlisted: {action}")
        if action == "prepare_storage":
            if service != "backend":
                raise ValueError("Storage preparation is allowed only for Backend configuration apply")
            result = run_command(
                ["/usr/bin/systemctl", "start", "apex-recording-storage.service"],
                timeout=50,
            )
            send_message(self.wfile, result)
            return
        if action == "restart_async":
            send_message(self.wfile, {"ok": True, "returncode": 0})
            subprocess.Popen(
                [APEXCTL, "restart", service],
                stdin=subprocess.DEVNULL,
                # Inherit the controller unit's stdout/stderr so a failed
                # post-response Backend rebuild is visible in journald.
                start_new_session=True,
            )
            return
        timeout = {"restart": 90, "status": 25, "health": 40}.get(action, 70)
        result = run_command([APEXCTL, action, service], timeout=timeout)
        if not result["ok"] and action in {"start", "stop", "restart"}:
            try:
                failure = json.loads(result["stdout"])
            except (json.JSONDecodeError, TypeError):
                failure = None
            if isinstance(failure, dict) and failure.get("ok") is False:
                status_code = failure.get("status_code")
                detail = failure.get("detail")
                if (type(status_code) is int and 400 <= status_code <= 599
                        and isinstance(detail, dict) and isinstance(detail.get("message"), str)):
                    result.update(status_code=status_code, detail=detail, error=detail["message"])
        if action in {"status", "health"} and result["ok"]:
            try:
                inspected = json.loads(result["stdout"])
                if isinstance(inspected, dict):
                    result["module_status" if action == "status" else "health"] = inspected
                else:
                    result["container"] = inspected[0] if inspected else {}
            except (json.JSONDecodeError, TypeError):
                result.update(ok=False, error="Invalid module status response")
        send_message(self.wfile, result)

    def handle_logs(self, request: dict[str, Any]) -> None:
        service = validate_service(request.get("service"))
        lines = max(1, min(int(request.get("lines", 100)), 2000))
        follow = bool(request.get("follow", False))
        if not follow:
            send_message(
                self.wfile,
                run_command([APEXCTL, "logs", service, str(lines)], timeout=30),
            )
            return
        process = subprocess.Popen(
            [APEXCTL, "logs-follow", service, str(lines)],
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            bufsize=0,
            start_new_session=True,
        )
        pending = b""
        recent: list[str] = []
        try:
            assert process.stdout is not None
            while True:
                readable, _, _ = select.select([self.request, process.stdout], [], [], 0.5)
                if self.request in readable:
                    # The subscriber sends one request; socket EOF releases idle logs.
                    return
                if process.stdout not in readable:
                    continue
                chunk = os.read(process.stdout.fileno(), 65536)
                pending += chunk
                lines = pending.split(b"\n")
                pending = lines.pop()
                if not chunk and pending:
                    lines.append(pending)
                    pending = b""
                for encoded in lines:
                    line = encoded.decode("utf-8", errors="replace")
                    recent = (recent + [line])[-5:]
                    send_message(self.wfile, {"ok": True, "type": "line", "line": line})
                if not chunk:
                    break
            result = process.wait()
            send_message(self.wfile, {
                "ok": result == 0,
                "type": "eof",
                "returncode": result,
                "error": ("\n".join(recent) or f"Log command exited with code {result}") if result else "",
            })
        finally:
            try:
                os.killpg(process.pid, signal.SIGTERM)
            except ProcessLookupError:
                pass
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                os.killpg(process.pid, signal.SIGKILL)
                process.wait()
            process.stdout.close()



class ThreadedUnixServer(socketserver.ThreadingMixIn, socketserver.UnixStreamServer):
    daemon_threads = True
    allow_reuse_address = True


def sd_notify(message: str) -> None:
    """Notify systemd without requiring python-systemd."""
    address = os.environ.get("NOTIFY_SOCKET")
    if not address:
        return
    if address.startswith("@"):
        address = "\0" + address[1:]
    with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as notifier:
        notifier.sendto(message.encode(), address)


def prepare_socket_path(path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.parent.chmod(0o755)
    try:
        existing = path.lstat()
    except FileNotFoundError:
        return
    if not stat.S_ISSOCK(existing.st_mode):
        raise RuntimeError(f"Refusing non-socket control path: {path}")
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as probe:
        probe.settimeout(0.5)
        try:
            probe.connect(str(path))
        except OSError as exc:
            if exc.errno != errno.ECONNREFUSED:
                raise RuntimeError(f"Unable to establish stale control socket: {path}") from exc
        else:
            raise RuntimeError(f"Refusing active control socket: {path}")
    current = path.lstat()
    if not stat.S_ISSOCK(current.st_mode) or (
        current.st_dev, current.st_ino
    ) != (existing.st_dev, existing.st_ino):
        raise RuntimeError(f"Control path changed during initialization: {path}")
    path.unlink()


def create_server() -> ThreadedUnixServer:
    if not os.path.isfile(APEXCTL) or not os.access(APEXCTL, os.X_OK):
        raise RuntimeError(f"Apex controller is unavailable: {APEXCTL}")
    path = Path(SOCKET_PATH)
    prepare_socket_path(path)
    server = ThreadedUnixServer(SOCKET_PATH, HostControlHandler)
    try:
        os.chmod(SOCKET_PATH, 0o660)
        os.chown(SOCKET_PATH, 0, int(os.environ.get("APEX_HOST_CONTROL_GID", "1000")))
        if not stat.S_ISSOCK(path.lstat().st_mode):
            raise RuntimeError(f"Control path is not a Unix socket: {path}")
    except Exception:
        server.server_close()
        raise
    return server


def main() -> int:
    if os.geteuid() != 0:
        print("apex_backend_host_control.py must run as root", file=sys.stderr)
        return 1
    server = None
    owned_socket = None
    path = Path(SOCKET_PATH)
    try:
        sd_notify("STATUS=Initializing host control socket")
        server = create_server()
        owned_socket = path.lstat()

        def stop_server(_signum: int, _frame: Any) -> None:
            sd_notify("STOPPING=1\nSTATUS=Stopping host control socket")
            threading.Thread(target=server.shutdown, daemon=True).start()

        signal.signal(signal.SIGTERM, stop_server)
        signal.signal(signal.SIGINT, stop_server)
        sd_notify("READY=1\nSTATUS=Host control socket ready")
        print(f"Host control socket READY: {SOCKET_PATH}", flush=True)
        server.serve_forever(poll_interval=0.25)
    except Exception as exc:
        print(f"Host control initialization/serving failed: {exc}", file=sys.stderr)
        return 1
    finally:
        if server is not None:
            server.server_close()
        if owned_socket is not None:
            try:
                current = path.lstat()
                # Never remove a replacement path belonging to another process.
                if stat.S_ISSOCK(current.st_mode) and (
                    current.st_dev, current.st_ino
                ) == (owned_socket.st_dev, owned_socket.st_ino):
                    path.unlink()
            except FileNotFoundError:
                pass
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
