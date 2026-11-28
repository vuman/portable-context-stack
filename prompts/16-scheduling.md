# 16 Scheduling for your platform

## Goal
The nightly, weekly and monthly jobs run on whatever scheduler you actually have, with logs you can find and no duplicate runners.

## Ask the adopter
1. Where jobs should run: an always-on machine (Linux, macOS, Windows), hosted CI, or an agent platform with scheduled routines.
2. Timezone. (Schedulers differ: cron uses the machine's zone, hosted CI usually uses UTC.)
3. The job list and times. Default:

   | Job | When (local) | Prompt |
   |---|---|---|
   | Nightly chain | daily ~21:00 | 14 |
   | Read-only audit | daily, after the nightly chain | 05 |
   | Librarian ingest | weekdays morning, or on ping | 05 |
   | Graph rebuild | weekly | 06 |
   | Silent-producer check | inside nightly (weekly is fine) | 10 |
   | Decision refresh | monthly | 11 |
   | Memory export | monthly, 1st | 09 |
   | Voice proposal | monthly | 12 |

## Build
Pick the matching adapter; generate only that one:
- **cron / systemd timers (Linux)**: entries with `TZ=` or `CRON_TZ=`, a lock (`flock`) so runs never overlap, output appended to a log file outside the repo, a PATH that includes the secret scanner.
- **launchd (macOS)**: a `LaunchAgent` plist per job with `StartCalendarInterval`, stdout/stderr paths, `EnvironmentVariables` PATH; load with `launchctl bootstrap gui/$UID`.
- **Windows Task Scheduler**: `schtasks` XML or command per job, running the shell through Git Bash or WSL.
- **GitHub Actions (or another hosted CI)**: `schedule` cron in UTC (convert and comment the local time), read-only for audit jobs; any job that pushes uses a scoped token and the backup script with its secret gate; concurrency group per job.
- **Agent routines** (hosted assistants that support scheduled prompts): one routine per job whose prompt is the job's runner instructions from its build prompt, including: run the commands, cap retries at 3, report only when there is something to report, never send or merge.
- A `scripts/schedule-status` that lists the installed jobs and their last run time from logs, quiet output format.

## Invariants
- Exactly one scheduler owns each job (no cron and agent routine both running the nightly chain).
- Every scheduled job is quiet on success with nothing new.

## Acceptance tests
- Dry-install into a temp location (or `--print` mode) and verify generated entries parse (crontab syntax check, `plutil -lint`, YAML parse, etc.).
- A lock test: two overlapping starts -> the second exits immediately with one line.
- `schedule-status` lists every job from the table.

## Safety
- Do not install schedules on the real system until I approve the generated entries.
