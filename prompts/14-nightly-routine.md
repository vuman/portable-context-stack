# 14 Nightly routine

## Goal
One chained run each evening that moves the day's knowledge into the brain and backs it up, retries transient failures a bounded number of times, and stays silent unless something needs you.

## Ask the adopter
1. Run time in your timezone (default 21:00 local) and the machine or agent that runs it.
2. Where reports go (a chat with your agent, a file in `out/`, a notification).
3. How to ping the librarian after new raw lands (message, routine trigger, or "it runs on its own schedule").

## Build
A runner (script or routine prompt, whichever your platform schedules best) that does, in order, stopping the chain on the first hard failure:

1. `cd` to the repo, switch to the backup branch, fast-forward-only pull.
2. **Intake gate** (prompt `04`).
3. For each domain **from the domain map**: staging sync, then promote (prompt `03`).
4. If new raw landed: ping the librarian (prompt `05`); voice notes go to the voice proposal path (prompt `12`).
5. **Silent-producer check** (prompt `10`); forward its lines, if any.
6. **Backup** (prompt `13`).
7. Report: nothing when nothing happened; otherwise one short block: filed N per domain, held N (see `out/intake-unsorted.md`), producers silent, backup pushed or refused with reason.

Retry policy: a step that fails for a transient reason (network, lock) is retried up to **3** times with backoff; a gate or test failure is never retried, it stops the chain and reports. Weekly add-on (separate schedule): graph rebuild for changed domains (prompt `06`). Monthly add-ons: decision refresh (prompt `11`), memory export (prompt `09`).

## Invariants
- The domain loop reads the domain map; a new domain joins without editing the runner.
- The run is idempotent: a second run the same night files nothing and pushes nothing.
- No step sends anything outside the configured report channel.

## Acceptance tests
Using a temp clone and a local bare remote:
- Seed one decision line and one inbox note -> one run files both, commits, pushes; report lists 2 filed.
- Rerun -> no output.
- Make the secret gate fail -> chain stops before backup; report names the step; nothing pushed.
- Simulate a transient pull failure twice then success -> run completes; on 4 failures -> stops after 3 retries and reports.

## Safety
- Never force push. Never merge review branches. Never edit `core/`.
