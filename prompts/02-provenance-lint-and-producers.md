# 02 Provenance, raw manifest, lint and producer freshness

## Goal
Every new raw file says who filed it, from where and when; raw stays byte-identical forever; a deterministic, report-only linter enforces walls, schema, links and provenance; and a producers registry plus a quiet check tell you when an agent has stopped feeding the brain.

## Ask the adopter
1. Your timezone label (for dates).
2. Should broken links be warnings (default) or errors?
3. How many days before a `confirmed` page counts as stale (default 30)?
4. The producers (the `filed_by` names from prompt `05`), each with a start date and an optional window in days (default 14; longer for monthly producers). Where nudges go and where escalations go (your backlog).

## Build
- **Provenance module**: parses front matter on raw notes (`filed_by`, `source`, `date` as YYYY-MM-DD, optional `domain` that must match the folder) and per-entry provenance in staging files (`## [YYYY-MM-DD HH:MM TZ] title` followed by `filed_by:` and `source:` lines). Exposes `records(repo)` -> list of (path, filed_by, date). A **baseline file** lists legacy raw files exempt from the check (raw is append-only, so old files cannot be fixed).
- **Raw manifest**: `raw/MANIFEST.sha256` (sha256sum format); `--append` adds new files, `--check` fails on drift, missing or unlisted files. Excludes `README.md`, the manifest itself, `.gitkeep` and `raw/inbox/` (unsorted drop zone). Never rewrites existing lines.
- **Wiki lint** (no network, no LLM, never edits):
  - Errors (exit 1): link or raw citation across a walled pair; page folder vs `domain:` mismatch or missing; page outside `wiki/<domain>/`; manifest drift; missing core files; new raw markdown without provenance (markdown only; binaries and CSVs are skipped); stale generated INDEX or front matter (`--check` of the prompt `06` tools).
  - Warnings: broken `[[wikilinks]]` and relative links (ignore code spans and fences); other cross-domain links; flag terms in another domain (neutral lines exempt); mixed-raw citations (reported as MIXED); **auto-loaded files**: `core/` identity files and top-level docs that name another domain's flag terms (and, in identity files loaded in every session, even the domain names themselves, except neutral lines) as warnings, because they leak into every session; a `FLAG_ALLOWLIST` of page + domain + reason for deliberate, owner-approved mentions (never a link between walled domains); public-output terms on isolated-domain pages (reported as PUBLIC, strip before publishing); orphans; missing front matter fields; stale `confirmed` pages.
  - `--json`, `--strict` (links become errors), `--strict-domains`.
- Wiki page front matter schema: `domain`, `claim`, `sources` (raw paths or URLs), `last_confirmed`, `status` (`confirmed | unconfirmed`).

- **Producers registry** `scripts/producers.txt`: `name | since YYYY-MM-DD | window_days`, comments allowed. Roles that write only `wiki/` or reports are not listed; retired agents are removed.
- **Producer freshness check** (`silent-producer-check`): reads provenance records (latest `filed_by` per producer, case-insensitive), compares with each window, keeps state in a JSON file **outside** the repo (path overridable by env var). Output only when hit: `SILENT <name> last=<date|never> window=<n>d nudge=<k>/3`. At most one nudge per producer per 7 days, 3 in total; then one `ESCALATE <name> ...` line (put it on the backlog: fix, retire or accept silence); then silence until the producer files again, which resets its state. No output during the grace period (`since` + window). Flags: `--dry-run` (do not update state), `--today` (tests). Also exposes `last_filed()` for the scorecard in prompt `09`.

## Invariants
- The freshness check is read-only on the repo and sends nothing; the routine that calls it decides delivery. Quiet (no output, exit 0) when every producer is inside its window.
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
- Auto-loaded core file naming another domain's flag term -> warning; same term in an allowlisted page -> clean.
- Freshness, with fixtures and a fake clock: all fresh -> no output; one stale -> SILENT 1/3; same-day rerun -> nothing; +7d -> 2/3; +14d -> 3/3; +21d -> ESCALATE once; +28d -> silent; producer files again -> state reset; inside grace -> silent.

## Safety
- Never auto-fix. Never delete or rewrite raw files to make lint pass.
- No network and no messages from these tools.
