# 03 Secret gate, ops guard and promote

## Goal
Nothing secret or private is ever committed, and inbox drops move into append-only raw one domain at a time, with bad files **held** instead of half-filed.

## Ask the adopter
1. Secret scanner (default gitleaks release binary) and false-positive allowlist entries (by path or rule, never value).
2. Raw kinds per domain (default `notes/`).
3. Private patterns to block in `ops/` besides secrets: private network ranges and hostnames you use (described, not listed in the prompt), street-address patterns, answer-key file names.

## Build
- `secret-gate staged|history|files <paths>`: fail closed (scanner missing or any finding -> exit 1, install hint); redacted output; history mode scans history, not the working tree. `pre-commit` and `pre-push` hooks.
- `ops-guard [--root ops]`: catches what the scanner does not: private network addresses (RFC 1918, CGNAT/VPN ranges, except loopback), VPN hostnames, street addresses (the same address pattern the intake gate and graph export use, kept in one shared module), and any decision-test answer key. Prints `file:line rule` only. Exit 0 clean, 1 on a hit.
- `sync-memory <domain>`: archive a non-empty `raw/inbox/<domain>/agent-memory-staging.md` to `agent-memory-staging-<date>-<HHMMSS>.md` (add `-N` if that name exists in the inbox **or** in `raw/<domain>/notes/`, so two runs a day both promote) and leave a header-only staging file.
- `promote <domain>`: for each inbox markdown file (skip live staging, `_`-prefixed, `.gitkeep`, unsorted): **before moving**, run the secret gate and provenance check. A failing file is **HELD**: it stays in the inbox and prints `HOLD <file>: <rule>` (path and rule only); the rest still promote. Destination `inbox/<domain>/<kind>/f.md` -> `raw/<domain>/<kind>/f.md`, direct files -> `raw/<domain>/notes/`; never overwrite; append manifest; stage exact paths; staged gate (on failure unstage and roll back); local commit `raw(<domain>): promote N inbox drop(s)`. Exit **0** all promoted or nothing to do, **1** any HOLD or gate failure, **2** usage (missing or unknown domain). `--dry-run`, `--status`, `--unsorted` (lists drops with no domain, never files them).
- **Importing an outside store** (a notes folder or tracker that lived outside the repo): copy durable notes into `raw/inbox/<domain>/` with provenance, scrub addresses, phone numbers, account numbers and other domains' items; never commit secrets, state exports, scripts, binaries or screenshots; add one **index note** listing what stayed out and where it lives; leave a README pointer at the old path; keep a private backup outside the repo.

## Invariants
- One domain per run; a file never changes domain; existing raw is never edited.
- Fail closed: no scanner, nothing moves. Quiet when the inbox is empty. No push, no force, no `git add -A`.

## Acceptance tests
- Fake secret staged -> pre-commit blocks; scanner missing -> blocks; `history` finds a secret in an old commit.
- `ops-guard`: private IP, VPN hostname, address and an answer-key file each give one `file:line rule`; loopback passes; values never printed.
- Two `sync-memory` runs the same day -> two archives, both promote.
- Promote two good notes -> both filed, manifest +2, one commit, exit 0. One note without provenance plus one good -> good filed, bad stays, one HOLD line, exit 1. Unknown domain -> exit 2. Gate failing on staged -> rolled back. Empty inbox -> silent, exit 0. Rerun -> no-op.

## Safety
- Test only in temp repos with obviously fake secrets. Never scan or print real secret stores.
