#!/usr/bin/env bash
# health-check.sh — Validate your Portable Context Stack.
#
# Usage:
#   bash scripts/health-check.sh
#
# Exit 0 = healthy, non-zero = issues detected

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IDENTITY="${REPO_ROOT}/identity.md"
VOICE="${REPO_ROOT}/_voice.md"
WIKI_INDEX="${REPO_ROOT}/knowledge-base/wiki/_index.md"
RAW_DIR="${REPO_ROOT}/knowledge-base/raw"
SYMLINKS=("CLAUDE.md" "AGENTS.md" ".github/copilot-instructions.md")

errors=0

check() {
    local label="$1"
    local result="$2"
    if [[ "$result" == "ok" ]]; then
        echo "  [OK] $label"
    else
        echo "  [FAIL] $label"
        errors=$((errors + 1))
    fi
}

echo "Portable Context Stack Health Check"
echo "Repo: ${REPO_ROOT}"
echo ""

# Core files
if [[ -f "$IDENTITY" ]]; then check "identity.md exists" "ok"; else check "identity.md exists" "missing"; fi
if [[ -f "$VOICE" ]]; then check "_voice.md exists" "ok"; else check "_voice.md exists" "missing"; fi

# Symlinks
for link in "${SYMLINKS[@]}"; do
    target="${REPO_ROOT}/${link}"
    if [[ -L "$target" ]]; then
        check "$link symlink" "ok"
    else
        check "$link symlink" "missing"
    fi
done

# Knowledge base
if [[ -d "$RAW_DIR" ]]; then check "knowledge-base/raw/ exists" "ok"; else check "knowledge-base/raw/ exists" "missing"; fi
if [[ -f "$WIKI_INDEX" ]]; then check "wiki/_index.md exists" "ok"; else check "wiki/_index.md exists" "missing"; fi

# Git
cd "$REPO_ROOT" 2>/dev/null || { check "git repo" "not a repo"; errors=$((errors + 99)); exit "$errors"; }
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then check "git repo" "ok"; else check "git repo" "not a repo"; errors=$((errors + 99)); exit "$errors"; fi

remote=$(git remote -v | grep '^origin' | head -n1 | awk '{print $2}')
if [[ -n "$remote" ]]; then check "git remote origin" "ok"; else check "git remote origin" "missing"; fi

ahead=$(git rev-list --count HEAD..origin/main 2>/dev/null || echo "?")
behind=$(git rev-list --count origin/main..HEAD 2>/dev/null || echo "?")
if [[ "$ahead" == "0" ]] && [[ "$behind" == "0" ]]; then
    check "in sync with origin/main" "ok"
elif [[ "$ahead" != "?"" ]] && [[ "$behind" != "?"" ]]; then
    check "in sync with origin/main (ahead=$ahead, behind=$behind)" "ok"
else
    check "in sync with origin/main" "unknown"
fi

echo ""
if [[ "$errors" -eq 0 ]]; then
    echo "✓ Healthy"
    exit 0
else
    echo "✗ $errors issue(s) detected"
    exit 1
fi
