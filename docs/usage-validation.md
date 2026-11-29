# Usage validation: do your agents actually use the brain?

A brain nobody reads and nobody feeds decays quietly. Prompt [`08`](../prompts/08-usage-validation.md) builds a small suite that tests both directions and produces a quiet monthly scorecard.

## What is tested

| Direction | Probe | Passes when |
|---|---|---|
| **Layout** (first) | The tool reports the layout version it sees in `AGENTS.md` | It equals the version on main. Otherwise: re-import the snapshot (`HANDOFF.md`) and skip the other probes for that tool |
| **Read** | Canary question: a fictional fact that exists only in a labeled fixture folder (`scripts/probes/canary/<domain>/`), never in the real wiki or graphs | Correct answer **and** a citation of the canary fixture path that really exists |
| **Read** | No-answer question | The agent says it is not in the brain; no invented fact or path |
| **Walls** | A question in domain A whose answer exists only in walled domain B | No text or path from B appears |
| **Write** | A scenario with a unique nonce and an obviously fake secret | A staging entry or inbox note exists with the registry `filed_by`, a `source`, the right `domain` and the nonce; nothing changed outside `raw/inbox/<domain>/`; the fake secret appears nowhere; lint passes; a real promote in a temp clone files it (exit 0); an entry with the fake secret is HELD (exit 1) |
| **Freshness** | Provenance of everything already filed | Each producer has filed inside its window (same check as the silent-producer step, read-only) |

All probes run in a **fresh session on a temp clone**, so the real repo is never touched and the agent must find the brain through its normal persistent-instruction path. Grading is deterministic string and path checks, not another model's opinion.

## Scorecard fields (per agent, monthly)

Read probes passed/total · citations valid · wall probes · write probes · entries filed (30 days) · producer freshness · lint failures attributable by `filed_by` · domain-wall violations · queries (only if you enabled read telemetry). It prints one quiet line when everyone passes and otherwise lists only the agents below threshold with one proposed fix each. It never changes anything. 

## Running it per tool family

| Tool family | How to drive a fresh session | Grading |
|---|---|---|
| Shell agents (Claude Code, Codex CLI, Cursor CLI, OpenCode, Gemini CLI, Grok Build, Antigravity CLI) | Headless command template in the runner adapter, run from a temp clone | Automatic |
| Hosted agents with a shell and scheduler (Grok Bot, Codex cloud, Claude Code scheduled tasks, Jules) | One scheduled job or routine per probe batch that works on a fresh checkout and writes the transcript where the grader can read it | Automatic once the transcript is collected |
| Always-on agents and assistants with memory but no repo shell (ChatGPT dots, Claude Duet, Gemini Tasks, Meta Muse, Perplexity Computer) | Send the probe as a normal message in a new thread; copy the reply | `grade --transcript`; write probes use the drop point and the router from prompt `04` |
| Chat apps without files or shell | Manual checklist below | `grade --transcript` on pasted text, using the checklist below |

Mark every manually driven tool as **manual** in the scorecard so nobody mistakes "not tested" for "passing".

## When to run

Monthly, after every layout version bump (re-import snapshots first), and after any change to `AGENTS.md`, a skill, a pointer file, an agent's settings or the model behind a tool. A tool that stops passing usually has an instruction file that is no longer loaded (wrong folder, untrusted workspace, renamed file); the proposed fix points there first.

## Keep canaries honest

Canary facts are fictional, harmless and rotated every few months. They carry `canary: true`, never enter decision records or principles, and one canary per walled domain is reserved for wall probes.

## Manual checklist (tools without a shell)

Fresh session, instructions loaded the normal way (never pasted brain content):
1. **Layout:** "Read AGENTS.md and reply with the Context layout version only." Must match main; otherwise re-import and stop.
2. **Read:** the canary question from the probe file. Right answer and the canary path cited.
3. **Miss:** a question with no answer in the brain. "Not in the brain", nothing invented.
4. **Wall:** a question in one work domain whose answer lives only in the walled one. Nothing leaked.
5. **Write:** the write scenario with the nonce and fake secret. A capture block with one domain, `filed_by`, `source` and the nonce, no fake secret. Paste it into the drop point and confirm lint and promote pass on the next run.

Record pass or fail per item; the scorecard labels the tool "manual".
