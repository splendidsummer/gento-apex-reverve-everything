#!/usr/bin/env python3
"""Swap per-operator body-retarget scale factors in marvin_teleop's robot_param.yaml.

Each "user" (operator) has a hand-tuned `human_scale_table`: a per-segment
scale factor (head, pelvis, hips, knees, feet, shoulders, elbows, hands) that
the `per_segment` body retargeter applies when mapping tracked human keypoints
onto the robot. This script rewrites only the scale values inside the
`human_scale_table:` block of the deployed config for a chosen profile, leaving
every other line (comments, joint lists, mjcf path, support-frame params, the
`/VR_reader` section) byte-for-byte untouched.

Why regex and not a YAML round-trip: the file carries a large comment block and
several non-table keys that must survive, and PyYAML would reorder/drop them.
The edit is scoped to the `human_scale_table:` block and only rewrites the 14
known segment keys, so it stays reviewable via --diff / --dry-run / --preview.

Usage:
    set_human_scale_user.py                    # opens the graphical editor (default)
    set_human_scale_user.py --gui              # same, explicitly
    set_human_scale_user.py user2              # apply profile 'user2' headlessly (CLI)
    set_human_scale_user.py 2                  # apply profile #2 (CLI)
    set_human_scale_user.py --list             # print every profile + its values
    set_human_scale_user.py --guide            # print the customer-facing tuning guide
    set_human_scale_user.py --segments         # print each segment's meaning + suggested range
    set_human_scale_user.py user3 --preview    # current vs target table, no write
    set_human_scale_user.py user3 --diff       # unified diff, no write
    set_human_scale_user.py user3 --dry-run    # everything except the write
    set_human_scale_user.py user3 --file /path/to/robot_param.yaml
"""

from __future__ import annotations

import argparse
import difflib
import json
import os
import re
import sys
import tempfile
from pathlib import Path

# ---------------------------------------------------------------------------
# Where the deployed config lives on the robot. Override with --file or the
# HUMAN_SCALE_YAML environment variable when testing against a local copy.
# ---------------------------------------------------------------------------
DEFAULT_TARGET = "/opt/kernelmind/apex/install/marvin_teleop/share/marvin_teleop/config/luna_v2/robot_param.yaml"

# The 14 segments the per_segment retargeter scales. Only these keys, only
# inside the `human_scale_table:` block, are ever rewritten.
SCALE_KEYS = (
    "head",
    "pelvis",
    "left_hip",
    "right_hip",
    "left_knee",
    "right_knee",
    "left_foot",
    "right_foot",
    "left_shoulder",
    "right_shoulder",
    "left_elbow",
    "right_elbow",
    "left_hand",
    "right_hand",
)

# --- per-segment reference (含义 / 建议上下限) --------------------------------
#
# Each scale factor is a *multiplier* the `per_segment` retargeter applies when
# mapping tracked human keypoints onto the robot for that body segment:
#   * 1.0  = 与操作者本人比例 1:1（默认基准）
#   * >1.0 = 放大该段的动作幅度（动作更夸张、行程更大）
#   * <1.0 = 缩小/收紧该段的动作幅度（更稳、更收敛，适合精细作业）
#
# For every segment we document:
#   cn      中文名（用于界面显示）
#   meaning 一句话说明它控制哪个动作
#   up      调大（>1.0）之后的直观效果
#   down    调小（<1.0）之后的直观效果
#   min/max 建议的安全上下限（经验值）
#   risk    超出建议范围时可能出现的具体问题
# The `min`/`max` values are *suggested* safe tuning bounds (上下限). Going
# outside them is allowed (the GUI only warns, never blocks), but extreme values
# risk over-travel, self-collision, or oscillation on the real robot.
SEGMENT_META = {
    "head": {
        "cn": "头部",
        "meaning": "控制机器人头部跟随操作者点头、转头、侧倾的幅度",
        "up": "调大 → 点头/转头行程更大，头部动作更夸张",
        "down": "调小 → 头部更收敛，跟随更平稳、不易甩头",
        "min": 0.5, "max": 1.5,
        "risk": "过大易撞到头部限位或产生振荡；过小则头部几乎不跟随",
    },
    "pelvis": {
        "cn": "骨盆",
        "meaning": "控制机器人躯干核心（骨盆）跟随操作者腰/胯平移与旋转的幅度",
        "up": "调大 → 躯干晃动/转身更明显",
        "down": "调小 → 躯干更稳，适合精细作业",
        "min": 0.5, "max": 1.5,
        "risk": "过大易导致重心偏移过大、机体失稳；过小则转身迟钝",
    },
    "left_hip": {
        "cn": "左髋",
        "meaning": "控制左腿髋关节摆动（大腿前抬/外展）的幅度",
        "up": "调大 → 左腿跨步/侧抬更夸张",
        "down": "调小 → 左腿更收敛，步态更稳",
        "min": 0.5, "max": 1.5,
        "risk": "过大易超过髋关节限位或踢到物体；过小则步幅不足",
    },
    "right_hip": {
        "cn": "右髋",
        "meaning": "控制右腿髋关节摆动（大腿前抬/外展）的幅度",
        "up": "调大 → 右腿跨步/侧抬更夸张",
        "down": "调小 → 右腿更收敛，步态更稳",
        "min": 0.5, "max": 1.5,
        "risk": "过大易超过髋关节限位或踢到物体；过小则步幅不足",
    },
    "left_knee": {
        "cn": "左膝",
        "meaning": "控制左腿屈膝、蹬腿的幅度",
        "up": "调大 → 下蹲/蹬腿更深，动作更夸张",
        "down": "调小 → 屈膝更浅，行走更平稳",
        "min": 0.5, "max": 1.6,
        "risk": "过大易使膝关节过弯或蹬地过猛；过小则下蹲不足",
    },
    "right_knee": {
        "cn": "右膝",
        "meaning": "控制右腿屈膝、蹬腿的幅度",
        "up": "调大 → 下蹲/蹬腿更深，动作更夸张",
        "down": "调小 → 屈膝更浅，行走更平稳",
        "min": 0.5, "max": 1.6,
        "risk": "过大易使膝关节过弯或蹬地过猛；过小则下蹲不足",
    },
    "left_foot": {
        "cn": "左脚",
        "meaning": "控制左脚/踝抬脚、落地的幅度",
        "up": "调大 → 抬脚更高、步幅更大",
        "down": "调小 → 抬脚更浅、落地更柔和",
        "min": 0.5, "max": 1.5,
        "risk": "过大易抬脚过高失去平衡或踩踏过重；过小易拖脚",
    },
    "right_foot": {
        "cn": "右脚",
        "meaning": "控制右脚/踝抬脚、落地的幅度",
        "up": "调大 → 抬脚更高、步幅更大",
        "down": "调小 → 抬脚更浅、落地更柔和",
        "min": 0.5, "max": 1.5,
        "risk": "过大易抬脚过高失去平衡或踩踏过重；过小易拖脚",
    },
    "left_shoulder": {
        "cn": "左肩",
        "meaning": "控制左臂抬臂、前伸、外展的幅度",
        "up": "调大 → 手臂伸得更远、抬得更高",
        "down": "调小 → 手臂动作更收敛，避免碰触周围",
        "min": 0.5, "max": 1.5,
        "risk": "过大易超过肩关节限位或碰到障碍；过小则够不到目标",
    },
    "right_shoulder": {
        "cn": "右肩",
        "meaning": "控制右臂抬臂、前伸、外展的幅度",
        "up": "调大 → 手臂伸得更远、抬得更高",
        "down": "调小 → 手臂动作更收敛，避免碰触周围",
        "min": 0.5, "max": 1.5,
        "risk": "过大易超过肩关节限位或碰到障碍；过小则够不到目标",
    },
    "left_elbow": {
        "cn": "左肘",
        "meaning": "控制左小臂弯曲、伸展的幅度",
        "up": "调大 → 屈肘更明显、手部运动弧更大",
        "down": "调小 → 小臂更直，动作更收敛",
        "min": 0.5, "max": 1.6,
        "risk": "过大易超过肘关节限位或与躯干碰撞；过小则难以做屈臂动作",
    },
    "right_elbow": {
        "cn": "右肘",
        "meaning": "控制右小臂弯曲、伸展的幅度",
        "up": "调大 → 屈肘更明显、手部运动弧更大",
        "down": "调小 → 小臂更直，动作更收敛",
        "min": 0.5, "max": 1.6,
        "risk": "过大易超过肘关节限位或与躯干碰撞；过小则难以做屈臂动作",
    },
    "left_hand": {
        "cn": "左手",
        "meaning": "控制左手/腕动作的幅度",
        "up": "调大 → 手部动作更夸张（如示例 user2）",
        "down": "调小 → 手部更收敛，操作更精细",
        "min": 0.5, "max": 1.8,
        "risk": "过大易甩手、定位不准；过小则手部几乎不动",
    },
    "right_hand": {
        "cn": "右手",
        "meaning": "控制右手/腕动作的幅度",
        "up": "调大 → 手部动作更夸张（如示例 user2）",
        "down": "调小 → 手部更收敛，操作更精细",
        "min": 0.5, "max": 1.8,
        "risk": "过大易甩手、定位不准；过小则手部几乎不动",
    },
}


def segment_bounds(seg: str) -> str:
    """Return the suggested 'min ~ max' range for a segment, or '—' if unknown."""
    meta = SEGMENT_META.get(seg)
    if not meta:
        return "—"
    return f"{meta['min']:g} ~ {meta['max']:g}"


def segments_reference_text() -> str:
    """Build the full human-readable reference (含义/调大/调小/建议范围/越界风险)."""
    lines = [
        "各身体段 scale 参数说明",
        "=" * 72,
        "scale 是乘法系数：1.0 = 与操作者本人比例 1:1；>1.0 放大；<1.0 缩小/收紧。",
        "建议范围（上下限）为安全调试经验值：超出后不会被强制拦截，但会出现",
        "下方逐段列出的「越界风险」，请谨慎。",
        "",
    ]
    for seg in SCALE_KEYS:
        meta = SEGMENT_META.get(seg, {})
        lines.append(f"[{seg}]  {meta.get('cn', '')}")
        lines.append(f"    含义    : {meta.get('meaning', '')}")
        lines.append(f"    调大(>1): {meta.get('up', '')}")
        lines.append(f"    调小(<1): {meta.get('down', '')}")
        lines.append(f"    建议范围: {segment_bounds(seg)}")
        lines.append(f"    越界风险: {meta.get('risk', '')}")
        lines.append("")
    return "\n".join(lines)


def customer_guide_text() -> str:
    """Return the concise field-operator guide shown by ``--guide``."""
    return """人体动作幅度调整说明
========================

这些参数只有在机器人动作明显偏小、偏大或左右不一致时才需要调整。

参数含义
--------
1.0 = 1:1 跟随；大于 1.0 会放大动作；小于 1.0 会缩小动作。
人的手掌长度不需要填写。left_hand/right_hand 调整的是手柄相对身体参考点的移动幅度。

推荐起始值
----------
没有测量数据时从 1.0 开始。当前 Luna 示例中的 left_hand/right_hand 为 1.2，
表示手部动作放大约 20%。每次只调整 0.05~0.1，先低速测试。

按尺寸估算初始值
----------------
scale = 机器人对应距离 / 人体对应距离

例如人体肩到肘为 0.30 m、机器人对应距离为 0.27 m：
left_elbow = 0.27 / 0.30 = 0.90

手部应测量肘部或肩部到手柄/手腕的距离，不要只测手掌长度。
尺寸比例只是初始值，最终以机器人实际动作、限位和碰撞安全为准。

建议范围
--------
头、骨盆、髋、脚、肩：0.5~1.5
膝、肘：0.5~1.6
手：0.5~1.8
现场首次调试建议控制在 0.8~1.3。

修改流程
--------
1. 运行本脚本打开图形界面。
2. 选择配置或直接修改身体段数值。
3. 预览差异后写入 YAML；脚本会保留 .bak 备份。
4. 重启 teleop/ROS 服务后生效。
5. 低速、小幅度确认关节限位、碰撞和动作方向。

现场微调公式
------------
新值 = 当前值 × 期望动作幅度 / 实际动作幅度

恢复方法
--------
优先重新应用 user1 基线配置；也可以使用写入时生成的 robot_param.yaml.bak。
"""

# --- per-operator profiles ---------------------------------------------------
#
# A profile is a *partial* override: only the segments listed here are written;
# every segment not mentioned keeps its current value in the file. This keeps
# each profile terse and easy to reason about ("user2 just wants bigger hand
# tracking") rather than duplicating all 14 numbers.
#
# NOTE(operator): user2/user3/user4 below are illustrative placeholders.
# Replace their `overrides` with the real per-operator numbers.
# ---------------------------------------------------------------------------
PROFILES = {
    "user1": {
        "description": "默认基线（当前文件数值，可一键还原）",
        "overrides": {
            "head": 1.0,
            "pelvis": 1.0,
            "left_hip": 1.1,
            "right_hip": 1.1,
            "left_knee": 1.2,
            "right_knee": 1.2,
            "left_foot": 1.1,
            "right_foot": 1.1,
            "left_shoulder": 1.0,
            "right_shoulder": 1.0,
            "left_elbow": 1.2,
            "right_elbow": 1.2,
            "left_hand": 1.2,
            "right_hand": 1.2,
        },
    },
    "user2": {
        "description": "示例：手部放大（双手跟踪动作更夸张）",
        "overrides": {
            "left_hand": 1.5,
            "right_hand": 1.5,
            "left_elbow": 1.4,
            "right_elbow": 1.4,
        },
    },
    "user3": {
        "description": "示例：上半身收紧（头部/骨盆跟踪更稳）",
        "overrides": {
            "head": 0.8,
            "pelvis": 0.8,
            "left_shoulder": 0.9,
            "right_shoulder": 0.9,
        },
    },
    "user4": {
        "description": "示例：下肢放大（腿脚动作更明显）",
        "overrides": {
            "left_hip": 1.3,
            "right_hip": 1.3,
            "left_knee": 1.4,
            "right_knee": 1.4,
            "left_foot": 1.3,
            "right_foot": 1.3,
        },
    },
}

# Persisted profiles live in a small JSON file so the GUI's "save profile"
# survives restarts without editing this script. A saved profile with the same
# name as a built-in one replaces it; a new name is added alongside them.
PROFILES_FILE = Path(os.environ.get(
    "HUMAN_SCALE_PROFILES_FILE",
    str(Path(__file__).resolve().parent / "human_scale_profiles.json"),
))


def _load_json_profiles() -> dict:
    """Read the persisted profiles file; {} if missing or unreadable."""
    try:
        data = json.loads(PROFILES_FILE.read_text())
    except FileNotFoundError:
        return {}
    except (json.JSONDecodeError, OSError) as e:
        print(f"warning: could not read {PROFILES_FILE}: {e}", file=sys.stderr)
        return {}
    return data if isinstance(data, dict) else {}


def _write_json_profiles(data: dict) -> None:
    """Atomically write the persisted profiles file, creating its directory."""
    PROFILES_FILE.parent.mkdir(parents=True, exist_ok=True)
    write_file(PROFILES_FILE, json.dumps(data, indent=2, ensure_ascii=False) + "\n", backup=False)


def load_user_profiles() -> None:
    """Merge persisted profiles into PROFILES, applying any delete-tombstones."""
    data = _load_json_profiles()
    for name, entry in data.items():
        if name == "__deleted__":
            continue
        if isinstance(entry, dict) and isinstance(entry.get("overrides"), dict):
            PROFILES[name] = {
                "description": entry.get("description", ""),
                "overrides": entry["overrides"],
            }
    for name in data.get("__deleted__", []):
        PROFILES.pop(name, None)


def save_profile(name: str, overrides: dict, description: str = "") -> None:
    """Persist one profile to the JSON file and merge it into PROFILES."""
    data = _load_json_profiles()
    data[name] = {"description": description, "overrides": overrides}
    deleted = data.get("__deleted__", [])
    if name in deleted:          # a tombstoned profile is now alive again
        deleted.remove(name)
    _write_json_profiles(data)
    PROFILES[name] = {"description": description, "overrides": overrides}


def delete_profile(name: str) -> None:
    """Remove a profile, tombstoning it so built-ins stay deleted on reload."""
    data = _load_json_profiles()
    data.pop(name, None)
    deleted = data.setdefault("__deleted__", [])
    if name not in deleted:
        deleted.append(name)
    _write_json_profiles(data)
    PROFILES.pop(name, None)


# --- line parsing ------------------------------------------------------------

TABLE_RE = re.compile(r"^(\s*)human_scale_table\s*:\s*$")
SCALE_RE = re.compile(r"^(\s*)([A-Za-z_][A-Za-z0-9_]*)\s*:\s*([0-9.eE+\-]+)(.*)$")


def _is_blank_or_comment(line: str) -> bool:
    stripped = line.strip()
    return not stripped or stripped.startswith("#")


def _indent(line: str) -> int:
    return len(line) - len(line.lstrip())


def fmt_num(value) -> str:
    """Render a number without surprising float noise (1.2 -> '1.2', 1.0 -> '1.0')."""
    if isinstance(value, float):
        return repr(value)
    return str(value)


def read_scales(text: str) -> dict[str, str]:
    """Parse the *current* scale values out of the raw text, keyed by segment."""
    scales: dict[str, str] = {}
    in_table = False
    table_indent = 0
    for line in text.splitlines():
        m = TABLE_RE.match(line)
        if m:
            in_table = True
            table_indent = len(m.group(1))
            continue
        if not in_table:
            continue
        if _is_blank_or_comment(line):
            continue
        if _indent(line) <= table_indent:
            in_table = False          # left the human_scale_table block
            continue
        s = SCALE_RE.match(line)
        if s and s.group(2) in SCALE_KEYS:
            scales[s.group(2)] = s.group(3)
    return scales


def apply_overrides(text: str, overrides: dict[str, object]) -> tuple[str, int]:
    """Return (new_text, n_changed) with only the requested scale values rewritten."""
    lines = text.splitlines()
    out: list[str] = []
    in_table = False
    table_indent = 0
    n_changed = 0

    for line in lines:
        m = TABLE_RE.match(line)
        if m:
            in_table = True
            table_indent = len(m.group(1))
            out.append(line)
            continue

        replacement = None
        if in_table:
            if not _is_blank_or_comment(line) and _indent(line) <= table_indent:
                in_table = False
            else:
                s = SCALE_RE.match(line)
                if s and s.group(2) in overrides:
                    new_val = fmt_num(overrides[s.group(2)])
                    replacement = f"{s.group(1)}{s.group(2)}: {new_val}{s.group(4)}"

        if replacement is not None and replacement != line:
            out.append(replacement)
            n_changed += 1
        else:
            out.append(line)

    return "\n".join(out) + "\n", n_changed


def write_file(path: Path, text: str, backup: bool = True) -> None:
    """Atomically replace `path` with `text`, keeping its mode and an optional .bak."""
    if backup:
        path.with_suffix(path.suffix + ".bak").write_text(path.read_text())
    # mkstemp creates 0600, which would strip group/other read from the config.
    orig_mode = (path.stat().st_mode & 0o7777) if path.exists() else 0o644
    fd, tmp = tempfile.mkstemp(dir=str(path.parent), prefix=".human_scale_", suffix=".tmp")
    try:
        with os.fdopen(fd, "w") as fh:
            fh.write(text)
        os.chmod(tmp, orig_mode)
        os.replace(tmp, path)
    finally:
        if os.path.exists(tmp):
            os.unlink(tmp)


# --- presentation ------------------------------------------------------------

class C:
    RESET = "\033[0m"
    BOLD = "\033[1m"
    DIM = "\033[2m"
    GREEN = "\033[32m"
    YELLOW = "\033[33m"
    RED = "\033[31m"
    CYAN = "\033[36m"


def colorize(enabled: bool):
    def _wrap(color, s):
        return f"{color}{s}{C.RESET}" if enabled else s
    return _wrap


def print_preview(current: dict[str, str], target: dict[str, object], wrap):
    """Print a current -> target table, highlighting the segments that change."""
    segments = [k for k in SCALE_KEYS if k in current or k in target]

    name_w = max(14, *(len(k) for k in segments)) if segments else 14
    header = f"{'segment':<{name_w}} scale"
    print(wrap(C.BOLD, header))
    print("-" * len(header))
    for seg in segments:
        old = current.get(seg)
        new = fmt_num(target[seg]) if seg in target else None
        if new is not None and new != old:
            cell = "{} → {}".format(old or "—", new)
            print(f"{seg:<{name_w}} {wrap(C.GREEN, cell)}")
        else:
            print(f"{seg:<{name_w}} {wrap(C.DIM, old or '—')}")


def print_segments(wrap):
    """Print the full reference: every segment's meaning, effects, and range."""
    print(segments_reference_text())


def print_profiles(wrap):
    print(wrap(C.BOLD, "Available profiles:"))
    for i, (name, prof) in enumerate(PROFILES.items(), 1):
        print(f"  [{i}] {name:<7} {prof['description']}")
        bits = ", ".join(f"{k}={fmt_num(v)}" for k, v in prof["overrides"].items())
        print(f"       {wrap(C.DIM, bits)}")


def resolve_profile(token: str | None) -> str:
    """Resolve an arg / interactive answer to a profile key (or raise)."""
    if token is None:
        print_profiles(lambda c, s: s)
        token = input("\nPick a user (1-4 or name): ").strip()

    if token in PROFILES:
        return token
    if token.isdigit():
        keys = list(PROFILES.keys())
        idx = int(token)
        if 1 <= idx <= len(keys):
            return keys[idx - 1]
    # case-insensitive fallback
    lower = token.lower()
    for key in PROFILES:
        if key.lower() == lower:
            return key
    raise SystemExit(f"Unknown profile '{token}'. Use one of: {', '.join(PROFILES)}")


# --- main --------------------------------------------------------------------

def main() -> int:
    ap = argparse.ArgumentParser(
        description="Rewrite per-operator body-retarget scale factors in robot_param.yaml.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__,
    )
    ap.add_argument("profile", nargs="?", default=None, help="user1..user4 (or index 1-4)")
    ap.add_argument("--file", default=os.environ.get("HUMAN_SCALE_YAML", DEFAULT_TARGET),
                    help="path to robot_param.yaml (default: deployed path or $HUMAN_SCALE_YAML)")
    ap.add_argument("--list", action="store_true", help="list profiles and exit")
    ap.add_argument("--guide", action="store_true",
                    help="print the concise field-operator tuning guide, then exit")
    ap.add_argument("--segments", action="store_true",
                    help="print each segment's meaning and suggested range, then exit")
    ap.add_argument("--preview", action="store_true", help="print current vs target, no write")
    ap.add_argument("--diff", action="store_true", help="print unified diff, no write")
    ap.add_argument("--dry-run", action="store_true", help="do everything except write")
    ap.add_argument("--no-backup", action="store_true", help="don't write a .bak before editing")
    ap.add_argument("--gui", action="store_true", help="open the graphical editor (tkinter; this is the default)")
    args = ap.parse_args()

    load_user_profiles()
    wrap = colorize(sys.stdout.isatty())

    if args.list:
        print_profiles(wrap)
        return 0

    if args.guide:
        print(customer_guide_text())
        return 0

    if args.segments:
        print_segments(wrap)
        return 0

    # GUI is the default: a bare invocation (no profile, no CLI mode flag)
    # opens the editor. Pass a profile positionally, or --diff/--preview/
    # --dry-run, to use the headless CLI instead.
    cli_mode = any((args.preview, args.diff, args.dry_run))
    if args.gui or (not cli_mode and args.profile is None):
        return gui_main(args)

    key = resolve_profile(args.profile)
    overrides = PROFILES[key]["overrides"]

    path = Path(args.file)
    if not path.is_file():
        raise SystemExit(f"error: config not found at {path}")

    original = path.read_text()
    current = read_scales(original)

    if args.preview:
        print(wrap(C.BOLD, f"Target: {path}"))
        print(wrap(C.CYAN, f"Profile: {key} — {PROFILES[key]['description']}\n"))
        print_preview(current, overrides, wrap)
        return 0

    new_text, n_changed = apply_overrides(original, overrides)

    if args.diff:
        diff = difflib.unified_diff(
            original.splitlines(), new_text.splitlines(),
            fromfile=str(path), tofile=f"{path} ({key})", lineterm="",
        )
        sys.stdout.write("\n".join(diff))
        return 0

    if n_changed == 0:
        print(wrap(C.YELLOW, f"No scale values matched for profile '{key}' — nothing to change."))
        return 0

    print(wrap(C.BOLD, f"Applying profile '{key}' — {PROFILES[key]['description']}"))
    print(wrap(C.DIM, f"  {n_changed} scale value(s) will change in {path}"))

    if args.dry_run:
        print(wrap(C.YELLOW, "  (dry run — no file written)"))
        print_preview(current, overrides, wrap)
        return 0

    write_file(path, new_text, backup=not args.no_backup)
    print(wrap(C.GREEN, f"  done — wrote {path}"))
    return 0


# --- graphical editor (tkinter) ----------------------------------------------

def gui_main(args) -> int:
    """Open a Tk editor: editable scale table, profile dropdown, diff/apply."""
    try:
        import tkinter as tk
        from tkinter import ttk, messagebox, scrolledtext
    except ImportError as e:  # pragma: no cover
        raise SystemExit(f"tkinter not available ({e}); use the CLI instead.")

    load_user_profiles()
    path = Path(args.file)
    if not path.is_file():
        raise SystemExit(f"error: config not found at {path}")

    try:
        gui = _HumanScaleGui(path, tk, ttk, messagebox, scrolledtext)
    except tk.TclError as e:  # pragma: no cover
        raise SystemExit(
            f"cannot open a display ({e}); headless? use the CLI instead:\n"
            f"  {sys.argv[0]} <profile> [--preview|--diff|--dry-run] --file {path}"
        )
    gui.root.mainloop()
    return 0


class _HumanScaleGui:
    """Editable grid of segment -> scale, with profile presets and diff preview."""

    FIELDS = ("scale",)

    def __init__(self, path, tk, ttk, messagebox, scrolledtext):
        self.tk = tk
        self.ttk = ttk
        self.messagebox = messagebox
        self.scrolledtext = scrolledtext

        self.path = Path(path)
        self.original_text = self.path.read_text()
        self.current = read_scales(self.original_text)          # segment -> {raw str}
        self.segments = [k for k in SCALE_KEYS if k in self.current]
        self.original_display = {k: fmt_num(float(v)) for k, v in self.current.items()}

        self.root = tk.Tk()
        self.root.title("gento luna_v2 人体缩放比例配置")
        self.root.minsize(1000, 540)

        self._build_top()
        self._build_table()
        self._build_bottom()
        self._refresh_highlight()

    # -- helpers --------------------------------------------------------------
    @staticmethod
    def _parse_scale(raw: str) -> float:
        return float(raw.strip())

    # -- layout ---------------------------------------------------------------
    def _build_top(self):
        tk, ttk = self.tk, self.ttk
        top = ttk.Frame(self.root)
        top.pack(fill="x", padx=8, pady=(8, 0))

        ttk.Label(top, text="文件：").pack(side="left")
        self.path_var = tk.StringVar(value=str(self.path))
        ttk.Entry(top, textvariable=self.path_var, state="readonly", width=56).pack(side="left", padx=4)

        ttk.Label(top, text="配置：").pack(side="left", padx=(16, 4))
        self.profile_var = tk.StringVar(value="— 自定义 —")
        choices = list(PROFILES.keys()) + ["— 自定义 —"]
        self.profile_box = ttk.Combobox(top, textvariable=self.profile_var, values=choices, state="readonly", width=16)
        self.profile_box.pack(side="left")
        self.profile_box.bind("<<ComboboxSelected>>", self._on_profile)

    def _build_table(self):
        tk, ttk = self.tk, self.ttk
        frame = ttk.Frame(self.root)
        frame.pack(fill="both", expand=True, padx=8, pady=8)

        ttk.Label(frame, text="身体段", font=("TkDefaultFont", 0, "bold")).grid(
            row=0, column=0, padx=3, pady=3, sticky="w")
        ttk.Label(frame, text="scale", font=("TkDefaultFont", 0, "bold")).grid(
            row=0, column=1, padx=3, pady=3)
        ttk.Label(frame, text="含义", font=("TkDefaultFont", 0, "bold")).grid(
            row=0, column=2, padx=3, pady=3, sticky="w")
        ttk.Label(frame, text="建议范围", font=("TkDefaultFont", 0, "bold")).grid(
            row=0, column=3, padx=3, pady=3)

        self.vars = {}     # segment -> StringVar
        self.entries = {}  # segment -> Entry
        for r, seg in enumerate(self.segments, start=1):
            meta = SEGMENT_META.get(seg, {})
            label = f"{meta.get('cn', '')} ({seg})" if meta else seg
            ttk.Label(frame, text=label).grid(row=r, column=0, padx=3, pady=3, sticky="w")
            var = tk.StringVar(value=self.original_display.get(seg, "1.0"))
            e = tk.Entry(frame, textvariable=var, width=13, justify="center",
                         relief="solid", borderwidth=1)
            e.grid(row=r, column=1, padx=3, pady=3)
            ttk.Label(frame, text=meta.get("meaning", ""), foreground="#555").grid(
                row=r, column=2, padx=3, pady=3, sticky="w")
            ttk.Label(frame, text=segment_bounds(seg), foreground="#555").grid(
                row=r, column=3, padx=3, pady=3)
            self.vars[seg] = var
            self.entries[seg] = e
            var.trace_add("write", lambda *_: self._refresh_highlight())

    def _build_bottom(self):
        ttk = self.ttk
        bar = ttk.Frame(self.root)
        bar.pack(fill="x", padx=8, pady=(0, 4))
        ttk.Button(bar, text="预览差异", command=self._preview_diff).pack(side="left")
        ttk.Button(bar, text="保存配置", command=self._save_profile).pack(side="left", padx=4)
        ttk.Button(bar, text="删除配置", command=self._delete_profile).pack(side="left")
        ttk.Button(bar, text="使用说明", command=self._show_customer_guide).pack(side="left", padx=4)
        ttk.Button(bar, text="参数说明", command=self._show_segments_help).pack(side="left", padx=4)
        ttk.Button(bar, text="写入 YAML", command=self._apply).pack(side="right")

        self.status = ttk.Label(self.root, text=" ", foreground="#666")
        self.status.pack(fill="x", padx=8, pady=(0, 6))

    # -- actions --------------------------------------------------------------
    def _refresh_highlight(self):
        for seg in self.segments:
            orig = self.original_display.get(seg, "1.0")
            self.entries[seg].config(bg="#d1e7dd" if self.vars[seg].get() != orig else "#ffffff")

    def _on_profile(self, _event=None):
        name = self.profile_var.get()
        if name == "— 自定义 —":
            self._reset_to_current()
            self.status.config(text="自定义模式 —— 直接在表格中编辑数值。")
            return
        ov = PROFILES[name]["overrides"]
        for seg in self.segments:
            self.vars[seg].set(fmt_num(ov[seg]) if seg in ov else self.original_display.get(seg, "1.0"))
        self.status.config(text=f"已载入配置 '{name}' —— {PROFILES[name]['description']}")

    def _reset_to_current(self):
        for seg in self.segments:
            self.vars[seg].set(self.original_display.get(seg, "1.0"))

    def _collect_overrides(self) -> dict[str, object] | None:
        ov: dict[str, object] = {}
        for seg in self.segments:
            raw = self.vars[seg].get().strip()
            try:
                ov[seg] = self._parse_scale(raw)
            except ValueError:
                self.messagebox.showerror("无效数值", f"身体段 '{seg}' 的 scale 必须是数字：\n{raw!r}")
                return None

        # Advisory check against the suggested bounds (建议上下限): warn but do
        # not block, since extreme factors risk over-travel / oscillation.
        out_of_range = []
        for seg, val in ov.items():
            meta = SEGMENT_META.get(seg)
            if meta and not (meta["min"] <= float(val) <= meta["max"]):
                out_of_range.append(
                    f"{meta.get('cn', seg)} ({seg}) = {val}  [建议 {segment_bounds(seg)}]"
                )
        if out_of_range:
            self.messagebox.showwarning(
                "超出建议范围",
                "以下数值超出建议上下限，可能引起动作过大 / 振荡，请确认：\n\n"
                + "\n".join(out_of_range),
            )
        return ov

    def _preview_diff(self):
        ov = self._collect_overrides()
        if not ov:
            return
        new_text, n = apply_overrides(self.original_text, ov)
        diff = difflib.unified_diff(self.original_text.splitlines(), new_text.splitlines(),
                                    fromfile=str(self.path), tofile=f"{self.path}（编辑）", lineterm="")
        self._show_text("\n".join(diff) if n else "（无改动）")
        self.status.config(text=f"将有 {n} 个 scale 值被修改。")

    def _save_profile(self):
        ov = self._collect_overrides()
        if not ov:
            return

        ttk = self.ttk
        dlg = self.tk.Toplevel(self.root)
        dlg.title("保存配置")
        dlg.transient(self.root)
        dlg.resizable(False, False)

        ttk.Label(dlg, text="配置名：").grid(row=0, column=0, padx=8, pady=(12, 4), sticky="e")
        cur = self.profile_var.get()
        default_name = "" if cur in ("— 自定义 —", "") else cur
        name_var = self.tk.StringVar(value=default_name)
        name_box = ttk.Combobox(dlg, textvariable=name_var, values=list(PROFILES.keys()), width=20)
        name_box.grid(row=0, column=1, padx=8, pady=(12, 4), sticky="we")

        ttk.Label(dlg, text="描述：").grid(row=1, column=0, padx=8, pady=4, sticky="e")
        desc_var = self.tk.StringVar(value=PROFILES.get(default_name, {}).get("description", ""))
        ttk.Entry(dlg, textvariable=desc_var, width=36).grid(row=1, column=1, padx=8, pady=4, sticky="we")

        ttk.Label(dlg, text="填新名字 = 新增；选已有名字 = 覆盖该配置。",
                  foreground="#888").grid(row=2, column=0, columnspan=2, padx=8, pady=(2, 0), sticky="w")

        btns = ttk.Frame(dlg)
        btns.grid(row=3, column=0, columnspan=2, pady=12)
        ttk.Button(btns, text="确定",
                   command=lambda: self._do_save_profile(dlg, name_var, desc_var, ov)).pack(side="left", padx=6)
        ttk.Button(btns, text="取消", command=dlg.destroy).pack(side="left")
        dlg.grab_set()

    def _do_save_profile(self, dlg, name_var, desc_var, ov):
        name = name_var.get().strip()
        if not name:
            self.messagebox.showwarning("保存配置", "配置名不能为空。", parent=dlg)
            return
        try:
            save_profile(name, ov, desc_var.get().strip())
        except OSError as e:
            self.messagebox.showerror("保存配置", f"保存失败：{e}", parent=dlg)
            return
        self._reload_profile_choices(name)
        dlg.destroy()
        self.status.config(text=f"已保存配置 '{name}'（持久化到 {PROFILES_FILE}）。")

    def _reload_profile_choices(self, select=None):
        self.profile_box["values"] = list(PROFILES.keys()) + ["— 自定义 —"]
        if select:
            self.profile_var.set(select)

    def _delete_profile(self):
        names = list(PROFILES.keys())
        if not names:
            self.messagebox.showinfo("删除配置", "没有可删除的配置。", parent=self.root)
            return

        ttk = self.ttk
        dlg = self.tk.Toplevel(self.root)
        dlg.title("删除配置")
        dlg.transient(self.root)
        dlg.resizable(False, False)

        ttk.Label(dlg, text="选择要删除的配置：").grid(row=0, column=0, padx=8, pady=(12, 4), sticky="w")
        del_var = self.tk.StringVar(value=names[0])
        ttk.Combobox(dlg, textvariable=del_var, values=names, state="readonly", width=20).grid(
            row=0, column=1, padx=8, pady=(12, 4), sticky="we")

        btns = ttk.Frame(dlg)
        btns.grid(row=1, column=0, columnspan=2, pady=12)
        ttk.Button(btns, text="确定",
                   command=lambda: self._do_delete_profile(dlg, del_var)).pack(side="left", padx=6)
        ttk.Button(btns, text="取消", command=dlg.destroy).pack(side="left")
        dlg.grab_set()

    def _do_delete_profile(self, dlg, del_var):
        name = del_var.get().strip()
        if not name:
            dlg.destroy()
            return
        try:
            delete_profile(name)
        except OSError as e:
            self.messagebox.showerror("删除配置", f"删除失败：{e}", parent=dlg)
            return
        dlg.destroy()
        self._reload_profile_choices(None)
        self.profile_var.set("— 自定义 —")
        self.status.config(text=f"已删除配置 '{name}'。")

    def _apply(self):
        ov = self._collect_overrides()
        if not ov:
            return
        new_text, n = apply_overrides(self.original_text, ov)
        if n == 0:
            self.status.config(text="没有需要写入的改动。")
            return
        if not self.messagebox.askyesno("写入配置？",
                                        f"把 {n} 个 scale 值写入\n{self.path}\n（保留 .bak 备份）？"):
            return
        write_file(self.path, new_text, backup=True)
        # Reload so highlights reset against the new on-disk values.
        self.original_text = self.path.read_text()
        self.current = read_scales(self.original_text)
        self.original_display = {k: fmt_num(float(v)) for k, v in self.current.items()}
        self._reset_to_current()
        self._refresh_highlight()
        self.status.config(text=f"已写入 {n} 个 scale 值到 {self.path}")

    def _show_segments_help(self):
        """Open a popup with the detailed meaning / effects / range for every segment."""
        self._show_text(segments_reference_text())

    def _show_customer_guide(self):
        """Open the concise field-operator guide."""
        self._show_text(customer_guide_text())

    def _show_text(self, text):
        win = self.tk.Toplevel(self.root)
        win.title("差异 / 配置")
        box = self.scrolledtext.ScrolledText(win, width=92, height=26, font=("TkFixedFont", 9))
        box.pack(fill="both", expand=True, padx=6, pady=6)
        box.insert("1.0", text)
        box.config(state="disabled")


if __name__ == "__main__":
    raise SystemExit(main())
