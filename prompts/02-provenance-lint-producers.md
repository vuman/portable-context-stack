# 02 Provenance, raw manifest, lint and producer freshness

## Goal
Every new raw file says who filed it, from where and when; raw stays byte-identical; a deterministic report-only linter enforces walls, schema, links and provenance; a quiet check says when a producer stops feeding the brain.

## Ask the adopter
1. Broken links: warnings (default) or errors? Days before a `confirmed` page is stale (default 30)?
2. Producers (`filed_by` names from prompt `04`), each with a start date and window in days (default 14). Where nudges and escalations go.

## Build
- **Provenance**: front matter `filed_by`, `source`, `date`, optional `domain` (must match the folder) on raw notes; per-entry `filed_by:`/`source:` lines in staging files. `records(repo)` -> (path, filed_by, date). A reviewed **baseline file** exempts legacy raw (append-only, unfixable).
- **Raw manifest** `raw/MANIFEST.sha256`: `--append`, `--check` (drift, missing, unlisted). Excludes `README.md`, the manifest, `.gitkeep`, `raw/inbox/`.
- **Lint** (no network, never edits). Errors: walled-pair link or citation; page folder vs `domain:` mismatch; page outside `wiki/<domain>/`; manifest drift; missing core files; new raw markdown without provenance; stale generated files (`--check` of prompt `05` tools). Warnings: broken links (ignore code); other cross-domain links; flag terms in another domain (neutral lines and `FLAG_ALLOWLIST` exempt); auto-loaded files (`core/`, top-level docs) naming another domain's flag terms; public-output terms on isolated pages; orphans; missing front matter; stale pages. `--json`, `--strict`.
- **Producers registry** `scripts/producers.txt` (`name | since | window_days`). Wiki-only roles are not listed.
- **Freshness check**: latest `filed_by` per producer vs window; state file **outside** the repo. Prints only `SILENT <name> last=<date|never> window=<n>d nudge=<k>/3`, at most one nudge per 7 days, 3 total, then one `ESCALATE`, then silence until it files again (state resets). Grace period = `since` + window. `--dry-run`, `--today`. Exposes `last_filed()` for prompt `08`.

## Invariants
- Read-only and deterministic. Quiet (exit 0, no output) when clean. Reports name file and line, never secret or address text.
- The baseline only grows by a reviewed commit.

## Acceptance tests
Fixtures with fake domains: walled link -> one ERROR; link into shared clean; folder mismatch, missing `filed_by`, staging entry without `source:` -> errors; baseline-listed file clean; one changed byte in raw -> manifest error; flag term elsewhere -> warning, neutral line clean; link inside a code fence ignored. Freshness with a fake clock: fresh -> silent; stale -> 1/3; same-day rerun silent; +7d 2/3; +14d 3/3; +21d ESCALATE once; +28d silent; filing resets; grace silent.

## Safety
- Never auto-fix, never rewrite raw, no network, no messages.
