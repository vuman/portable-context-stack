# ops/: front door (EXAMPLE)

Read first in every session, then follow `AGENTS.md`. Pointers, never copies of originals.

| File | What | Who writes |
|---|---|---|
| `sources.md` | Pointers to systems of record (backlog, trackers, helpers) | Owner's chief agent |
| `domains.md` | Which agent owns which work; what must not cross | Owner's chief agent |
| `decisions.md`, `corrections.md` | Append-only logs, newest first | Any agent, on the owner's own words |
| `policies/` | Standing policies the owner approved | Owner's chief agent |
| `backlog/graph.json` | Optional dependency graph of open work | Backlog loop |
| `decision-test.md`, `decision-test-answers/` | Blind test: questions and agent picks only; the answer key never lives here | Tested agents |

Never write here: secrets, IDs, account numbers, addresses, phone numbers, health data, private network addresses or hostnames. `scripts/ops-guard` and the secret gate hold `ops/` back from the nightly push when they find one. Work-domain log lines are one-line pointers only.
