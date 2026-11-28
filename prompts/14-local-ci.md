# 14 Hosted CI and local CI fallback

## Goal
Every pull request is checked by the same read-only checks whether hosted CI is available or not (billing limits, outages, private-repo minutes), so a merge decision always has a green run behind it.

## Ask the adopter
1. Your hosting platform and whether its CI is available for private repos on your plan.
2. Whether you have a machine that can run a self-hosted runner (optional; no permission changes without your yes).
3. How you want local results recorded (PR comment you post yourself, a file in `out/`, a commit status).

## Build
- `ci-local`: one entry point that runs, in order and in a clean temp worktree of the PR head: secret gate (history), raw manifest check, wiki lint, provenance check, all unit tests under `scripts/tests/`, the no-hardcoded-domains test (prompt `01`). Prints a one-line summary per check and an overall PASS/FAIL; exit code reflects the result.
- Hosted workflow(s) calling **the same** entry point: read-only permissions (`contents: read`), full-history checkout for the secret scan, pinned scanner version, no commits or pushes from CI, no secrets needed.
- Tests live in one folder and each prompt's acceptance tests are part of the run, so `ci-local` is the single merge gate.
- A short `docs` note in the repo: when hosted CI is unavailable, run `ci-local` on the PR head, record the result as chosen in question 3, and treat that as the merge evidence; the first hosted run afterward is the follow-up proof.

## Invariants
- Hosted and local CI run identical checks (the workflow only calls `ci-local`).
- CI never writes to the repo.

## Acceptance tests
- `ci-local` on a clean fixture branch -> PASS; with a walled cross-link -> FAIL naming lint; with a fake secret -> FAIL naming the gate.
- The workflow file lints (for example with the platform's validator or a YAML parse) and has no write permissions.

## Safety
- No branch-protection or permission changes without your yes. No admin-override merges.
