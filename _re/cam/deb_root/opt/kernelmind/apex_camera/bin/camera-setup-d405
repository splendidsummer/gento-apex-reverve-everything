#!/usr/bin/env bash
set -Eeuo pipefail

# Configure two Thor GMSL D405 cameras by stable device-tree OF paths.
# Run on the camera host. Physical left/right must be selected by the operator.

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
tool="$script_dir/inspect_rgbd_devices.py"
[[ -f "$tool" ]] || tool=/opt/kernelmind/apex_camera/install/gmsl_quadcam/lib/gmsl_quadcam/inspect_rgbd_devices.py
config=/var/lib/apex-camera/config/generated/current/params.yaml
left_of=
right_of=
dry_run=0
yes=0

usage() {
  printf '%s\n' \
    '用法：sudo bash setup_d405_rgbd.sh [选项]' \
    '' \
    '无端口参数时，列出当前检测到的 D405 设备树端口，并交互选择左右腕。' \
    '相机须事先停止；本工具不启动、启用、重启或停止相机服务。' \
    '选项：' \
    '  --left-of PATH    左腕的完整设备树 OF 路径' \
    '  --right-of PATH   右腕的完整设备树 OF 路径' \
    '  --dry-run         只发现、校验、预览；不修改服务或安装规则' \
    '  --yes             跳过安装前的确认提示' \
    '  --config PATH     已应用的 Camera 参数文件' \
    '  --no-restart      兼容选项；本工具始终不启动或重启相机' \
    '  -h, --help        显示帮助' \
    '' \
    '示例：sudo bash setup_d405_rgbd.sh --dry-run' \
    '      sudo bash setup_d405_rgbd.sh --left-of /bus@0/.../d4m0@24 --right-of /bus@0/.../d4m0@28'
}

die() { printf '错误：%s\n' "$*" >&2; exit 1; }

while (($#)); do
  case "$1" in
    --left-of|--right-of|--config)
      (($# >= 2)) || die "$1 缺少完整设备树路径"
      case "$1" in --left-of) left_of=$2 ;; --right-of) right_of=$2 ;; --config) config=$2 ;; esac
      shift 2
      ;;
    --dry-run) dry_run=1; shift ;;
    --yes) yes=1; shift ;;
    --no-restart) shift ;;
    -h|--help) usage; exit 0 ;;
    *) die "未知参数：$1（运行 --help 查看用法）" ;;
  esac
done

[[ -f "$tool" ]] || die "找不到映射工具：$tool；请先安装带有该工具的相机包"
[[ -f "$config" ]] || die "找不到相机 YAML：$config"
command -v python3 >/dev/null || die '找不到 python3'

printf '当前相机节点：\n'
python3 "$tool"
printf '\n'

# Only ports with exactly one supported color and one supported depth node
# are offered. Do not infer physical left/right from enumeration order.
inventory=$(python3 "$tool" --json) || die '设备盘点失败'
ports_text=$(printf '%s' "$inventory" | python3 -c '
import json, sys
from collections import Counter
records = json.load(sys.stdin)
counts = Counter((r.get("of_path"), r.get("stream")) for r in records if r.get("of_path") and r.get("stream") in ("color", "depth"))
ports = sorted({p for p, s in counts if counts[p, "color"] == 1 and counts[p, "depth"] == 1})
print("\n".join(ports))
') || die '无法解析设备盘点结果'
[[ -n "$ports_text" ]] || die '未发现同时具有唯一 color、depth 节点的 D405 端口；先检查驱动、设备和 /dev/video*'
mapfile -t ports <<< "$ports_text"
((${#ports[@]} >= 2)) || die "只发现 ${#ports[@]} 个完整 D405 端口，需要至少两个"

printf '可用 D405 端口（不是 /dev/videoN）：\n'
for i in "${!ports[@]}"; do printf '  %d) %s\n' "$((i + 1))" "${ports[i]}"; done

choose_port() {
  local label=$1 choice
  [[ -t 0 ]] || die "非交互环境请用 --left-of 和 --right-of 指定 $label"
  while true; do
    read -r -p "请选择${label}端口编号：" choice
    if [[ "$choice" =~ ^[0-9]+$ ]] && ((10#$choice >= 1 && 10#$choice <= ${#ports[@]})); then
      REPLY=${ports[10#$choice-1]}
      return
    fi
    printf '请输入 1 至 %d 的编号。\n' "${#ports[@]}" >&2
  done
}

if [[ -z "$left_of" ]]; then choose_port 左腕; left_of=$REPLY; fi
if [[ -z "$right_of" ]]; then choose_port 右腕; right_of=$REPLY; fi
[[ "$left_of" != "$right_of" ]] || die '左、右腕不能绑定同一个端口'

found_left=0
found_right=0
for port in "${ports[@]}"; do
  [[ "$left_of" == "$port" ]] && found_left=1
  [[ "$right_of" == "$port" ]] && found_right=1
done
((found_left && found_right)) || die '左右端口必须与上面发现的完整路径完全相同'

# Fail rather than silently editing a possibly customized installed YAML.
python3 - "$config" <<'PY' || die 'YAML 腕部配置不是 D405 固定别名；请先核对相机包配置'
import sys
import yaml
with open(sys.argv[1], encoding="utf-8") as stream:
    document = yaml.safe_load(stream)
camera = document["quad_csi_quickview"]["ros__parameters"]["camera"]
for side in ("left", "right"):
    slot = camera[f"wrist_{side}"]
    expected = (f"/dev/rgbd_cam/{side}/color", f"/dev/rgbd_cam/{side}/depth")
    if slot.get("profile") != "d405" or (slot.get("source"), slot.get("depth_source")) != expected:
        raise SystemExit(f"wrist_{side}: 期望 profile=d405、source={expected[0]}、depth_source={expected[1]}")
print("YAML 已使用两路 D405 固定别名。")
PY

bindings_tmp=$(mktemp /tmp/apex-rgbd-bindings.XXXXXX.json)
trap 'rm -f -- "$bindings_tmp"' EXIT
python3 - "$bindings_tmp" "$left_of" "$right_of" <<'BINDINGS'
import json, pathlib, sys
pathlib.Path(sys.argv[1]).write_text(json.dumps(dict(left=sys.argv[2], right=sys.argv[3]), indent=2)+'\n')
BINDINGS

printf '\n准备绑定：\n  左腕 %s\n  右腕 %s\n\n' "$left_of" "$right_of"
printf '预览将生成的规则：\n'
python3 "$tool" --bindings "$bindings_tmp" || die '绑定验证失败；未安装规则'

if ((dry_run)); then
  printf '\n预览完成；未停止服务、未安装规则。\n'
  exit 0
fi

((EUID == 0)) || die '实际安装需要 sudo：sudo bash setup_d405_rgbd.sh'
if (( ! yes )); then
  [[ -t 0 ]] || die '非交互安装需添加 --yes，并显式指定 --left-of、--right-of'
  printf '\n确认物理左/右腕端口后才继续。即将安装 udev 规则；不会启动相机服务。\n'
  read -r -p '输入 YES 继续：' answer
  [[ "$answer" == YES ]] || die '已取消，未修改系统'
fi

for service in apex-camera.service apex-camera-docker.service; do
  if systemctl is-active --quiet "$service"; then
    die "请先停止 $service 及录制，再配置 D405 绑定"
  fi
done
python3 "$tool" --bindings "$bindings_tmp" --install
python3 "$tool" --bindings "$bindings_tmp" --check
ls -l /dev/rgbd_cam/left /dev/rgbd_cam/right
printf '\n系统生效配置：\n'
python3 -m json.tool /etc/apex/rgbd-bindings.json

printf '\n规则已安装；未启动或重启任何相机服务。\n'

printf '\n完成。请在前端轮流遮住左右腕镜头，核对物理左右是否与画面一致。\n'
printf '如以后只改变 /dev/videoN 编号而不换物理端口，udev 会重新建立相同的固定别名。\n'
