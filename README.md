# Portable Context Stack

> A second brain your AI agents can share: one private Git repo that holds who you are, how you write, what you decided and what you know, split into walled domains and kept honest by small, tested automation.

This repo is the **framework**, not anyone's data:

- **Structure**: `core/`, `ops/`, `raw/`, `wiki/`, `graph/`, `out/`, walled domains, and a schema for every file.
- **Build prompts** (`prompts/`): paste them into any agent (coding agents, CLI agents, hosted assistants with routines). Your agent writes the scripts, tests and schedules **for your machine**. Nothing here is code you have to trust as-is.
- **Templates** (`templates/`): EXAMPLE-only skeletons. The persona is the fictional **Alex Example**.

Prompts travel better than scripts: your agent builds the code in your language and paths, and proves it with tests before you rely on it.

## The model in one screen

```
session / approval / correction
  -> write-back -> raw/inbox/<domain>/ (provenance)    ops/ logs (owner's words only)
  -> nightly: intake gate -> promote (secret gate, HOLD bad files) -> guarded backup
  -> librarian -> wiki/<domain>/ -> lint -> your review
  -> weekly: graph rebuild -> committed graph/<domain>/GRAPH.md -> graph-first lookup cites wiki
  -> monthly: usage probes (layout version first), principles refresh, memory export
```

`AGENTS.md` starts with a **layout version**; bump it on any layout or load-order change and re-import snapshot tools. Details, diagram and operating principles: [`docs/architecture.md`](docs/architecture.md).

## Adoption path

Each prompt ends with tests your agent must write and pass. Index and preamble: [`prompts/README.md`](prompts/README.md).

| Tier | Prompts | You end up with |
|---|---|---|
| **1. Core** | `00` bootstrap, `01` domains, `02` provenance + lint, `03` secret gate + promote, `04` agent skills | A private repo with walls, append-only raw, a secret gate, an ops front door, and agents that read and file the same way |
| **2. Daily loop** | `05` librarian, `06` intake gate, `07` nightly, `08` usage validation | A cited wiki, a quiet nightly run, proof every agent reads and feeds the brain |
| **3. Add-ons** | `09` graph, `10` owner model | Committed per-domain graph summaries, decision prediction and your voice |

Tool setup: [`docs/tool-bootstrap.md`](docs/tool-bootstrap.md). Proving use: [`docs/usage-validation.md`](docs/usage-validation.md).

## Quick start

1. Create a **private** repo for your data. Never make it public.
2. Open your agent in it, paste the preamble from [`prompts/README.md`](prompts/README.md), then [`prompts/00-bootstrap.md`](prompts/00-bootstrap.md). It copies `templates/` and asks you about domains, timezone, scheduler and secret store.
3. Review its draft branch; merge when tests pass and you agree. Continue through tier 1.
4. Give every other tool only the bootstrap snippet from `templates/HANDOFF.md`.

Coming from v1 (scripts)? Keep your data, run prompt `00` against the existing repo; it adds what is missing and never rewrites raw.

## Not here on purpose

No personal data. No executable automation. No hosted service; Git is the only sync layer. Optional tools (graph builder, note app, secret scanner) are named by role and every prompt fails closed without them.

## Layout

```
docs/       architecture (+ principles), tool bootstrap, usage validation
prompts/    README (preamble + index) and prompts 00-10
templates/  AGENTS.md, HANDOFF.md, core/, ops/, raw/, wiki/, config/, validation/
```

## Contributing

Pull requests welcome. Keep it free of personal data: run a denylist search and a secret scan first.
