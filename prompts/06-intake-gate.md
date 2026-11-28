# 06 Intake gate

## Goal
Every new line in `ops/decisions.md` and `ops/corrections.md`, and every backlog item marked done, reaches `raw/inbox/<domain>/` the same night as a note with provenance, without guessing a domain or leaking work content.

## Ask the adopter
1. Backlog source (`ops/backlog/graph.json`, another export, or none) and its done marker.
2. Confirm the routing rules from the domain map (prompt `01`).

## Build
- Parse both log formats (skip prose examples), the optional decision tail `| Options | Tradeoff | Principle`, and backlog items by id. A correction later **reformatted** by an agent (original kept) counts once.
- Route in order: address-like text -> **hold**; two walled domains -> **hold**; owner routing rules; work term -> that domain as a **pointer only** (date, source line, type; a work term beats the isolated project); isolated-project term -> that domain (or `personal` if it does not exist yet); work-like wording with no term -> **hold**; else `personal`.
- Output per run and domain: `raw/inbox/<domain>/<date>-<HHMMSS>-intake[-corrections].md` with `filed_by: intake-gate`, `source: ops/<log>#L<n>`, `date`, `domain`, `type: decision | correction | backlog-done`. Corrections are tagged as an override signal.
- Holds go to `out/intake-unsorted.md` by date and line number only. Seen-state outside tracked files; first run marks everything seen; `--since` backfills; `--dry-run`.

## Invariants
- Never edits the logs, `wiki/`, `core/` or `raw/<domain>/`. Fail closed on the secret scanner (nothing written, state not advanced). Quiet when nothing is new. Output passes provenance lint.

## Acceptance tests
Fake domains and terms: personal decision -> one note with provenance; correction -> separate note; work line -> pointer with no body words; walled pair -> held by line number only; routing edge case both ways; address -> held; first run files nothing, `--since` files the range; reformatted correction filed once; map without the isolated domain -> `personal`; rerun -> nothing; scanner missing -> exit 1, nothing written.

## Safety
- Never copy a held item's text anywhere. Never guess.
