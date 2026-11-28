# 04 Staging sync and promote

## Goal
Inbox drops move into append-only raw, one domain per run, with manifest, secret gate and a local commit. Session staging files are archived and reset so the next session starts clean.

## Ask the adopter
1. Raw kinds you want under each domain (default `notes/`; others like `articles/`, `exports/`, `pdfs-summarized/`).
2. Should the promote commit locally only (default) or also push? (Default: never push; backup does that.)

## Build
- `sync-memory <domain>`: if `raw/inbox/<domain>/agent-memory-staging.md` has entries, move it to `agent-memory-staging-YYYY-MM-DD.md` in the same inbox (suffix if it exists) and leave a fresh header-only staging file.
- `promote <domain>`: for each markdown file in `raw/inbox/<domain>/` (skip the live staging file, `_`-prefixed files, `.gitkeep`, held/unsorted folders): run the secret gate on the files **before moving them**, validate provenance (a file that fails stays in the inbox with one line; raw is append-only, so a bad file promoted once can never be fixed), choose the destination (`inbox/<domain>/<kind>/f.md` -> `raw/<domain>/<kind>/f.md`; a file directly in the inbox -> `raw/<domain>/notes/`), refuse to overwrite an existing raw path, move it, append hashes to the manifest, stage only the moved files and the manifest, re-run the gate on staged changes (on failure unstage and roll the moves back), commit locally with `raw(<domain>): promote N inbox drop(s)`. Defense in depth: skip any file whose folder is not the run's domain.
- `promote --unsorted`: lists drops with no domain (for example a generic export folder) and exits; never files them.
- `--dry-run` (prints `WOULD PROMOTE`) and `--status` (counts) for both.

## Invariants
- One domain per run. A file never changes domain.
- Never edits or deletes an existing file under `raw/<domain>/`.
- Quiet when the inbox is empty. One line per promoted file otherwise.
- Fails closed on a missing or failing secret gate: nothing moved, nothing committed.

## Acceptance tests
- Promote with two notes -> both in `raw/<domain>/notes/`, manifest +2 lines, one commit, inbox empty except staging.
- Name collision -> skipped with a line, original untouched (hash unchanged).
- Note missing provenance -> refused with one line, stays in inbox.
- Scanner removed from PATH -> exit non-zero, files still in the inbox, no commit. Gate failing on staged -> moves rolled back.
- Empty inbox -> no output, exit 0, no commit.
- Second run is a no-op.

## Safety
- No push, no force, no `git add -A`: stage exact paths.
