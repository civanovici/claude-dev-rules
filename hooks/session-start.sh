#!/usr/bin/env bash
# SessionStart hook — injects using-skills guidance into every session context

set -euo pipefail

CLAUDE_HOME="${HOME}/.claude"
SKILL_FILE="${CLAUDE_HOME}/skills/using-skills/SKILL.md"

if [[ ! -f "$SKILL_FILE" ]]; then
  echo '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": ""}}'
  exit 0
fi

# Escape content for JSON embedding
escape_for_json() {
  local input="$1"
  local output=""
  local i char
  for (( i=0; i<${#input}; i++ )); do
    char="${input:$i:1}"
    case "$char" in
      $'\\') output+='\\\\' ;;
      '"')   output+='\\"' ;;
      $'\n') output+='\\n' ;;
      $'\r') output+='\\r' ;;
      $'\t') output+='\\t' ;;
      *)     output+="$char" ;;
    esac
  done
  printf '%s' "$output"
}

skill_content=$(cat "$SKILL_FILE")
skill_escaped=$(escape_for_json "$skill_content")

cat <<EOF
{
  "hookSpecificOutput": {
    "hookEventName": "SessionStart",
    "additionalContext": "<EXTREMELY_IMPORTANT>\nYou have a dev pipeline with skills and agents available.\n\n**Below is your 'using-skills' skill — your guide to using all other skills. For other skills, use the Skill tool:**\n\n---\n${skill_escaped}\n\n</EXTREMELY_IMPORTANT>"
  }
}
EOF

exit 0
