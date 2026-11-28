# Portable Context Stack

> A second brain your AI agents can share: one private Git repo that holds who you are, how you write, what you decided and what you know, split into walled domains and kept honest by small, tested automation.

This repo is the **framework**, not anyone's data. It gives you:

- **A structure**: layers (`core/`, `raw/`, `wiki/`, `out/`), domains with walls, logs for decisions and corrections, and a schema for every file type.
- **Build prompts** (`prompts/`): agent-agnostic instructions you paste into whatever coding or assistant agent you use (Claude Code, Cursor, Codex, OpenCode, Aider, Gemini CLI, ChatGPT, a hosted assistant with routines, ...). Your agent writes the scripts, tests, schedules and routines **for your machine and your tools**. Nothing here is a script you have to trust or deploy as-is.
- **Templates** (`templates/`): empty or clearly labeled EXAMPLE skeletons for the files the prompts expect. The example persona is the fictional **Alex Example**.

> **Why prompts instead of scripts?** Earlier versions shipped shell scripts. They broke on other machines, assumed one agent, and drifted from how the system actually evolved. A prompt with clear invariants and acceptance tests travels better: your agent builds the code in your language, against your paths and scheduler, and proves it works with tests before you rely on it.

## The model in one screen

```
session / approval / correction
  -> logs + write-back  -> raw/inbox/<domain>/   (provenance required)
  -> nightly: intake gate -> promote -> secret-gated backup
  -> librarian -> wiki/<domain>/ -> lint -> your review
  -> weekly: graph rebuild -> graph-first lookup cites wiki pages
  -> monthly: usage scorecard, principles refresh, agent memory export
```

Layers: `core/` (you only), `raw/` (append-only), `wiki/` (librarian), `out/` (proposals and held items), plus two logs (decisions, corrections). Domains are walled. Details and a diagram: [`docs/architecture.md`](docs/architecture.md). Rules every agent follows: [`docs/operating-principles.md`](docs/operating-principles.md).

## Adoption path

Each step is one prompt; each prompt ends with tests your agent must write and pass. Full index: [`prompts/README.md`](prompts/README.md).

| Tier | Prompts | You end up with |
|---|---|---|
| **1. Core** (an afternoon) | `00` bootstrap, `01` domains, `02` provenance + lint, `03` secret gate, `04` promote, `05` write-back + lookup | A private repo with walls, append-only raw, a secret gate, and agents that read and file the same way |
| **2. Daily loop** | `06` librarian, `07` intake gate, `08` nightly + scheduling, `09` usage validation | A cited wiki, a quiet nightly run, and proof every agent reads and feeds the brain |
| **3. Add-ons** | `10` graph, `11` outside chat + memory export, `12` decision model, `13` voice, `14` local CI | Graph-first lookup, capture from chat apps, decision prediction, your voice, merge evidence without hosted CI |

Getting your tools ready (Gemini, Meta, ChatGPT/Codex, Grok/Cursor, Claude, OpenCode, Perplexity, others): [`docs/tool-bootstrap.md`](docs/tool-bootstrap.md). Checking they actually use the brain: [`docs/usage-validation.md`](docs/usage-validation.md).

## Quick start

1. Create a **private** repo for your data (for example `my-context`). Never make it public; it will hold your life.
2. Copy `templates/` into it as the starting tree (or let prompt `00` do it).
3. Open your agent in that repo (setup per tool: [`docs/tool-bootstrap.md`](docs/tool-bootstrap.md)), paste the preamble from [`prompts/README.md`](prompts/README.md), then [`prompts/00-bootstrap-repo.md`](prompts/00-bootstrap-repo.md).
4. Answer the questions the prompt tells your agent to ask (your domains, timezone, scheduler, secret store).
5. Review the agent's branch. Merge when its tests pass and you agree.
6. Work through tier 1, then add tiers as you need them.

## What is deliberately not here

- No personal data, ever. Templates use the fictional Alex Example and domains `personal`, `work`, `consulting`, `side-project`, `shared`.
- No executable automation. Agents generate it per adopter, with tests.
- No hosted service. Git is the only required sync layer. Optional tools (a knowledge-graph builder, a note app, a secret scanner) are named by role, and the prompts tell your agent to fail closed or degrade gracefully if they are missing.

## Repo layout (this framework)

```
docs/        architecture, operating principles, usage validation, tool bootstrap, migration from v1
prompts/     README (preamble + tiered index) and prompts 00-14
templates/   EXAMPLE-only skeletons (AGENTS.md, core/, logs/, raw/, wiki/, out/, config/, validation/)
```

## Universal handoff one-liner

> _"Read AGENTS.md, then core/me.md and wiki/INDEX.md. Pick ONE domain for this task and load only its INDEX. Check corrections.md before acting. Look things up graph-first and cite wiki pages. Draft first; nothing leaves without my yes."_

## Contributing

Improvements are welcome as pull requests. Keep the framework free of personal data: run your own denylist search and a secret scan before you open one.
