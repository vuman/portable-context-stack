# 13 Secret gate and backup push

## Goal
Nothing with a secret is ever committed or pushed, and the repo is backed up to its private remote nightly through an allowlist, without force and without surprises.

## Ask the adopter
1. Secret scanner to use (default: gitleaks, official release binary). Is it installed? Where?
2. The remote and branch to back up (default `origin main`).
3. Paths the nightly backup may commit (default: `raw/`, `scripts/`, selected `out/` audit reports; **not** `core/`, not `wiki/` unless you choose).
4. Any allowlist entries the scanner needs for false positives (by path or rule, never by secret value).

## Build
- `secret-gate staged|history`: staged mode scans the index (pre-commit); history mode scans full history (pre-push, backup). Exit 1 if the scanner is missing or finds anything. Output redacted. Scanner config file in the repo with path allowlists for derived folders.
- `pre-commit` and `pre-push` hooks calling the gate.
- `backup [--dry-run]`: always runs the gate first (also in dry run); refuses to run off the backup branch; `fetch` + fast-forward-only pull; stages **only** allowlisted paths; commits with a dated message if anything changed; runs the gate on staged; pushes without force; never merges review branches; quiet when nothing changed.

## Invariants
- Fail closed everywhere. Never `--no-verify`, never `git add -A`, never force push.
- `core/` is never in the default allowlist.
- Graph output and env files stay gitignored, and the gate config excludes them so caches cannot block a push.

## Acceptance tests
- Fake secret staged -> pre-commit blocks; scanner hidden from PATH -> blocks.
- Backup on a non-backup branch -> refuses with one line (dry run explains and exits 0).
- Backup with a change in an allowlisted path and one outside it -> only the allowlisted file is committed.
- Diverged remote -> fast-forward fails, nothing pushed, one clear line.
- Nothing changed -> no output, no commit.

## Safety
- Test against a local bare remote in a temp dir, never your real remote.
