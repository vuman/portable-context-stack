# 05 Wiki librarian and read-only auditor

## Goal
New raw becomes cited wiki pages in the right domain, with generated indexes and an append-only log, on a review branch; a separate auditor reports problems without fixing them.

## Ask the adopter
1. Which agent is librarian and what triggers it (nightly ping, schedule, by hand).
2. Review style (draft PR per batch or weekly).
3. Which agent (if any) audits, and when.

## Build
- **Librarian instructions**: only new raw since the last run, one domain per batch; update before creating near-duplicates; one concept per page in `wiki/<domain>/<kind>/`; every claim links its raw source; summarize, never copy; a mention that must stay across domains is plain text `name _(other domain, not linked)_`; drafts and `core/` proposals go to `out/`.
- **Front matter filler**: `domain` (from folder, never overwritten), `claim`, `sources`, `last_confirmed`, `status`. Idempotent.
- **Index builder**, deterministic: `wiki/INDEX.md` (domains + counts) and `wiki/<domain>/INDEX.md` (path, claim, status per page); `--log "op | title"` appends to `wiki/log.md` once.
- Both tools support `--check` (exit 1 if anything would change). A refresh wrapper runs filler -> index -> lint, quiet on success.
- **Auditor**: runs lint, writes `out/audit-YYYY-MM-DD.md` only with findings, never commits or fixes. The nightly backup allowlists audit reports.

## Invariants
- Librarian never writes `raw/`; auditor writes only its report; generated files are never hand-edited; walled domains never share a batch, commit or PR.

## Acceptance tests
- Filler idempotent and never changes `domain`; index counts match a fixture; log append adds one line; refresh silent when clean, one line on a broken link; two fixture raw notes -> pages citing them that pass lint.

## Safety
- No `core/` edits without the owner's yes. No merge.
