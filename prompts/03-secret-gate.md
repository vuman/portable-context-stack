# 03 Secret gate and hooks

## Goal
Nothing with a secret is ever committed or pushed. One gate script, used by hooks, promote, intake, backup and CI, fails closed.

## Ask the adopter
1. Secret scanner (default: gitleaks, official release binary). Installed? Where?
2. Allowlist entries the scanner needs for false positives (by path or rule, never by secret value).

## Build
- `secret-gate staged|history`: staged mode scans the index (pre-commit); history mode scans full git history (pre-push, backup, CI). Exit 1 if the scanner is missing or finds anything. Output redacted. Scanner config in the repo allowlists derived paths only (graph output, local state) so caches never block a push.
- Optional `secret-gate files <paths...>` to scan files before they are moved or filed (used by promote and intake).
- `pre-commit` and `pre-push` hooks calling the gate. Install via the hooks path set in prompt `00`.

## Invariants
- Fail closed everywhere: scanner missing -> non-zero exit and a clear install hint. Never `--no-verify`.
- History mode scans history, not the working tree, so gitignored caches cannot block pushes.
- The gate never prints secret values.

## Acceptance tests
- Fake secret staged -> pre-commit blocks; scanner hidden from PATH -> blocks; clean change -> passes.
- `history` mode finds a fake secret in an earlier commit of a temp repo.
- `files` mode flags a fixture file and passes a clean one.

## Safety
- Test only against temp repos with obviously fake secrets. Never scan or print the owner's real secret stores.
