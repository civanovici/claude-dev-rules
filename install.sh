#!/usr/bin/env bash
# Install the dev pipeline to ~/.claude/
# Safe to re-run — existing files are backed up before overwriting

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${HOME}/.claude"
BACKUP="${TARGET}/pipeline-backup-$(date +%Y%m%d-%H%M%S)"

echo "Installing claude-dev-rules to ${TARGET}"

# Create target directories
mkdir -p \
  "${TARGET}/skills" \
  "${TARGET}/agents" \
  "${TARGET}/commands" \
  "${TARGET}/hooks" \
  "${TARGET}/templates"

# Back up any existing pipeline files before overwriting
needs_backup=false
for dir in skills agents commands hooks; do
  if [[ -d "${TARGET}/${dir}" ]] && [[ -n "$(ls -A "${TARGET}/${dir}" 2>/dev/null)" ]]; then
    needs_backup=true
    break
  fi
done

if $needs_backup; then
  echo "Backing up existing pipeline files to ${BACKUP}"
  mkdir -p "$BACKUP"
  for dir in skills agents commands hooks; do
    [[ -d "${TARGET}/${dir}" ]] && cp -r "${TARGET}/${dir}" "${BACKUP}/" || true
  done
fi

# Copy pipeline files
cp -r "${REPO_DIR}/skills/"* "${TARGET}/skills/"
cp -r "${REPO_DIR}/agents/"* "${TARGET}/agents/"
cp -r "${REPO_DIR}/commands/"* "${TARGET}/commands/"
cp -r "${REPO_DIR}/hooks/"* "${TARGET}/hooks/"
cp -r "${REPO_DIR}/templates/"* "${TARGET}/templates/"

# Make hooks executable
chmod +x "${TARGET}/hooks/"*.sh 2>/dev/null || true

# Merge settings.json (preserve existing keys, add new ones)
if command -v python3 &>/dev/null; then
  python3 - <<EOF
import json, os

target = os.path.expanduser("~/.claude/settings.json")
source = "${REPO_DIR}/settings.json"

existing = {}
if os.path.exists(target):
    with open(target) as f:
        try:
            existing = json.load(f)
        except json.JSONDecodeError:
            pass

with open(source) as f:
    new = json.load(f)

# Deep merge: new keys added, existing keys preserved
def deep_merge(base, override):
    result = dict(base)
    for k, v in override.items():
        if k in result and isinstance(result[k], dict) and isinstance(v, dict):
            result[k] = deep_merge(result[k], v)
        elif k not in result:
            result[k] = v
    return result

merged = deep_merge(existing, new)

with open(target, "w") as f:
    json.dump(merged, f, indent=2)
    f.write("\n")

print("settings.json merged successfully")
EOF
else
  # Fallback: only copy if settings.json doesn't exist
  if [[ ! -f "${TARGET}/settings.json" ]]; then
    cp "${REPO_DIR}/settings.json" "${TARGET}/settings.json"
    echo "settings.json installed"
  else
    echo "settings.json already exists — skipping (merge requires python3)"
  fi
fi

echo ""
echo "Done. Pipeline installed to ${TARGET}"
echo ""
echo "Next steps:"
echo "  1. Restart your Claude Code session"
echo "  2. Copy templates/project-claude.md to your project root as CLAUDE.md and fill it in"
echo "  3. Run /dev \"your feature\" to start"
