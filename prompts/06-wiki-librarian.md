# 06 Wiki librarian and read-only auditor

## Goal
New raw material becomes cited wiki pages in the right domain, with generated indexes and an append-only log, on a review branch. A separate read-only auditor reports problems without fixing them.

## Ask the adopter
1. Which agent plays librarian (it can be the one reading this) and how it is triggered (after the nightly promote, on a schedule, by hand).
2. How you want to review (draft PR per batch, or a weekly PR).
3. Which agent (if any) plays the read-only auditor and when it runs.

## Build
- **Librarian instructions** (a skill, rules file or system prompt in your agent's format): read only new raw since the last run, one domain per batch; update an existing page before creating a near-duplicate; one concept per page under `wiki/<domain>/<kind>/`; every claim bullet links its raw source; summarize, never copy raw verbatim; cross-domain mentions that must stay are plain text `name _(other domain, not linked)_`; drafts and `core/` proposals go to `out/`.
- **Front matter filler**: fills `domain` (from folder, never overwritten), `claim`, `sources`, `last_confirmed` (newest commit touching the page or a cited raw source), `status` (`unconfirmed` if no sources or stale). Idempotent.
- **Index builder**: deterministic (no timestamps, so `--check` is stable). `wiki/INDEX.md` (domains + page counts only, tiny) and `wiki/<domain>/INDEX.md` (one line per page grouped by folder: path, claim, status); `--log "op | title"` appends `## [YYYY-MM-DD] op | title` to `wiki/log.md` only if that exact header is not already there.
- **Refresh wrapper**: filler -> index -> lint, quiet on success.
- **Auditor instructions**: run lint, write `out/audit-YYYY-MM-DD.md` only when there are findings, never commit, never fix; proposed fixes are drafts for the librarian. The nightly backup job (prompt `08`) has audit reports on its allowlist, so the auditor itself never needs commit rights.
- Front matter filler and index builder both support `--check` (exit 1 if anything would change) so lint and CI can detect stale generated files.

## Invariants
- The librarian never writes `raw/`. The auditor never writes anything but its report.
- Generated INDEX files are never hand-edited.
- Pages from walled domains are never in one batch, commit or PR.

## Acceptance tests
- Filler is idempotent (second run, zero diff) and never changes an existing `domain`.
- Index counts match a fixture tree; log append adds exactly one line.
- Refresh on a clean fixture prints nothing; on a broken link prints one line.
- A dry run of the librarian on two fixture raw notes produces pages whose `sources` cite them and pass lint.

## Safety
- No `core/` edits without my yes. No merge.
