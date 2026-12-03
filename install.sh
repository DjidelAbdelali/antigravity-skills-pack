#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"

TARGET=""
SKILLS="all"
DRY_RUN=0
FORCE=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [options]
  --target <claude|antigravity|both>  Target agent(s) (default: prompt or both)
  --skills <all|s1,s2>                Skills to install (default: all)
  --dry-run                           Show actions without writing files
  --force                             Overwrite existing skills (creates .bak backup first)
  -h, --help                          Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="${2:-}"; shift 2 ;;
    --skills) SKILLS="${2:-}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --force) FORCE=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  if [[ -t 0 ]]; then
    echo "Select target: 1) Antigravity  2) Claude Code  3) Both [3]: "
    read -r choice
    case "${choice:-3}" in
      1) TARGET="antigravity" ;;
      2) TARGET="claude" ;;
      3) TARGET="both" ;;
      *) echo "Invalid choice" >&2; exit 1 ;;
    esac
  else
    TARGET="both"
  fi
fi

DESTS=()
case "$TARGET" in
  antigravity) DESTS+=("$HOME/.gemini/config/skills") ;;
  claude) DESTS+=("$HOME/.claude/skills") ;;
  both)
    DESTS+=("$HOME/.gemini/config/skills")
    DESTS+=("$HOME/.claude/skills")
    ;;
  *) echo "Invalid --target: $TARGET (expected claude|antigravity|both)" >&2; exit 1 ;;
esac

SELECTED=()
if [[ "$SKILLS" == "all" ]]; then
  for d in "$SKILLS_DIR"/*; do
    [[ -d "$d" && -f "$d/SKILL.md" ]] && SELECTED+=("$(basename "$d")")
  done
else
  IFS=',' read -ra RAW <<< "$SKILLS"
  for s in "${RAW[@]}"; do
    s="${s// /}"
    [[ -z "$s" ]] && continue
    if [[ ! -f "$SKILLS_DIR/$s/SKILL.md" ]]; then
      echo "Unknown skill: $s" >&2
      exit 1
    fi
    SELECTED+=("$s")
  done
fi

if [[ ${#SELECTED[@]} -eq 0 ]]; then
  echo "No skills selected." >&2
  exit 1
fi

TS="$(date +%Y%m%d%H%M%S)"

for dest_root in "${DESTS[@]}"; do
  if [[ $DRY_RUN -eq 1 ]]; then
    echo "[DRY-RUN] Ensure directory: $dest_root"
  else
    mkdir -p "$dest_root"
  fi

  for s in "${SELECTED[@]}"; do
    src="$SKILLS_DIR/$s"
    dst="$dest_root/$s"
    if [[ -e "$dst" ]]; then
      if [[ $FORCE -ne 1 ]]; then
        echo "SKIP (already exists, use --force to overwrite with backup): $dst"
        continue
      fi
      bak_dir="$(dirname "$dest_root")/skills-backups"
      bak="$bak_dir/$s.bak.$TS"
      if [[ $DRY_RUN -eq 1 ]]; then
        echo "[DRY-RUN] Backup $dst -> $bak"
      else
        mkdir -p "$bak_dir"
        mv "$dst" "$bak"
        echo "Backup created: $bak"
      fi
    fi

    if [[ $DRY_RUN -eq 1 ]]; then
      echo "[DRY-RUN] Copy $src -> $dst"
    else
      cp -R "$src" "$dst"
      echo "Installed: $dst"
    fi
  done
done
