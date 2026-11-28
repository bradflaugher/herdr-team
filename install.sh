#!/usr/bin/env bash
# Install and link the herdr-team skill across all local agents
# (Antigravity, Claude Code, Codex, Crush, Pi, Hermes).

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for dir in \
  "$HOME/.agents/skills" \
  "$HOME/.gemini/config/skills" \
  "$HOME/.claude/skills" \
  "$HOME/.codex/skills" \
  "$HOME/.crush/skills" \
  "$HOME/.pi/agent/skills" \
  "$HOME/.hermes/skills"; do
  mkdir -p "$dir"
  rm -rf "$dir/herdr-team"
  ln -sfn "$REPO_DIR" "$dir/herdr-team"
done

echo "Installed herdr-team skill from $REPO_DIR."
