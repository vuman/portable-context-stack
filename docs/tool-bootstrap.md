# Getting your AI tools ready

The framework is agent-agnostic. This page tells you, per tool, **what role it can play**, **where its persistent instructions live**, **how it reaches your repo**, **how scheduling works** and **what limits to expect**. Product facts below were checked against each vendor's own documentation on 2026-11-29; anything I could not confirm there is marked **(unverified)** or **(press-reported)**. These products change monthly, so re-check the linked page before relying on a limit.

## Roles

| Role | Meaning | Needs |
|---|---|---|
| **Builder** | Runs the build prompts, writes scripts and tests, opens draft PRs | A shell, git, your repo checkout |
| **Scheduler host** | Runs the nightly and periodic jobs unattended | A shell on a fresh checkout, plus a scheduler or routine |
| **Lookup** | Reads the brain to answer questions (graph-first, cites wiki pages) | Read access to `wiki/` and the lookup skill |
| **Capture** | Feeds the brain from chats it cannot commit from | The capture prompt and a drop point (prompt `04`) |

A tool with a shell and a scheduler can hold all four. A chat app usually holds **Lookup** (read-only snapshot) and **Capture** only.

## Capability matrix

`Yes` = documented by the vendor. `Partial` = works with a caveat in the section below. `?` = not verified.

| Tool | Builder | Scheduler host | Lookup | Capture | Reads `AGENTS.md` natively | Headless run |
|---|---|---|---|---|---|---|
| Claude Code | Yes | Yes (cloud scheduled tasks) | Yes | Yes | Partial (use a `CLAUDE.md` pointer) | `claude -p` |
| Codex CLI / cloud | Yes | Partial (ChatGPT scheduled tasks, Codex cloud) | Yes | Yes | Yes | `codex exec` |
| Cursor (editor, CLI, cloud agents) | Yes | Yes (Automations) | Yes | Yes | Yes | `agent -p` |
| Grok Build (CLI) | Yes | Partial (`/loop` is session-bound) | Yes | Yes | Yes | `grok -p` |
| Grok Bot | Yes | Yes (routines) | Yes | Yes | Partial (pointer file) | n/a (it is the host) |
| OpenCode | Yes | No built-in scheduler | Yes | Yes | Yes | `opencode run` |
| Antigravity (app, CLI) | Yes | ? | Yes | Yes | Yes (`AGENTS.md` or `GEMINI.md`) | ? |
| Gemini CLI | Yes | No built-in scheduler | Yes | Yes | Only if `context.fileName` lists it | ? |
| Gemini app (Tasks, formerly Spark) | No | Yes (schedules) | Partial (via connected apps) | Yes | No (skills, connected apps) | n/a |
| ChatGPT app (Projects, scheduled tasks) | No | Partial (not folder-bound) | Partial (uploaded or linked sources) | Yes | No | n/a |
| ChatGPT dots | No | Yes (always-on) | Partial | Yes | No (uses Codex for repos) | n/a |
| Claude app (Projects) | No | Partial | Partial (project knowledge) | Yes | No | n/a |
| Claude Duet | No | Yes (always-on) | Partial | Yes | No | n/a |
| Meta Muse | ? | Yes (background tasks, press-reported) | ? | Yes | ? | n/a |
| Perplexity (Projects, Computer) | No | Yes (Computer schedules) | Partial (project files) | Yes | No | n/a |
| Perplexity Comet | No | ? | Partial | Yes | No | n/a |

**Pointer files.** Prompt `00` creates tiny pointer files (`CLAUDE.md`, `GEMINI.md`, `.cursor/rules/...`, and so on) that say "read `AGENTS.md`". That makes every tool above load the same rules even when it does not read `AGENTS.md` itself.

**Data handling.** Before connecting a tool to a domain, check the data-handling table in `core/rules.md`. A tool that retains data or trains on it should only see the domains that allow that.

**Getting the brain into any tool.** Paste only the pointer-only bootstrap snippet from `HANDOFF.md` ("Load <repo>, read AGENTS.md, report the layout version, follow its load order; without a shell use `graph/<domain>/GRAPH.md`"). Tools that read the Git host directly need nothing else. Tools that import a **snapshot** (project files, uploads, import codes) do not update themselves: after every layout version bump, re-import, then ask the tool to report the version again. An older version means a stale copy. The first usage probe (prompt `08`) checks exactly this.

---

## Google

### Antigravity (app and CLI)
- **Role:** Builder, Lookup, Capture.
- **Instructions:** `AGENTS.md` or `GEMINI.md` in the workspace folder or any parent up to the repo root; global `~/.gemini/AGENTS.md` or `~/.gemini/GEMINI.md`; `.agents/rules/*.md` (needs frontmatter with a `trigger`). Subfolders below the workspace are not loaded. Rules are re-read before each turn. [Rules](https://antigravity.google/docs/rules/), [Customization discovery](https://antigravity.google/docs/customization-discovery/).
- **Repo access:** open your context repo as the workspace; the CLI is `agy`.
- **Scheduling:** not verified for Antigravity itself. Run the nightly chain from your OS scheduler (prompt `07`).
- **Limits:** 24 KB per rule file, 20,000-token budget for always-on rules, so keep `AGENTS.md` short and let it point at the files.
- **Setup:** 1) Open the repo. 2) Confirm `AGENTS.md` loads by asking "list the rules you loaded". 3) Paste the preamble and prompt `00`.

### Gemini CLI
- **Role:** Builder, Lookup, Capture.
- **Instructions:** `GEMINI.md` (global `~/.gemini/GEMINI.md`, project and parents). To use `AGENTS.md`, set `context.fileName` in `settings.json` to include it. `/memory show` prints what loaded. [GEMINI.md](https://geminicli.com/docs/cli/gemini-md/), [Configuration](https://geminicli.com/docs/reference/configuration/).
- **Headless and scheduling:** not verified in this pass; check the CLI docs, and use the OS scheduler.
- **Setup:** add `"context": {"fileName": ["AGENTS.md", "GEMINI.md"]}` to `~/.gemini/settings.json`, start in the repo, run `/memory show`.

### Gemini app: Tasks (formerly Spark), skills
- **Role:** Scheduler host for read-only or capture jobs, Capture. Not a builder.
- **Naming:** Google's help page says Spark was renamed **Task** (Chat/Task toggle). Spark was introduced May 19, 2026 on the Antigravity harness ([blog](https://blog.google/innovation-and-ai/products/gemini-app/next-evolution-gemini-app/)). The Nov 17, 2026 release note describes Tasks rolling out free in several countries ([release notes](https://gemini.google/release-notes/)).
- **Instructions:** **skills** (reusable instructions with optional reference files; replacing Gems from November 2026 for personal accounts). Put the lookup and write-back skills (prompt `04`) here. [Skills](https://blog.google/products-and-platforms/products/gemini/automate-tasks-with-skills/).
- **Repo access:** through connected apps (Drive, Docs, custom MCP on Spark). Direct GitHub access is **(unverified)**. Practical route: export the wiki to a Drive folder and attach it.
- **Scheduling:** a task plus a schedule plus skills. Up to 15 tasks run at once; personal Google accounts only for now; available in the mobile app, Mac app and web. [Help](https://support.google.com/gemini/answer/17094507).
- **Setup:** create the two skills, create a task "every night file my end-of-day capture into the drop point" with a schedule, test with the manual checklist.

## Meta

### Muse (sometimes written "Muse.ai")
- **Naming:** the official name is **Muse**, "Meta's personal AI agent" ([ai.meta.com/muse](https://ai.meta.com/muse/)), powered by the Muse Spark model family ([model post](https://ai.meta.com/blog/introducing-muse-spark-msl/)). The `muse.ai` address appears in Meta's launch posts. Muse Code (coding agent, [dev.meta.ai](https://dev.meta.ai/models/muse-spark)) and a Mac app exist.
- **Role:** Capture and a background scheduler for simple jobs (all **press-reported**: an always-on agent with a cloud VM, connected apps, approvals before sending or buying, and memory it can be told to forget). No documented instruction file or repo access was found, so treat it as **Capture only** until you test it.
- **Setup:** give it the capture prompt (prompt `04`) and a drop point; validate with the manual checklist; do not give it work domains until you have read its data terms.

## OpenAI

### Codex CLI and Codex cloud
- **Role:** Builder, Scheduler host (cloud), Lookup, Capture.
- **Instructions:** `AGENTS.md`, global `~/.codex/AGENTS.md`, repo root down to the working directory; 32 KiB default cap. `/init` scaffolds one. [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md).
- **Headless:** `codex exec "..."` (read-only sandbox by default; add `--sandbox workspace-write` to write; project config only for trusted projects; keep API keys out of job-level env in workflows that run repo code). [Non-interactive mode](https://learn.chatgpt.com/docs/non-interactive-mode).
- **Scheduling:** the CLI has no Scheduled UI; schedules live in ChatGPT web or desktop ([Scheduled tasks](https://learn.chatgpt.com/docs/automations)). Codex cloud runs tasks on OpenAI-managed environments you prepare and publish ([Using Codex cloud](https://help.openai.com/en/articles/20001545-using-codex-cloud)).
- **Setup:** run `codex` in the repo, ask it to summarize loaded instructions, then paste the preamble and prompt `00`.

### ChatGPT app (Projects, scheduled tasks)
- **Role:** Capture, Lookup over a snapshot, scheduled reminders.
- **Instructions:** Project instructions (override global custom instructions); files per project 5, 25 or 40 by plan; app links to Drive or Slack. No folder access. [Projects](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
- **Scheduling:** [Scheduled tasks](https://help.openai.com/en/articles/10291617-scheduled-tasks-in-chatgpt); tasks created in a project cannot read that project's files, and active-task caps range 3 to 15 by plan.
- **Setup:** create a Project "Second brain (read-only)", paste the lookup skill text as instructions, upload the files listed in `HANDOFF.md` (including `graph/<domain>/GRAPH.md`); re-import after each layout version bump.

### dots
- **Naming:** **dots** is a real OpenAI product: always-on agents in ChatGPT with their own cloud computer, announced Sept 29, 2026 ([announcement](https://openai.com/index/introducing-dots/), [help](https://help.openai.com/en/articles/20001530-getting-started-with-your-dot)). Plan and region availability is limited (not in the EEA, UK or Switzerland at the time of writing).
- **Role:** Scheduler host for light jobs, Capture. It starts from ChatGPT memory and uses Codex and connected apps; Custom Rules set what it may do alone and what needs approval.
- **Repo access:** via Codex and connected apps; confirm in your account.
- **Setup:** add a Custom Rule "never write to `core/`, never merge, draft PRs only", give it the write-back skill text, validate with prompt `08`.

## xAI and Cursor

### Grok Bot
- **Role:** Builder, Scheduler host (routines), Lookup, Capture; it has a persistent Linux box, git, connectors and a scheduler.
- **Instructions:** its own skills and memory, plus the repo's `AGENTS.md` and pointer file. **No public documentation link was verified for Grok Bot itself.**
- **Setup:** connect the git host, create a routine per scheduled job from prompt `07`, and load the write-back and lookup skills.

### Grok Build (CLI) and the Grok app
- **Grok Build:** reads `AGENTS.md`, `CLAUDE.md` and `.grok/rules/*.md`; `grok inspect` lists what loaded. `/loop` schedules prompts but loops are session-bound, expire after 7 days and are capped at 50, so use the OS scheduler with `grok -p` for durable jobs. [AGENTS.md](https://docs.x.ai/build/features/project-rules), [Background tasks](https://docs.x.ai/build/features/background-tasks), [CLI reference](https://docs.x.ai/build/cli/reference).
- **Grok app (chat):** scheduled tasks **(unverified)** from first-party sources; use as Capture only.

### Cursor
- **Role:** Builder, Scheduler host, Lookup, Capture.
- **Instructions:** `AGENTS.md` (root and nested) or `.cursor/rules/*.mdc`; the CLI also reads `AGENTS.md` and `CLAUDE.md` at the root. [Rules](https://cursor.com/docs/rules), [CLI](https://cursor.com/docs/cli/using).
- **Headless:** `agent -p`; without `--force` it rejects actions that need approval. [Headless](https://cursor.com/docs/cli/headless).
- **Scheduling:** **Automations** run cloud agents on cron schedules or events (GitHub, Slack, webhooks); a schedule can run without a repo, so set the repo explicitly for jobs that edit it. [Automations](https://cursor.com/docs/cloud-agent/automations).
- **Setup:** connect the repo, create one automation per scheduled job from prompt `07`, set the prompt to "read AGENTS.md first".

## Anthropic

### Claude Code
- **Role:** Builder, Scheduler host, Lookup, Capture.
- **Instructions:** `CLAUDE.md` (user, project, local; parents and subfolders load as documented); `AGENTS.md` handling is described on the memory page, so keep a `CLAUDE.md` pointer to be safe. `/context all` shows what loaded. [Memory](https://code.claude.com/docs/en/memory).
- **Headless:** `claude -p`. **Do not use `--bare` for validation probes**: it skips `CLAUDE.md`, skills and auto memory. [Headless](https://code.claude.com/docs/en/headless).
- **Scheduling:** cloud **scheduled tasks** (formerly routines) with schedule, API and GitHub triggers on your selected repos, research preview, at most hourly; branches are `claude/`-prefixed; runs appear as you. [Scheduled tasks](https://code.claude.com/docs/en/routines).
- **Setup:** `claude` in the repo, `/init` is not needed (prompt `00` writes the file), then paste the preamble and a prompt.

### Claude app (Projects)
- **Role:** Capture, Lookup over project knowledge.
- **Instructions:** account **Instructions**, plus **project instructions** and knowledge files (paid plans). A newer Projects version is rolling out in beta. [Personalization](https://support.claude.com/en/articles/10185728-understanding-claude-s-personalization-features), [Projects](https://support.claude.com/en/articles/9517075-what-are-projects).
- **Setup:** create a Project, paste the lookup skill as instructions, upload the `HANDOFF.md` file set; re-import after each version bump.

### Claude Duet
- **Naming:** **Claude Duet** is real: a proactive agent app in research preview (waitlist, Pro, Max, Ultra), announced Oct 21, 2026 ([announcement](https://claude.com/resources/articles/claude-duet), [product page](https://claude.com/product/claude-duet)).
- **Role:** Capture and a light scheduler. It carries over memory, skills and connected apps from your Claude account, checks apps every few hours and asks before sending, paying or deleting. It is built for work tasks. Repo access is via connectors **(unverified for GitHub)**.
- **Setup:** add the capture prompt as a skill, point it at the drop point, validate with the manual checklist.

## OpenCode
- **Role:** Builder, Lookup, Capture; any model provider.
- **Instructions:** `AGENTS.md` (global `~/.config/opencode/AGENTS.md`, then parents; falls back to `CLAUDE.md`); `instructions` array in `opencode.json` adds files or URLs. [Instructions](https://opencode.ai/docs/instructions/).
- **Headless:** `opencode run "..."`; permission requests are auto-rejected unless you pass `--auto`. [CLI](https://opencode.ai/docs/cli/commands), [Config](https://opencode.ai/docs/config/).
- **Scheduling:** none built in; use cron, systemd or CI calling `opencode run`.
- **Limits:** a run can exit 0 without doing the work, so the validation grader checks outputs, never exit codes.

## Perplexity
- **Projects (formerly Spaces):** instructions up to 8,000 characters; up to 10,000 files and 5 GB per project, 100 MB per file; files added from connected sources are one-time copies; Projects are private by default. [What are Projects?](https://www.perplexity.ai/help-center/en/articles/10352961-what-are-projects). Role: Lookup over a snapshot, Capture.
- **Computer:** an autonomous agent with persistent memory, scheduling, a cloud sandbox and app connectors (GitHub included); on paid plans; session sandbox files expire after 30 days of inactivity. Skills can be uploaded as a `SKILL.md` or zip, so prompt `04`'s skills load here. [What is Computer?](https://www.perplexity.ai/help-center/en/articles/13837784-what-is-computer), [Skills](https://www.perplexity.ai/help-center/en/articles/13914413-how-to-use-computer-skills). Role: Scheduler host for read-only digests and Capture; do not make it the only writer.
- **Comet:** a Chromium-based AI browser with an Assistant (reading companion) and an Agent (acts, asks before sensitive actions). [Help](https://www.perplexity.ai/help-center/comet/en). Role: interactive lookup and capture while browsing; scheduling **(unverified)**.
- **Setup:** create a Project, paste the lookup skill as instructions, add the `HANDOFF.md` file set (or connect GitHub so it reads the repo live); in Computer, upload the skills and create one scheduled task for the capture sweep.

## Other agents: a generic recipe

Answer these five questions from the tool's own docs, then pick roles from the table at the top.
1. **Instructions:** which file or setting is loaded every session? (If none, paste the preamble and skill text into its instruction field.)
2. **Repo access:** can it clone and commit (Builder), read a mounted folder, or only see uploads?
3. **Shell:** can it run the generated tests? No shell means **no Builder role**; use a different tool for the build and this one for Lookup and Capture.
4. **Scheduling:** native scheduler, API trigger, or none (use cron or CI to call it headless)?
5. **Limits:** file size caps, instruction length, session lifetime, who sees the data.

Then: add a pointer file, run prompt `08` for this tool (headless runner if possible, manual checklist if not), and register it in the producers list (prompt `02`) so silence is noticed.
