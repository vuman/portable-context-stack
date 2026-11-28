# 03 Staging sync and promote

## Goal
Inbox drops move into append-only raw, one domain per run, with manifest, secret gate and a local commit. Session staging files are archived and reset so the next session starts clean.

## Ask the adopter
1. Raw kinds you want under each domain (default `notes/`; others like `articles/`, `exports/`, `pdfs-summarized/`).
2. Should the promote commit locally only (default) or also push? (Default: never push; backup does that.)

## Build
- `sync-memory <domain>`: if `raw/inbox/<domain>/agent-memory-staging.md` has entries, move it to `agent-memory-staging-YYYY-MM-DD.md` in the same inbox (suffix if it exists) and leave a fresh header-only staging file.
- `promote <domain>`: for each file in `raw/inbox/<domain>/` (except the live staging file and held/unsorted subfolders): validate provenance, pick the kind folder, refuse to overwrite an existing raw path (add a suffix), move it to `raw/<domain>/<kind>/`, append its hash to the manifest, run the secret gate on staged changes, commit locally with `raw(<domain>): promote N inbox drop(s)`.
- `promote --unsorted`: lists drops with no domain (for example a generic export folder) and exits; never files them.
- Dry-run mode for both.

## Invariants
- One domain per run. A file never changes domain.
- Never edits or deletes an existing file under `raw/<domain>/`.
- Quiet when the inbox is empty. One line per promoted file otherwise.
- Fails closed on a missing or failing secret gate: nothing moved, nothing committed.

## Acceptance tests
- Promote with two notes -> both in `raw/<domain>/notes/`, manifest +2 lines, one commit, inbox empty except staging.
- Name collision -> suffixed, original untouched (hash unchanged).
- Note missing provenance -> refused with one line, stays in inbox.
- Scanner removed from PATH -> exit non-zero, no moves, no commit.
- Empty inbox -> no output, exit 0, no commit.
- Second run is a no-op.

## Safety
- No push, no force, no `git add -A`: stage exact paths.
