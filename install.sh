#!/usr/bin/env bash
# bhc-skills 免配置安装脚本
# 用法: ./install.sh [选项] [技能名...]
# 不带参数时安装全部技能到 ~/.claude/skills/
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
DEFAULT_DEST="${HOME}/.claude/skills"
DEST="$DEFAULT_DEST"
LINK=false
LIST=false
FORCE=false
SKILL_FILTER=()

usage() {
  cat <<'EOF'
用法: ./install.sh [选项] [技能名...]

选项:
  --list       仅列出仓库中的技能，不安装
  --link       以软链方式安装（仓库更新后目标即同步）
  --dest DIR   自定义安装目标目录（默认 ~/.claude/skills）
  --force      目标处存在非本仓库内容的同名目录时强制覆盖（默认跳过并提示）
  -h, --help   显示本帮助
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --list) LIST=true ;;
    --link) LINK=true ;;
    --dest)
      [ $# -ge 2 ] || { echo "错误: --dest 需要一个目录参数" >&2; exit 2; }
      DEST="$2"; shift ;;
    --force) FORCE=true ;;
    -h|--help) usage; exit 0 ;;
    --*) echo "错误: 未知选项 $1" >&2; usage >&2; exit 2 ;;
    *) SKILL_FILTER+=("$1") ;;
  esac
  shift
done

# 从 SKILL.md frontmatter 读取字段值（仅限 frontmatter 内，即首对 --- 之间）
read_frontmatter() {
  # $1: 字段名  $2: SKILL.md 路径
  awk -v field="$1" '
    NR == 1 && $0 !~ /^---[[:space:]]*$/ { exit }
    $0 ~ /^---[[:space:]]*$/ { fm++; next }
    fm == 1 && index($0, field ":") == 1 {
      sub("^" field ":[[:space:]]*", "")
      sub(/\r$/, "")
      print; exit
    }
  ' "$2"
}

SKILL_NAMES=()
SKILL_DIRS=()

discover_skills() {
  local dir skill_file name
  for dir in "$REPO_ROOT"/skills/*/; do
    [ -d "$dir" ] || continue
    skill_file="${dir}SKILL.md"
    [ -f "$skill_file" ] || continue
    name="$(read_frontmatter name "$skill_file")"
    if [ -z "$name" ]; then
      echo "警告: ${dir} 的 frontmatter 缺少 name，跳过" >&2
      continue
    fi
    if [ "$name" != "$(basename "$dir")" ]; then
      echo "警告: ${dir} 的 frontmatter name ($name) 与目录名不一致，跳过" >&2
      continue
    fi
    SKILL_NAMES+=("$name")
    SKILL_DIRS+=("${dir%/}")
  done
}

want_skill() {
  # 无过滤 = 全部安装
  [ ${#SKILL_FILTER[@]} -eq 0 ] && return 0
  local wanted
  for wanted in "${SKILL_FILTER[@]}"; do
    [ "$wanted" = "$1" ] && return 0
  done
  return 1
}

# 安装单个技能：幂等替换本仓库旧版；非本仓库内容默认跳过
install_skill() {
  # $1: 技能名  $2: 源目录
  local name="$1" src="$2" target="${DEST%/}/$1"
  local target_name

  if [ -L "$target" ]; then
    rm "$target"                       # 旧软链，安全替换
  elif [ -d "$target" ]; then
    target_name=""
    [ -f "$target/SKILL.md" ] && target_name="$(read_frontmatter name "$target/SKILL.md")"
    if [ "$target_name" != "$name" ] && ! $FORCE; then
      echo "跳过 $name: 目标 $target 已存在且非本仓库内容（确认后加 --force 覆盖）" >&2
      return 0
    fi
    rm -rf "$target"
  fi

  mkdir -p "$DEST"
  if $LINK; then
    ln -s "$src" "$target"
    echo "已软链: $name -> $target"
  else
    cp -R "$src" "$target"
    echo "已安装: $name -> $target"
  fi
}

discover_skills

if [ ${#SKILL_NAMES[@]} -eq 0 ]; then
  echo "未发现任何合规技能（检查 skills/ 目录与 frontmatter）" >&2
  exit 1
fi

if $LIST; then
  echo "bhc-skills 可安装的技能（目标目录: $DEST）："
  echo
  for i in "${!SKILL_NAMES[@]}"; do
    desc="$(read_frontmatter description "${SKILL_DIRS[$i]}/SKILL.md")"
    # 截断 description 至 80 字符，仅作一行展示
    if [ ${#desc} -gt 80 ]; then
      desc="${desc:0:80}..."
    fi
    printf '  %-26s %s\n' "${SKILL_NAMES[$i]}" "$desc"
  done
  exit 0
fi

installed=0
skipped=0
for i in "${!SKILL_NAMES[@]}"; do
  if want_skill "${SKILL_NAMES[$i]}"; then
    install_skill "${SKILL_NAMES[$i]}" "${SKILL_DIRS[$i]}" && installed=$((installed + 1)) || skipped=$((skipped + 1))
  fi
done

echo
echo "完成: 安装 $installed 个技能${skipped:+，跳过 $skipped 个}"
if $LINK && [ "${MSYS:-}" != "winsymlinks:nativestrict" ] && uname -s 2>/dev/null | grep -qi msys; then
  echo "提示: Git Bash 下未设 MSYS=winsymlinks:nativestrict 时，软链退化为复制。"
fi
