# Build prompts

Each file here is a prompt you paste into **your** agent (Claude Code, Cursor, Codex, OpenCode, Aider, Gemini CLI, ChatGPT with code execution, a hosted assistant with routines, ...). The agent asks you a few questions, builds the scripts, tests and schedules for your setup, runs the tests, and opens a draft PR in your private context repo.

## How to run a prompt

1. Open your agent with your context repo as the working directory.
2. Paste the **preamble** below, then the prompt file's contents.
3. Answer the agent's questions. If it starts building before asking, stop it.
4. Read the acceptance test output. Review the draft PR. Merge only when you agree.

Agents without a shell (pure chat UIs) can still run these: ask for the files as downloadable output plus the exact test commands, and run them yourself.

## Preamble (paste before every prompt)

```text
You are helping me build part of my personal second brain, a private Git repo that follows the
Portable Context Stack framework. Rules for this whole task:

1. Ask before you build. Ask only the questions listed under "Ask the adopter" (skip ones already
   answered in AGENTS.md or core/rules.md), in one message.
2. Use my language and tools. Default to Python 3 standard library + POSIX shell unless I say
   otherwise. No new paid services. Optional tools must degrade gracefully or fail closed as stated.
3. Read AGENTS.md, core/rules.md and corrections.md (if present) first. A correction beats anything
   in this prompt.
4. Work on a new branch named feat/<topic>-<YYYY-MM-DD>. Commit locally. Open a DRAFT pull request
   if a remote exists. Never merge, never force push, never rewrite history, never `git add -A` in
   generated automation.
5. Write the acceptance tests listed in the prompt as real, runnable tests in the repo, run them,
   and show me the output. Capped loop: fix and rerun at most 3 times; if still failing, stop and
   report what you tried.
6. Never write secrets, tokens, passwords, account numbers, ID numbers, street addresses or health
   records into any file, test fixture, commit message or log. Use obviously fake fixtures.
7. raw/ is append-only. core/ changes only with my explicit yes (propose a diff in out/ instead).
8. Respect domain walls: never put content from two walled domains in one file, fixture or query.
9. Keep output quiet: generated jobs print nothing on success with nothing new, and print one
   clear line per problem.
10. When done, summarize: files created, how to run, test results, what is scheduled (if anything),
    and anything you were unsure about.
```

## Index

| # | Prompt | Builds | Depends on |
|---|---|---|---|
| 00 | [bootstrap-repo](00-bootstrap-repo.md) | Repo tree, `AGENTS.md`, loaders for your tools, `.gitignore`, pre-commit secret hook | none |
| 01 | [domains](01-domains.md) | The single domain map + walls, flag terms, neutral lines, routing rules | 00 |
| 02 | [provenance-and-lint](02-provenance-and-lint.md) | Provenance parser, raw manifest, wiki lint (walls, schema, links, provenance) | 01 |
| 03 | [promote](03-promote.md) | Staging archive + per-domain promote into append-only raw | 01, 02, 13 (gate) |
| 04 | [intake-gate](04-intake-gate.md) | Decisions/corrections/backlog intake with routing, holds, fail-closed scan | 01, 02, 13 (gate) |
| 05 | [wiki-librarian](05-wiki-librarian.md) | Librarian instructions, front matter filler, index builder, read-only auditor | 02 |
| 06 | [graph-build-and-query](06-graph-build-and-query.md) | Per-domain graph build, canonicalize, graph-first query helper | 05 |
| 07 | [write-back-skill](07-write-back-skill.md) | A write-back skill/instruction for every agent you use | 01, 02 |
| 08 | [end-of-chat-capture](08-end-of-chat-capture.md) | End-of-session capture prompt/hook | 07 |
| 09 | [memory-export](09-memory-export.md) | Monthly request for each agent to export what it remembers | 07 |
| 10 | [silent-producer-check](10-silent-producer-check.md) | Producers registry + quiet-until-hit coverage check | 02 |
| 11 | [decision-model](11-decision-model.md) | Decision records, principles, decide-like-owner protocol, monthly refresh | 04, 05 |
| 12 | [voice-guide](12-voice-guide.md) | `core/voice.md` from your real sent writing, plus a learning loop | 00 |
| 13 | [backup-with-secret-gate](13-backup-with-secret-gate.md) | Secret gate (staged + history) and allowlisted backup push | 00 |
| 14 | [nightly-routine](14-nightly-routine.md) | The chained nightly run with capped retries and quiet reporting | 03, 04, 10, 13 |
| 15 | [local-ci](15-local-ci.md) | Hosted CI (read-only) + an identical local CI fallback | 02, 13 |
| 16 | [scheduling](16-scheduling.md) | Schedules for your platform: cron, launchd, systemd, Task Scheduler, GitHub Actions, agent routines | 14 |

## Prompt format

Every prompt has the same sections so any agent can follow it:

- **Goal**: what exists when the prompt is done.
- **Ask the adopter**: the only questions the agent should ask.
- **Build**: components and their interfaces.
- **Invariants**: behaviors that must hold, always.
- **Acceptance tests**: tests the agent must write, run and show.
- **Safety**: what the agent must never do while building or running it.
