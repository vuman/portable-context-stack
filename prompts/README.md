# Build prompts

Paste a prompt into **your** agent with your private context repo open. The agent asks a few questions, builds the scripts, tests and schedules for your setup, runs the tests and opens a draft PR. Tool setup: [`docs/tool-bootstrap.md`](../docs/tool-bootstrap.md).

## Preamble (paste before every prompt)

```text
You are building part of my second brain, a private Git repo that follows the Portable Context
Stack framework.
1. Read AGENTS.md (note its Context layout version), core/rules.md and ops/corrections.md first;
   a correction beats this prompt.
2. Ask only the questions under "Ask the adopter" that are not answered yet, in one message.
3. Python 3 standard library + POSIX shell unless I say otherwise. No new paid services.
4. Branch feat/<topic>-<date>, commit locally, open a DRAFT PR. Never merge, force push, rewrite
   history or `git add -A`.
5. Write the acceptance tests as real tests, run them, show me the output. Fix and rerun at most
   3 times, then stop and report.
6. No secrets, IDs, account numbers, addresses, private network addresses or health records in any
   file, fixture or commit. raw/ is append-only; core/ changes only with my yes; never mix walled
   domains. If you change layout or load order, bump the layout version (prompt 00).
7. Jobs are quiet on success. Finish with: files, how to run, test results, what is scheduled,
   anything unsure.
```

No shell? Ask for the files plus the test commands and run them yourself.

## Index

| Tier | # | Prompt | Builds | Needs |
|---|---|---|---|---|
| **Core** (an afternoon) | 00 | [bootstrap](00-bootstrap.md) | Tree, `ops/`, `AGENTS.md` with layout version, `HANDOFF.md`, pointers, health check, `ci-local` | none |
| | 01 | [domains](01-domains.md) | The single domain map: walls, flag terms, routing, data handling | 00 |
| | 02 | [provenance-lint-producers](02-provenance-lint-producers.md) | Provenance, raw manifest, lint, producers and freshness | 01 |
| | 03 | [secret-gate-and-promote](03-secret-gate-and-promote.md) | Secret gate, ops guard, staging sync, promote with HOLD | 01, 02 |
| | 04 | [agent-skills](04-agent-skills.md) | Write-back, lookup, outside-chat capture, memory export | 01, 02 |
| **Daily loop** | 05 | [librarian](05-librarian.md) | Librarian rules, front matter and index tools, read-only auditor | 02 |
| | 06 | [intake-gate](06-intake-gate.md) | `ops/` logs and backlog into the inbox, with holds | 01, 03 |
| | 07 | [nightly-and-scheduling](07-nightly-and-scheduling.md) | Nightly chain, allowlisted backup, all schedules | 03, 06 |
| | 08 | [usage-validation](08-usage-validation.md) | Layout, read, wall, write and freshness probes; scorecard | 02, 03, 04 |
| **Add-ons** | 09 | [graph](09-graph.md) | Per-domain graph, query helper, committed graph summaries | 05 |
| | 10 | [owner-model](10-owner-model.md) | Decision records, principles, decision test, voice guide | 05, 06 |

Every prompt has: **Goal**, **Ask the adopter**, **Build**, **Invariants**, **Acceptance tests**, **Safety**.
