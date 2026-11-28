# 02 Provenance, raw manifest and lint

## Goal
Every new raw file says who filed it, from where and when; raw stays byte-identical forever; and a deterministic, report-only linter enforces walls, schema, links and provenance in CI and locally.

## Ask the adopter
1. Your timezone label (for dates).
2. Should broken links be warnings (default) or errors?
3. How many days before a `confirmed` page counts as stale (default 30)?

## Build
- **Provenance module**: parses front matter on raw notes (`filed_by`, `source`, `date` as YYYY-MM-DD, optional `domain` that must match the folder) and per-entry provenance in staging files (`## [YYYY-MM-DD HH:MM TZ] title` followed by `filed_by:` and `source:` lines). Exposes `records(repo)` -> list of (path, filed_by, date). A **baseline file** lists legacy raw files exempt from the check (raw is append-only, so old files cannot be fixed).
- **Raw manifest**: `raw/MANIFEST.sha256`; `--append` adds new files, `--check` verifies every listed hash. Never rewrites existing lines.
- **Wiki lint** (no network, no LLM, never edits):
  - Errors (exit 1): link or raw citation across a walled pair; page folder vs `domain:` mismatch or missing; page outside `wiki/<domain>/`; manifest drift; missing core files; new raw markdown without provenance; stale generated INDEX.
  - Warnings: broken `[[wikilinks]]` and relative links (ignore code spans and fences); other cross-domain links; flag terms in another domain (neutral lines exempt); mixed-raw citations (reported as MIXED); public-output terms on isolated-domain pages (reported as PUBLIC, strip before publishing); orphans; missing front matter fields; stale `confirmed` pages.
  - `--json`, `--strict` (links become errors), `--strict-domains`.
- Wiki page front matter schema: `domain`, `claim`, `sources` (raw paths or URLs), `last_confirmed`, `status` (`confirmed | unconfirmed`).

## Invariants
- Lint is read-only and deterministic: same tree, same output.
- Provenance applies to new files only; the baseline never grows except by an explicit, reviewed commit.
- Reports never print secret-looking strings or address-like text; they name file and line.

## Acceptance tests
Build fixture trees in a temp dir (fake domains `alpha`, `beta` walled; `personal`, `shared`):
- Walled cross-link -> exit 1 with one ERROR line. Link into `shared` -> clean.
- Folder/domain mismatch -> error. Missing `filed_by` on a new raw note -> error; same file listed in baseline -> clean.
- Staging entry without `source:` -> error.
- Modify one byte of a manifest-listed raw file -> error.
- Flag term in another domain -> FLAG warning; the neutral line -> clean.
- Public-output term on an isolated-domain page -> PUBLIC warning, exit 0.
- Link inside a fenced code block is ignored.

## Safety
- Never auto-fix. Never delete or rewrite raw files to make lint pass.
