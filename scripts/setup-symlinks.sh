#!/usr/bin/env bash
# setup-symlinks.sh — Install symlinks so AI tools auto-load your context.
#
# Usage:
#   bash setup-symlinks.sh            # Install symlinks
#   bash setup-symlinks.sh --check    # Verify existing symlinks
#
# Edit BASE_DIR below to match your context directory name.

set -euo pipefail

BASE_DIR="${1:-.my-context}"
IDENTITY="$(pwd)/${BASE_DIR}/identity.md"

# ── Claude Code ───────────────────────────────────────────────────────────────
ln -sf "${IDENTITY}" "CLAUDE.md"

# ── Cursor / Windsurf / Hermes ────────────────────────────────────────────────
ln -sf "${IDENTITY}" "AGENTS.md"

# ── GitHub Copilot ───────────────────────────────────────────────────────────
mkdir -p ".github"
ln -sf "../${BASE_DIR}/identity.md" ".github/copilot-instructions.md"

echo "Symlinks installed:"
echo "  CLAUDE.md → ${IDENTITY}"
echo "  AGENTS.md → ${IDENTITY}"
echo "  .github/copilot-instructions.md → ${IDENTITY}"
