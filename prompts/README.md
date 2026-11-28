# Build prompts

Each file is a prompt you paste into **your** agent (Claude Code, Cursor, Codex, OpenCode, Gemini/Antigravity, Grok, a hosted assistant with routines, a chat app with code execution, ...). The agent asks a few questions, builds the scripts, tests and schedules for your setup, runs the tests and opens a draft PR in your private context repo. See [`docs/tool-bootstrap.md`](../docs/tool-bootstrap.md) for getting a specific tool ready.

## How to run a prompt

1. Open your agent with your context repo as the working directory (no shell? ask for files as output plus the test commands, and run them yourself).
2. Paste the **preamble**, then the prompt file.
3. Answer its questions; stop it if it builds before asking.
4. Read the test output, review the draft PR, merge only when you agree.

## Preamble (paste before every prompt)

```text
You are helping build part of my personal second brain, a private Git repo following the
Portable Context Stack framework. For this task:
1. Read AGENTS.md, core/rules.md and corrections.md first; a correction beats this prompt.
2. Ask only the questions under "Ask the adopter" (skip any already answered), in one message.
3. Use Python 3 standard library + POSIX shell unless I say otherwise. No new paid services.
4. Work on feat/<topic>-<date>, commit locally, open a DRAFT PR. Never merge, force push,
   rewrite history or `git add -A`.
5. Write the acceptance tests as real tests, run them, show me the output. Fix and rerun at most
   3 times, then stop and report.
6. No secrets, ID or account numbers, addresses or health records in any file, fixture or commit.
   raw/ is append-only; core/ changes only with my explicit yes; never mix walled domains.
7. Generated jobs are quiet on success. Finish with: files created, how to run, test results,
   what is scheduled, anything you were unsure about.
```

## Index

Build in tiers. Stop after any tier and you still have something useful.

**Tier 1: Core (an afternoon of agent time plus your answers).** A safe repo that agents can read and feed.

| # | Prompt | Builds | Needs |
|---|---|---|---|
| 00 | [bootstrap-repo](00-bootstrap-repo.md) | Tree, `AGENTS.md`, tool pointer files, health check, optional front door | none |
| 01 | [domains](01-domains.md) | The single domain map: walls, flag terms, routing, data handling | 00 |
| 02 | [provenance-lint-and-producers](02-provenance-lint-and-producers.md) | Provenance, raw manifest, lint, producers registry, freshness check | 01 |
| 03 | [secret-gate](03-secret-gate.md) | Fail-closed secret gate and hooks | 00 |
| 04 | [promote](04-promote.md) | Staging sync and promote into append-only raw | 01, 02, 03 |
| 05 | [write-back-and-lookup-skills](05-write-back-and-lookup-skills.md) | The read and write instructions every agent follows | 01, 02 |

**Tier 2: Daily loop.** The brain maintains itself and tells you if it stops.

| # | Prompt | Builds | Needs |
|---|---|---|---|
| 06 | [wiki-librarian](06-wiki-librarian.md) | Librarian rules, front matter and index tools, read-only auditor | 02 |
| 07 | [intake-gate](07-intake-gate.md) | Decision, correction and backlog intake with routing and holds | 01, 02, 03 |
| 08 | [nightly-and-scheduling](08-nightly-and-scheduling.md) | Nightly chain, backup, all schedules for your scheduler | 04, 07, 02, 03 |
| 09 | [usage-validation](09-usage-validation.md) | Canary, wall and write-back probes, freshness, monthly scorecard | 02, 04, 05 |

**Tier 3: Add-ons.** Take what you need.

| # | Prompt | Builds | Needs |
|---|---|---|---|
| 10 | [graph-build-and-query](10-graph-build-and-query.md) | Per-domain graphs and graph-first lookup | 06 |
| 11 | [outside-chat-and-memory-export](11-outside-chat-and-memory-export.md) | Capture from chat apps, monthly memory export | 05 |
| 12 | [decision-model](12-decision-model.md) | Decision records, principles, decide-like-owner protocol, refresh | 07, 06 |
| 13 | [voice-guide](13-voice-guide.md) | `core/voice.md` from your real writing, learning loop | 00 |
| 14 | [local-ci](14-local-ci.md) | Hosted CI plus identical local fallback | 02, 03 |

## Prompt format

Every prompt has the same sections: **Goal**, **Ask the adopter**, **Build**, **Invariants**, **Acceptance tests**, **Safety**.
