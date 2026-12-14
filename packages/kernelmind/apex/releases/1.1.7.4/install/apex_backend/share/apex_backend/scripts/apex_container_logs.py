#!/usr/bin/env python3
"""Read legacy container logs without turning an absent container into an error."""

import json
import re
import selectors
import signal
import subprocess
import sys
import time

DOCKER = "/usr/bin/docker"


def missing_container(message: str, name: str) -> bool:
    return bool(re.fullmatch(
        rf"(?:Error(?: response from daemon)?: )?No such (?:object|container): {re.escape(name)}",
        message.strip(),
        flags=re.IGNORECASE,
    ))


def inspect_container(name: str) -> dict | None:
    result = subprocess.run([DOCKER, "inspect", name], capture_output=True, text=True, timeout=10)
    if result.returncode:
        if missing_container(result.stderr, name):
            return None
        raise RuntimeError(result.stderr.strip() or "Docker inspect failed")
    return (json.loads(result.stdout) or [None])[0]


def snapshot(name: str, lines: int) -> int:
    container = inspect_container(name)
    if container is None:
        return 0
    ident = container["Id"]
    result = subprocess.run([DOCKER, "logs", "--tail", str(lines), ident],
                            capture_output=True, text=True, timeout=30)
    if result.returncode and missing_container(result.stderr, ident):
        current = inspect_container(name)
        if current is None or current["Id"] != ident:
            return 0
    sys.stdout.write(result.stdout)
    if result.returncode:
        sys.stderr.write(result.stderr)
    else:
        # Docker uses stderr for the application's stderr, even on success.
        sys.stdout.write(result.stderr)
    return result.returncode


def follow_one(name: str, ident: str, lines: int) -> None:
    process = subprocess.Popen([DOCKER, "logs", "--follow", "--tail", str(lines), ident],
                               stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    missing_race = False
    stderr_pending = b""
    def forward_stderr(data: bytes) -> None:
        nonlocal missing_race
        if missing_container(data.decode(errors="replace"), ident):
            current = inspect_container(name)
            if current is None or current["Id"] != ident:
                missing_race = True
                return
        sys.stdout.buffer.write(data)
    try:
        with selectors.DefaultSelector() as selector:
            selector.register(process.stdout, selectors.EVENT_READ, "stdout")
            selector.register(process.stderr, selectors.EVENT_READ, "stderr")
            while selector.get_map():
                for key, _ in selector.select():
                    data = key.fileobj.read1(65536)
                    if not data:
                        selector.unregister(key.fileobj)
                        continue
                    if key.data == "stderr":
                        stderr_pending += data
                        while b"\n" in stderr_pending:
                            line, stderr_pending = stderr_pending.split(b"\n", 1)
                            forward_stderr(line + b"\n")
                    else:
                        sys.stdout.buffer.write(data)
                    sys.stdout.buffer.flush()
        result = process.wait()
        if stderr_pending:
            forward_stderr(stderr_pending)
        sys.stdout.buffer.flush()
        if result and missing_race:
            return
        if result:
            raise RuntimeError(f"Docker logs failed (exit {result})")
    finally:
        if process.poll() is None:
            process.terminate()
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()
        process.stdout.close()
        process.stderr.close()


def follow(name: str, lines: int) -> int:
    previous = None
    while True:
        container = inspect_container(name)
        if container is not None:
            # StartedAt changes when the same container is restarted.
            attachment = (container["Id"], container["State"]["StartedAt"])
            if attachment != previous:
                previous = attachment
                follow_one(name, container["Id"], lines)
        time.sleep(0.5)


def interrupt(_signum, _frame):
    raise KeyboardInterrupt


def main() -> int:
    signal.signal(signal.SIGTERM, interrupt)
    signal.signal(signal.SIGINT, interrupt)
    name, count, action = sys.argv[1:]
    try:
        return follow(name, int(count)) if action == "logs-follow" else snapshot(name, int(count))
    except KeyboardInterrupt:
        return 0
    except (OSError, ValueError, RuntimeError, KeyError, subprocess.SubprocessError) as exc:
        print(str(exc), file=sys.stderr, flush=True)
        return 1


if __name__ == "__main__":
    sys.exit(main())
