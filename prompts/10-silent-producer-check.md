# 10 Producers registry and silent-producer check

## Goal
You know which agents are expected to feed the brain, and you hear about one only when it has gone quiet for too long, with a capped number of nudges before it lands on your backlog.

## Ask the adopter
1. The producers (the `filed_by` names from prompt `07`), each with a start date and an optional window in days (default 14; 30 for monthly producers).
2. Where nudges go (the agent's own chat, a routine, a message to you) and where escalations go (your backlog).

## Build
- `scripts/producers.txt`: `name | since YYYY-MM-DD | window_days`, comments allowed. Roles that write only `wiki/` or reports are not listed. Retired agents are removed, not commented out.
- `silent-producer-check`: reads provenance records from `raw/` (prompt `02`), finds each producer's latest filing (case-insensitive name match), compares against its window, keeps state in a JSON file **outside** the repo.
  - Output only when hit: `SILENT <name> last=<date|never> window=<n>d nudge=<k>/3`.
  - At most one nudge per producer per 7 days, 3 in total; then one `ESCALATE <name> ... put it on the backlog` line; then silence until it files again (which resets its state).
  - Grace period: no output before `since + window`.

## Invariants
- Read-only on the repo. Never sends anything itself; the routine that calls it decides delivery.
- Quiet (no output, exit 0) when every producer is within its window.

## Acceptance tests
Using fixture raw notes and a fake clock:
- All fresh -> no output.
- One stale -> one SILENT line, nudge 1/3; same day rerun -> no new nudge; +7 days -> 2/3; +14 -> 3/3; +21 -> ESCALATE once; +28 -> silent.
- Producer files again -> state reset.
- Within grace period -> silent.

## Safety
- No network, no messages from the script itself.
