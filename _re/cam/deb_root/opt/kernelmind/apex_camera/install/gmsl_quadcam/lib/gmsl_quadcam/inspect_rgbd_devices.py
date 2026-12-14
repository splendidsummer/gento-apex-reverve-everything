#!/usr/bin/env python3
"""Read-only Thor D4xx discovery, short udev IMPORT helper, and rule installer.

Identity is the full OF port path, not the dynamic I2C bus number or video index.
Stream signatures below are verified on the vendor Thor d4xx/tegra-video driver.
They are ENUM_FMT signatures, NOT the UYVY request protocol used for capture.
"""
import argparse
import errno
import fcntl
import json
import os
from pathlib import Path
import re
import shutil
import signal
import stat
import struct
import subprocess
import sys
import tempfile
import time

ROOT = Path("/dev/rgbd_cam")
INSTALLED_HELPER = Path("/usr/local/libexec/apex-rgbd-udev.py")
INSTALLED_BINDINGS = Path("/etc/apex/rgbd-bindings.json")
RULES = Path("/etc/udev/rules.d/99-apex-rgbd.rules")
DS5 = re.compile(r"vi-output, DS5 mux ([0-9]+-[0-9a-fA-F]{4})")


def classify(record):
    """Only the observed vendor driver + fixed OF identity + unique stream."""
    if (record.get("driver") != "tegra-video" or
            record.get("i2c_driver") != "d4xx" or not record.get("of_path") or
            not DS5.fullmatch(record.get("card", "")) or
            not record.get("capture") or not record.get("streaming")):
        return None
    formats = set(record["formats"])
    # Reject changed/ambiguous driver contracts; never choose the first stream.
    if formats == {"YUYV"}:
        return "color"
    if formats == {"Z16 "}:
        return "depth"
    return None


def inspect(node):
    real = Path(os.path.realpath(node))
    if not re.fullmatch(r"video[0-9]+", real.name):
        raise ValueError(f"not a video node: {node}")
    sysnode = Path("/sys/class/video4linux") / real.name
    record = {"node": str(real), "name": (sysnode / "name").read_text().strip(),
              "index": (sysnode / "index").read_text().strip(),
              "sysfs_parent": os.path.realpath(sysnode / "device"),
              "serial": None, "of_path": None, "i2c_driver": None,
              "formats": [], "links": []}
    fd = os.open(real, os.O_RDONLY | os.O_NONBLOCK | os.O_CLOEXEC)
    try:
        device_stat = os.fstat(fd)
        if not stat.S_ISCHR(device_stat.st_mode):
            raise ValueError(f"not a character device: {node}")
        cap = bytearray(104)
        fcntl.ioctl(fd, 0x80685600, cap)
        decode = lambda data: data.split(b"\0", 1)[0].decode("ascii", "replace")
        record.update(driver=decode(cap[:16]), card=decode(cap[16:48]),
                      bus_info=decode(cap[48:80]), rdev=device_stat.st_rdev)
        caps, device_caps = struct.unpack_from("=II", cap, 84)
        caps = device_caps if caps & 0x80000000 else caps
        record.update(capture=bool(caps & 1), streaming=bool(caps & 0x04000000),
                      metadata=bool(caps & 0x00800000))
        if record["capture"]:
            for index in range(64):
                fmt = bytearray(64)
                struct.pack_into("=II", fmt, 0, index, 1)
                try:
                    fcntl.ioctl(fd, 0xc0405602, fmt)
                except OSError as exc:
                    if exc.errno == errno.EINVAL:
                        break
                    raise
                record["formats"].append(bytes(fmt[44:48]).decode("ascii", "replace"))
    finally:
        os.close(fd)
    match = DS5.fullmatch(record["card"])
    if match:
        record["i2c_device"] = match[1]
        i2c = Path("/sys/bus/i2c/devices") / match[1]
        record["i2c_driver"] = (i2c / "driver").resolve().name
        of = (i2c / "of_node").resolve(strict=True)
        record["of_path"] = "/" + str(of.relative_to("/sys/firmware/devicetree/base"))
    record["stream"] = classify(record)
    record["evidence"] = "OF port + d4xx/tegra-video + QUERYCAP + exact ENUM_FMT signature" if record["stream"] else "unmatched/metadata/IR/IMU; not eligible"
    return record


def inventory():
    records = []
    for node in sorted(Path("/sys/class/video4linux").glob("video[0-9]*")):
        try:
            record = inspect("/dev/" + node.name)
            props = subprocess.run(["udevadm", "info", "-q", "property", "-n", record["node"]],
                                   capture_output=True, text=True, timeout=3, check=True).stdout
            record["udev_properties"] = dict(line.split("=", 1) for line in props.splitlines() if "=" in line)
            record["links"] = record["udev_properties"].get("DEVLINKS", "").split()
            records.append(record)
        except (OSError, ValueError, subprocess.SubprocessError) as exc:
            records.append({"node": "/dev/" + node.name, "error": str(exc)})
    return records


def load_bindings(path):
    data = json.loads(Path(path).read_text())
    if set(data) != {"left", "right"} or data["left"] == data["right"]:
        raise ValueError("bindings must contain two different OF paths: left and right")
    for of_path in data.values():
        if not isinstance(of_path, str) or not re.fullmatch(r"/[A-Za-z0-9_@,./+-]+", of_path) or any(p in {"", ".", ".."} for p in of_path.split("/")[1:]):
            raise ValueError("invalid canonical OF path")
    return data


def select(records, bindings):
    selected = {}
    identities = set()
    for side, port in bindings.items():
        for stream in ("color", "depth"):
            matches = [r for r in records if r.get("of_path") == port and classify(r) == stream]
            if len(matches) != 1:
                raise ValueError(f"{side}/{stream}: expected one device on {port}, found {len(matches)}")
            record = matches[0]
            if record["rdev"] in identities:
                raise ValueError("device identity conflict in RGBD bindings")
            identities.add(record["rdev"])
            selected[f"{side}/{stream}"] = record
    return selected


def check_links(selected):
    for key, record in selected.items():
        link = ROOT / key
        info = link.stat()
        if not link.is_symlink() or not stat.S_ISCHR(info.st_mode) or info.st_rdev != record["rdev"]:
            raise ValueError(f"{link} does not point to the verified device {record['node']}")
        print(f"{link} -> {record['node']}  {record['of_path']}")


def generate_rules(bindings):
    lines = ["# Generated by inspect_rgbd_devices.py; fixed OF ports, never video indices.",
             'ACTION!="add|change", GOTO="apex_rgbd_end"',
             'SUBSYSTEM!="video4linux", GOTO="apex_rgbd_end"',
             'ATTR{name}!="vi-output, DS5 mux *", GOTO="apex_rgbd_end"',
             'ENV{APEX_RGBD_OF_PATH}="", ENV{APEX_RGBD_STREAM}=""',
             f'IMPORT{{program}}="/usr/bin/python3 {INSTALLED_HELPER} --udev /dev/%k"']
    for side, port in bindings.items():
        for stream in ("color", "depth"):
            lines.append(f'ENV{{APEX_RGBD_OF_PATH}}=="{port}", ENV{{APEX_RGBD_STREAM}}=="{stream}", SYMLINK+="rgbd_cam/{side}/{stream}"')
    return "\n".join(lines + ['LABEL="apex_rgbd_end"', ""])


def install_rules(bindings, records):
    selected = select(records, bindings)
    if os.geteuid() != 0:
        raise ValueError("--install requires sudo")
    # Serialize installs; udev itself owns alias creation/removal.
    lock = open("/run/lock/apex-rgbd-install.lock", "w")
    fcntl.flock(lock, fcntl.LOCK_EX)
    with tempfile.TemporaryDirectory(prefix="apex-rgbd-") as tmp:
        generated = Path(tmp) / RULES.name
        generated.write_text(generate_rules(bindings))
        subprocess.run(["udevadm", "verify", str(generated)], check=True)
        backup = Path("/etc/apex/rgbd-backups") / time.strftime("%Y%m%d-%H%M%S")
        backup.mkdir(parents=True, exist_ok=False)
        for target in (RULES, INSTALLED_HELPER, INSTALLED_BINDINGS):
            if target.exists():
                shutil.copy2(target, backup / target.name)
        INSTALLED_HELPER.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(Path(__file__).resolve(), INSTALLED_HELPER)
        os.chmod(INSTALLED_HELPER, 0o755)
        INSTALLED_BINDINGS.parent.mkdir(parents=True, exist_ok=True)
        INSTALLED_BINDINGS.write_text(json.dumps(bindings, indent=2) + "\n")
        os.chmod(INSTALLED_BINDINGS, 0o644)
        shutil.copyfile(generated, RULES)
        os.chmod(RULES, 0o644)
        subprocess.run(["udevadm", "control", "--reload-rules"], check=True)
        # Remove only aliases owned by this package before rebuilding them.
        for key in selected:
            link = ROOT / key
            if link.is_symlink():
                link.unlink()
        # change does not re-run the vendor DS5-mux subdevice add flow.
        for record in selected.values():
            sysnode = Path("/sys/class/video4linux") / Path(record["node"]).name
            subprocess.run(["udevadm", "trigger", "--action=change", str(sysnode)], check=True)
        subprocess.run(["udevadm", "settle", "--timeout=10"], check=True)
        check_links(select(inventory(), bindings))
        print(f"Installed {RULES}; backup directory: {backup}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", action="store_true")
    parser.add_argument("--udev", metavar="NODE", help="bounded, single-device IMPORT helper; no capture or scanning")
    parser.add_argument("--bindings", type=Path)
    parser.add_argument("--install", action="store_true", help="explicit system write; otherwise preview only")
    parser.add_argument("--check", action="store_true", help="verify all four aliases and unique identities")
    parser.add_argument("--wait", type=float, default=0, help="bounded check wait (max 120 seconds)")
    args = parser.parse_args()
    if args.udev:
        signal.signal(signal.SIGALRM, lambda *_: sys.exit(1))
        signal.alarm(2)
        record = inspect(args.udev)
        if record["stream"]:
            print("APEX_RGBD_OF_PATH=" + record["of_path"])
            print("APEX_RGBD_STREAM=" + record["stream"])
        return
    if not 0 <= args.wait <= 120:
        raise ValueError("--wait must be between 0 and 120 seconds")
    if (args.install or args.check) and not args.bindings:
        raise ValueError("--bindings is required")
    if args.check:
        bindings = load_bindings(args.bindings)
        deadline = time.monotonic() + args.wait
        while True:
            try:
                check_links(select(inventory(), bindings))
                return
            except (ValueError, OSError):
                if time.monotonic() >= deadline:
                    raise
                time.sleep(0.25)
    records = inventory()
    if args.bindings:
        bindings = load_bindings(args.bindings)
        select(records, bindings)
        if args.install:
            install_rules(bindings, records)
        else:
            print(generate_rules(bindings))
    elif args.json:
        print(json.dumps(records, indent=2))
    else:
        for record in records:
            print(f"{record['node']:16} {str(record.get('stream', '-')):7} {record.get('of_path') or '-'}  {record.get('error') or record.get('evidence')}")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        print(f"RGBD binding error: {exc}", file=sys.stderr)
        sys.exit(1)
