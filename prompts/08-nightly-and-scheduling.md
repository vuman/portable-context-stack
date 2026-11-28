# 08 Nightly routine, backup and scheduling

## Goal
One chained run each evening moves the day's knowledge into the brain and backs it up; weekly and monthly jobs keep it healthy; all of it runs on the scheduler you actually have, retries transient failures a bounded number of times, and stays silent unless something needs you.

## Ask the adopter
1. Run time in your timezone (default 21:00 local) and the machine or agent that runs it.
2. Where reports go (a chat with your agent, a file in `out/`, a notification) and how to ping the librarian after new raw lands (message, routine trigger, or "it runs on its own schedule").
3. Backup remote and branch (default `origin main`) and the paths the backup may commit (default `raw/`, `scripts/`, `docs/`, loader files, scanner config, selected `out/` audit reports; **not** `core/`, and `wiki/` only if you choose).
4. Which scheduler owns the jobs: always-on machine (cron, systemd timers, launchd, Task Scheduler), hosted CI, or an agent platform with scheduled routines. See `docs/tool-bootstrap.md` for what each tool can schedule. Each job has exactly one owner.

## Build
**Backup job** `backup [--dry-run]`: always runs the history gate first (also in dry run); refuses to run off the backup branch (dry run explains and exits 0); fetch; warns about review branches that hold commits not on the backup branch and never merges them; fast-forward-only pull; stages only **already-tracked** allowlisted files (`git add -u`) plus new audit reports, so unfinished untracked work cannot ride along; if nothing is staged and nothing is ahead, quiet no-op; if only unpushed commits exist, gate and push them; otherwise staged gate, commit with a dated message, history gate, push without force.

**Nightly chain**, stopping on the first hard failure:
1. `cd` to the repo, switch to the backup branch, fast-forward-only pull.
2. **Intake gate** (prompt `07`).
3. For each domain **from the domain map**: staging sync, then promote (prompt `04`).
4. **Backup**.
5. If new raw landed: ping the librarian (prompt `06`); voice-pattern notes go to the voice proposal path (prompt `13`).
6. **Producer freshness check** (prompt `02`); forward its lines.
7. Report: nothing when nothing happened; otherwise one short block: filed N per domain, held N (see `out/intake-unsorted.md`), producers silent, backup pushed or refused and why.

**Other jobs** (separate schedules): read-only audit shortly after the nightly chain, writing `out/audit-<date>.md` only when findings exist and never committing; librarian ingest (weekday morning or on ping); graph rebuild weekly (prompt `10`); usage scorecard monthly (prompt `09`); decision refresh monthly (prompt `12`); memory export on the 1st (prompt `11`); voice proposal monthly (prompt `13`).

**Retry policy**: a transient failure (network, lock) is retried up to **3** times with backoff; a gate, lint or test failure is never retried: it stops the chain and reports. Quiet until hit.

**Scheduler adapter** (generate only the one matching question 4):
- **cron / systemd timers**: entries with `CRON_TZ=`/`TZ=`, a lock (`flock`) so runs never overlap, logs outside the repo, PATH including the secret scanner.
- **launchd (macOS)**: one LaunchAgent plist per job with `StartCalendarInterval`, log paths and `EnvironmentVariables` PATH; load with `launchctl bootstrap gui/$UID`.
- **Windows Task Scheduler**: one task per job via `schtasks`, running the shell through Git Bash or WSL.
- **GitHub Actions or other hosted CI**: `schedule` cron in UTC (comment the local time), read-only for audit jobs; a job that pushes uses a scoped token, the backup job and its gates, and a concurrency group.
- **Agent routines** (platform-scheduled prompts): one routine per job whose prompt is that job's instructions from this file: run the commands, cap retries at 3, report only when there is something to report, never send or merge. Remember background runs may start with **no prior context** and may skip runs when credits or access lapse, so make each prompt self-contained and check for skipped runs.
- `schedule-status`: lists installed jobs and their last run from logs; quiet format.

## Invariants
- The domain loop reads the domain map; a new domain joins without editing the runner.
- Idempotent: a second run the same night files nothing and pushes nothing.
- No force push, no merge of review branches, no `core/` edits, no `git add -A`. No step sends anything outside the configured report channel.
- Exactly one scheduler owns each job.

## Acceptance tests
Temp clone and local bare remote:
- Seed one decision line and one inbox note -> one run files both, commits, pushes; report says 2 filed. Rerun -> no output.
- Secret gate failing -> chain stops before backup; report names the step; nothing pushed.
- Transient pull failure twice then success -> completes; 4 failures -> stops after 3 retries and reports.
- Backup: off the backup branch -> refuses (dry run exits 0); an untracked file outside the audit-report pattern is not committed; diverged remote -> fast-forward fails, nothing pushed, one line; nothing changed -> silent.
- Adapter dry-install (`--print` or temp location): generated entries parse (crontab syntax check, `plutil -lint`, YAML parse); two overlapping starts -> the second exits immediately with one line; `schedule-status` lists every job.

## Safety
- Test against a local bare remote, never the real one. Do not install schedules on the real system until the owner approves the generated entries.
