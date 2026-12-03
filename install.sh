#!/usr/bin/env bash
# Install the testcollab-qa skill for one AI coding agent.
#
#   curl -fsSL https://raw.githubusercontent.com/TCSoftInc/testcollab-agent-skills/main/install.sh | bash -s -- claude-code
#   bash install.sh codex        # from a clone of this repository
#
# Agents: claude-code (OpenCode reads the same folder), codex, hermes.
# The script copies one file, SKILL.md, into the skills folder of the agent.

set -euo pipefail

AGENT="${1:-}"
RAW_BASE="https://raw.githubusercontent.com/TCSoftInc/testcollab-agent-skills/main/skills/testcollab-qa"

case "$AGENT" in
  claude-code)
    AGENT_NAME="Claude Code"
    SKILL_DIR="$HOME/.claude/skills/testcollab-qa"
    ;;
  codex)
    AGENT_NAME="Codex"
    CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
    if [ ! -d "$CODEX_HOME" ]; then
      echo "Error: Codex was not found at $CODEX_HOME. Install Codex first."
      exit 1
    fi
    SKILL_DIR="$CODEX_HOME/skills/testcollab-qa"
    ;;
  hermes)
    AGENT_NAME="Hermes Agent"
    if [ ! -d "$HOME/.hermes" ]; then
      echo "Error: Hermes Agent was not found at $HOME/.hermes. Install Hermes Agent first."
      exit 1
    fi
    SKILL_DIR="$HOME/.hermes/skills/software-development/testcollab-qa"
    ;;
  *)
    echo "Usage: install.sh <claude-code|codex|hermes>"
    exit 2
    ;;
esac

echo "Installing the testcollab-qa skill for $AGENT_NAME..."
mkdir -p "$SKILL_DIR"

# From a clone, copy the file from disk. From a pipe, download it from GitHub.
SOURCE_FILE="${BASH_SOURCE[0]:-}"
LOCAL_SKILL=""
if [ -n "$SOURCE_FILE" ] && [ -f "$SOURCE_FILE" ]; then
  LOCAL_SKILL="$(cd "$(dirname "$SOURCE_FILE")" && pwd)/skills/testcollab-qa/$AGENT/SKILL.md"
fi

if [ -n "$LOCAL_SKILL" ] && [ -f "$LOCAL_SKILL" ]; then
  cp "$LOCAL_SKILL" "$SKILL_DIR/SKILL.md"
else
  curl -fsSL "$RAW_BASE/$AGENT/SKILL.md" -o "$SKILL_DIR/SKILL.md"
fi

echo "Skill installed to $SKILL_DIR/SKILL.md"
echo ""
echo "This skill uses the TestCollab MCP server. If it is not connected, set it up:"
echo "  https://testcollab.com/integrations/mcp-server"
echo ""
echo "Then start your agent in the folder of your app and ask, for example:"
echo "  Run the test plan <title or id> against http://localhost:3000"
