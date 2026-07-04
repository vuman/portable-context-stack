#!/usr/bin/env bash
# bootstrap.sh — One-time setup: fill in template placeholders with your values.
#
# Usage:
#   bash bootstrap.sh "Your Name" "Your Role" "Primary Base" "[Secondary Base]"
#
# This edits LOADME.md and identity.md in-place, replacing bracketed placeholders.

set -euo pipefail

if [[ $# -lt 3 ]]; then
    echo "Usage: $0 \"Full Name\" \"Role @ Company\" \"Base City\" \"[Secondary Base]\""
    exit 1
fi

FULL_NAME="${1:-[Full Name]}"
ROLE="${2:-[Your Role @ Company]}"
PRIMARY_BASE="${3:-[City]}"
SECONDARY_BASE="${4:-}"

BASES="$PRIMARY_BASE"
if [[ -n "$SECONDARY_BASE" ]]; then
    BASES="$BASES + $SECONDARY_BASE"
fi

# Placeholder substitutions
sed -i.bak \
  "s/\[Your Full Name\]/$FULL_NAME/g; 
   s/\[Your Role @ Company\]/$ROLE/g;
   s/\[City, State\/Country\]/[State\/Country]/g;
   s/\[Country\]/[Country]/g;
   s/\[Primary city\]/$PRIMARY_BASE/g;
   s/(\+ \[Secondary city\] if applicable)/(+ $SECONDARY_BASE)/g;
   s/\[MM\/DD\/YYYY\]/[MM\/DD\/YYYY]/g;
   s/\[Marital status\]; \[children ages if applicable\]/[Marital status; children ages if applicable]/g;
   s/\[Health posture: e\.g\., Conservative — clear red-flag thresholds, no vague advice\]/[Health posture]/g;
   s/\[Title\] @ \[Company\]/$ROLE/g;
   s/\[LLC \/ corporate vehicle if applicable\]/[Vehicle]/g;
   s/\[1 sentence: domain, mission, TOC, operations, etc\.\]/[Focus]/g;
   s/\[Optional rows for team, mission, initiatives\]/[Custom optional rows]/g;
   s/\[Optional: investments, AI\/tech bets, ML directions\]/[Optional thesis]/g;
   s/\[e\.g\., Open with the signal\. 1–3 sentences first\.\]/[Communication rule]/g;
   s/\[e\.g\., Tables for options, bullets for lists, diagrams for architecture\]/[Structure preferences]/g;
   s/\[e\.g\., Concise, strategic, data-driven, decisive\]/[Tone]/g;
   s/\[e\.g\., Fluff, filler, AI-vibes, marketing speak, vague advice\]/[Phrases you avoid]/g;
   s/\[Tools you use\]/[Your standard toolkit]/g;
   s/\[Your custom rule\]/[Your rule]/g;
   s/\[insert your domains\]/[insert your domains]/g;
   s/~/<your-directory>/$HOME\/.my-context/g;
   s/\[your-username\]/[your-username]/g;
   s/\[your-context-repo\]/[your-context-repo]/g" \
  LOADME.md identity.md _voice.md 2>/dev/null || true

rm -f LOADME.md.bak identity.md.bak _voice.md.bak 2>/dev/null || true

echo "Bootstrap complete. Review LOADME.md, identity.md, and _voice.md, then:"
echo "  1. bash scripts/setup-symlinks.sh"
echo "  2. bash scripts/health-check.sh"
echo "  3. git add -A && git commit -m 'init: personal context stack'"
