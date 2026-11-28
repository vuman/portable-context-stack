# Portable Context Stack

> A second brain your AI agents can share: one private Git repo that holds who you are, how you write, what you decided and what you know, split into walled domains and kept honest by small, tested automation.

This repo is the **framework**, not anyone's data. It gives you:

- **A structure**: layers (`core/`, `raw/`, `wiki/`, `out/`), domains with walls, logs for decisions and corrections, and a schema for every file type.
- **Build prompts** (`prompts/`): agent-agnostic instructions you paste into whatever coding or assistant agent you use (Claude Code, Cursor, Codex, OpenCode, Aider, Gemini CLI, ChatGPT, a hosted assistant with routines, ...). Your agent writes the scripts, tests, schedules and routines **for your machine and your tools**. Nothing here is a script you have to trust or deploy as-is.
- **Templates** (`templates/`): empty or clearly labeled EXAMPLE skeletons for the files the prompts expect. The example persona is the fictional **Alex Example**.

> **Why prompts instead of scripts?** Earlier versions shipped shell scripts. They broke on other machines, assumed one agent, and drifted from how the system actually evolved. A prompt with clear invariants and acceptance tests travels better: your agent builds the code in your language, against your paths and scheduler, and proves it works with tests before you rely on it.

## The model in one screen

| Layer | Path | Lifetime | Who writes |
|---|---|---|---|
| Core | `core/` (identity, voice, rules, attention, long-term-context) | Lifelong, slow | **You.** Agents only propose diffs. |
| Staging | `raw/inbox/<domain>/` | Until the next promote | Any agent (write-back), the intake gate |
| Raw | `raw/<domain>/<kind>/` + `raw/MANIFEST.sha256` | Append-only, forever | Promote step only |
| Wiki | `wiki/<domain>/<kind>/` + generated `INDEX.md`, `wiki/log.md` | Synthesized, revised | Librarian agent |
| Graph | `graph-out/<domain>/` (gitignored, derived) | Rebuilt weekly | Graph build step |
| Out | `out/` (proposals, held items, audit reports) | Until you decide | Librarian, auditor, intake gate |
| Logs | `decisions.md`, `corrections.md` (capture points) | Append-only | Any agent, on your words only |

```
session / approval / correction
  -> logs + write-back  -> raw/inbox/<domain>/   (provenance required)
  -> nightly: intake gate -> promote -> secret-gated backup
  -> librarian -> wiki/<domain>/ -> lint -> your review
  -> weekly: graph rebuild -> graph-first lookup cites wiki pages
  -> monthly: decision principles refresh, agent memory export
```

Full picture with a diagram: [`docs/architecture.md`](docs/architecture.md). The rules every agent follows: [`docs/operating-principles.md`](docs/operating-principles.md).

## Adoption path

Work through it in order. Each step is one prompt; each prompt ends with tests your agent must write and pass. Stop after any step and you still have something useful.

| Stage | Prompts | You end up with |
|---|---|---|
| **1. Foundation** (an afternoon) | `00` bootstrap, `01` domains, `02` provenance + lint, `03` promote | A private repo with layers, walls, append-only raw and a linter |
| **2. Capture** | `07` write-back skill, `08` end-of-chat capture, `04` intake gate | Every agent files durable facts; your decision and correction logs flow in automatically |
| **3. Synthesis** | `05` wiki librarian, `06` graph build + query, `12` voice guide | A cited wiki, graph-first lookup, drafts that sound like you |
| **4. Judgment** | `11` decision model | Decision records and principles agents use to predict (never approve) your call |
| **5. Operations** | `13` secret gate + backup, `14` nightly routine, `10` silent-producer check, `09` memory export, `15` local CI, `16` scheduling | A quiet nightly loop that only speaks when something needs you |

Start here: [`prompts/README.md`](prompts/README.md). It has the preamble to paste before every prompt and the full prompt index.

## Quick start

1. Create a **private** repo for your data (for example `my-context`). Never make it public; it will hold your life.
2. Copy `templates/` into it as the starting tree (or let prompt `00` do it).
3. Open your agent in that repo and paste the preamble from [`prompts/README.md`](prompts/README.md), then [`prompts/00-bootstrap-repo.md`](prompts/00-bootstrap-repo.md).
4. Answer the questions the prompt tells your agent to ask (your domains, timezone, scheduler, secret store).
5. Review the agent's branch. Merge when its tests pass and you agree.
6. Continue down the adoption path.

## What is deliberately not here

- No personal data, ever. Templates use the fictional Alex Example and domains `personal`, `work`, `consulting`, `side-project`, `shared`.
- No executable automation. Agents generate it per adopter, with tests.
- No hosted service. Git is the only required sync layer. Optional tools (a knowledge-graph builder, a note app, a secret scanner) are named by role, and the prompts tell your agent to fail closed or degrade gracefully if they are missing.

## Repo layout (this framework)

```
README.md                  you are here
docs/
  architecture.md          layers, flows, roles, mermaid diagram
  operating-principles.md  approvals, loops and graphs, corrections, safety
  migrating-from-v1.md     moving from the old script-based template
prompts/
  README.md                preamble + index; how to run a prompt with any agent
  00..16-*.md              numbered build prompts
templates/
  AGENTS.md, LOADME.md     agent schema and chat-UI loader (EXAMPLE placeholders)
  core/                    me, voice, rules, attention, long-term-context
  logs/                    decisions.md, corrections.md
  raw/                     raw-note, staging entry
  wiki/                    page, decision record, principles page
  out/                     intake-unsorted
  config/                  domains, producers, routing rules, gitleaks allowlist hints
```

## Universal handoff one-liner

> _"Read AGENTS.md, then core/me.md and wiki/INDEX.md. Pick ONE domain for this task and load only its INDEX. Check corrections.md before acting. Look things up graph-first and cite wiki pages. Draft first; nothing leaves without my yes."_

## Contributing

Improvements are welcome as pull requests. Keep the framework free of personal data: run your own denylist search and a secret scan before you open one.
