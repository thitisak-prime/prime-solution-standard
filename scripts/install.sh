#!/usr/bin/env bash
# ติดตั้งสกิลของ Prime Solution ให้ AI หลายตัว (macOS / Linux / Git Bash)
# ตัวอย่าง:
#   ./scripts/install.sh codex
#   UPDATE=1 ./scripts/install.sh codex      # ดึงเวอร์ชันล่าสุดจาก git แล้วติดตั้งทับ
#   SCOPE=project PROJECT=~/work/prime-wms-web ./scripts/install.sh codex cursor copilot
set -euo pipefail
# ดึงเวอร์ชันล่าสุดก่อนติดตั้ง
[ "${UPDATE:-0}" = 1 ] && git -C "$(dirname "$0")/.." pull --ff-only
SRC="$(cd "$(dirname "$0")/../plugins/prime-standard/skills" && pwd)"
SCOPE="${SCOPE:-user}"
PROJECT="${PROJECT:-$PWD}"
[ $# -eq 0 ] && set -- codex

for a in "$@"; do
  case "$a:$SCOPE" in
    codex:user|agents:user)     dest="$HOME/.agents/skills" ;;
    codex:project|agents:project) dest="$PROJECT/.agents/skills" ;;
    claude:user)    dest="$HOME/.claude/skills" ;;
    claude:project) dest="$PROJECT/.claude/skills" ;;
    copilot:user)   dest="$HOME/.copilot/skills" ;;
    copilot:project) dest="$PROJECT/.github/skills" ;;
    cursor:user)    dest="$HOME/.cursor/skills" ;;
    cursor:project) dest="$PROJECT/.cursor/skills" ;;
    gemini:user)    dest="$HOME/.gemini/skills" ;;
    gemini:project) dest="$PROJECT/.gemini/skills" ;;
    *) echo "ไม่รู้จัก agent: $a (ใช้ได้: codex agents claude copilot cursor gemini)"; continue ;;
  esac
  mkdir -p "$dest"
  for d in "$SRC"/*/; do
    n="$(basename "$d")"; rm -rf "${dest:?}/$n"; cp -R "$d" "$dest/$n"
  done
  echo "[$a] ติดตั้งแล้วที่ $dest"
done
