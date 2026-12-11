#!/usr/bin/env bash
# Install germaine-security-performance into supported agent skill directories.
set -euo pipefail

NAME="germaine-security-performance"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENT="all"
SCOPE="project"

usage() {
  cat <<'EOF'
Usage: scripts/install.sh [--agent all|opencode|claude|agents|cursor|codex] [--scope project|global] [--source DIR]

  --agent   Target agent (default: all). "agents" = neutral .agents/skills path.
  --scope   project (default) or global (home directory).
  --source  Skill source directory (default: repository root).

Examples:
  ./scripts/install.sh --scope project
  ./scripts/install.sh --agent claude --scope global
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent|-a) AGENT="${2:-}"; shift 2 ;;
    --scope|-s) SCOPE="${2:-}"; shift 2 ;;
    --source)   SRC="${2:-}"; shift 2 ;;
    -h|--help)  usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ ! -f "$SRC/SKILL.md" ]]; then
  echo "No SKILL.md found in $SRC" >&2
  exit 1
fi

case "$AGENT" in
  all) TARGETS=(opencode claude agents cursor codex) ;;
  opencode|claude|agents|cursor|codex) TARGETS=("$AGENT") ;;
  *) echo "Unknown agent: $AGENT" >&2; exit 1 ;;
esac

case "$SCOPE" in
  project|global) ;;
  *) echo "Unknown scope: $SCOPE" >&2; exit 1 ;;
esac

base() {
  case "$1" in
    opencode) [[ "$SCOPE" == "global" ]] && echo "$HOME/.config/opencode/skills/$NAME" || echo "$PWD/.opencode/skills/$NAME" ;;
    claude)   [[ "$SCOPE" == "global" ]] && echo "$HOME/.claude/skills/$NAME" || echo "$PWD/.claude/skills/$NAME" ;;
    agents)   [[ "$SCOPE" == "global" ]] && echo "$HOME/.agents/skills/$NAME" || echo "$PWD/.agents/skills/$NAME" ;;
    cursor)   [[ "$SCOPE" == "global" ]] && echo "$HOME/.cursor/skills/$NAME" || echo "$PWD/.cursor/skills/$NAME" ;;
    codex)    [[ "$SCOPE" == "global" ]] && echo "$HOME/.codex/skills/$NAME" || echo "$PWD/.codex/skills/$NAME" ;;
  esac
}

for agent in "${TARGETS[@]}"; do
  dest="$(base "$agent")"
  mkdir -p "$dest"
  cp -R "$SRC/SKILL.md" "$SRC/references" "$SRC/templates" "$SRC/README.md" "$SRC/LICENSE" "$dest/"
  echo "Installed $agent ($SCOPE) -> $dest"
done

echo "Done. Reload skills if your agent requires it, then ask for a Germaine audit."
