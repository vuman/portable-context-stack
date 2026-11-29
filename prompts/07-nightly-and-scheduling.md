# 07 Nightly chain, backup and scheduling

## Goal
One evening run moves the day's knowledge into the brain and backs it up; weekly and monthly jobs keep it healthy; everything runs on the scheduler you have, retries transient failures at most 3 times and stays silent unless something needs you.

## Ask the adopter
1. Run time (default 21:00 local) and the machine or agent that runs it.
2. Where reports go and how to ping the librarian.
3. Backup remote and branch (default `origin main`) and allowlisted paths (default `raw/`, `ops/`, `graph/`, `scripts/`, `docs/`, pointer files, scanner config, audit reports; **not** `core/`).
4. Which scheduler owns each job (cron/systemd, launchd, Task Scheduler, hosted CI, agent routines). See `docs/tool-bootstrap.md`.

## Build
- **Backup** `backup [--dry-run]`: history gate first (also in dry run); refuse off the backup branch; warn about review branches with unique commits, never merge them; fast-forward-only pull; stage **tracked** allowlisted files only (`git add -u`) plus new audit reports and new `ops/` files. Run `ops-guard` (prompt `03`) first: on a hit, `ops/` is held (`file:line rule`), everything else still backs up, and the job exits **4** so the report names it. Staged gate, commit, history gate, push without force. Exit 0 ok or nothing to do, 1 gate failure, 2 usage, 4 ops held. A new domain's first `graph/<domain>/` needs one manual `git add`.
- **Nightly chain**, stopping on the first hard failure: pull -> intake gate (`06`) -> per domain from the map: `sync-memory`, `promote` (a HOLD is reported, not fatal) -> backup -> librarian ping if new raw -> freshness check (`02`) -> report: nothing when nothing happened, else one block (filed per domain, held items, silent producers, backup result).
- **Other jobs**: auditor after the nightly; librarian ingest; weekly graph rebuild + export (`09`); monthly usage probes and scorecard (`08`), decision refresh and voice proposal (`10`), memory export (`04`).
- **Retries**: transient (network, lock) up to 3 with backoff; gate, lint or test failures never retried.
- **Scheduler adapter** for the chosen owner only: cron/systemd (`TZ=`, `flock`, logs outside the repo), launchd plist, `schtasks`, hosted CI (UTC cron, concurrency group, scoped token), or agent routines (self-contained prompts; background runs may start with no context and may skip runs, so check). `schedule-status` lists jobs and last runs.

## Invariants
- The domain loop reads the map. Idempotent nightly. No force push, no merge, no `core/`, no `git add -A`. One scheduler per job.

## Acceptance tests
Temp clone + local bare remote: one decision line and one inbox note -> filed, committed, pushed; rerun silent. Gate failing -> stops before backup. Two transient failures then success -> completes; four -> stops after 3. Backup: off-branch refused; untracked file outside the allowlist not committed; private IP in `ops/` -> `ops/` held, rest pushed, exit 4; diverged remote -> nothing pushed. Adapter entries parse; overlapping start exits at once.

## Safety
- Test against a local bare remote. Install schedules only after the owner approves the entries.
