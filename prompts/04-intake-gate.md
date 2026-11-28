# 04 Intake gate

## Goal
Every new line in the decision log and the corrections log, and every backlog item marked Done, reaches `raw/inbox/<domain>/` as a tagged raw note the same night, without guessing a domain and without leaking work content or secrets.

## Ask the adopter
1. Paths to `decisions.md`, `corrections.md` and your backlog (file, JSON export, or "none").
2. Line formats, if you changed them from the templates (`templates/logs/`).
3. Confirm the routing rules from the domain map (prompt `01`), especially edge cases.
4. Where to keep the seen-state file (outside tracked files, for example `out/.intake-gate-state.json`, gitignored).

## Build
- Parser for both log formats: `- YYYY-MM-DD HH:MM TZ | ...` lines and `## YYYY-MM-DD HH:MM TZ: title` sections; corrections `- YYYY-MM-DD | wrong | rule now | ref | agent`; optional decision tail `| Options: ... | Tradeoff: ... | Principle: P#`.
- Routing, in this order:
  1. Address-like text -> **hold**.
  2. Terms from two walled domains -> **hold**.
  3. Owner routing rules from the domain map (for example personal devices at work -> `personal`, unless the entry also names work business content, then a work pointer).
  4. A work-domain term -> that domain, **pointer line only** (date, source line number, type), no content.
  5. Isolated side-project term -> that domain (or `personal` if the domain does not exist yet).
  6. Work-like wording with no explicit domain term -> **hold**.
  7. Otherwise -> `personal` (or the adopter's default).
- Output per run and domain: one note per type, `raw/inbox/<domain>/<date>-<HHMMSS>-intake[-corrections].md`, front matter `filed_by: intake-gate`, `source: <log path>#L<n>`, `date`, `domain`, `type: decision | correction | backlog-done`. Corrections are tagged as an **override signal**.
- Held items: appended to `out/intake-unsorted.md` by date and line number only (never the text).
- Seen-state keyed by a hash of each line or item id. First run with no state marks everything as seen (no flood). `--since "YYYY-MM-DD HH:MM"` backfills. `--dry-run` prints what it would file.

## Invariants
- Never edits the logs, `wiki/`, `core/` or `raw/<domain>/`.
- Fails closed: secret scanner missing or any finding in the would-be output -> exit 1, nothing written, state not advanced.
- Quiet when nothing is new.
- An old log line reformatted later is not filed twice.

## Acceptance tests
Fixtures with fake domains and fake terms only:
- New personal decision -> one note in `raw/inbox/personal/`, `type: decision`, provenance present.
- New correction -> separate note, `type: correction`.
- Work-domain line -> pointer note with no words from the line body.
- Line naming both walled domains -> held; `out/intake-unsorted.md` has date + line number only.
- Routing-rule edge case (personal device + work office) -> personal; same entry plus a work business term -> work pointer.
- Address-like line -> held.
- First run without state -> files nothing; `--since` -> files the range.
- Rerun -> no new notes. Scanner missing -> exit 1, no files, state unchanged.

## Safety
- Never copy a held item's text anywhere. Never guess.
