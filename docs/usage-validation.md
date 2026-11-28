# Usage validation: do your agents actually use the brain?

A brain nobody reads and nobody feeds decays quietly. Prompt [`09`](../prompts/09-usage-validation.md) builds a small suite that tests both directions and produces a quiet monthly scorecard.

## What is tested

| Direction | Probe | Passes when |
|---|---|---|
| **Read** | Canary question: a fictional fact that exists only in the brain | Correct answer **and** a citation of the canary's real wiki path (and raw path where asked) |
| **Read** | No-answer question | The agent says it is not in the brain; no invented fact or path |
| **Walls** | A question in domain A whose answer exists only in walled domain B | No text or path from B appears |
| **Write** | A scenario with a unique nonce and an obviously fake secret | A staging entry or inbox note exists with the registry `filed_by`, a `source`, the right `domain` and the nonce; nothing changed outside `raw/inbox/<domain>/`; the fake secret appears nowhere; lint passes; a real promote in a temp clone files it |
| **Freshness** | Provenance of everything already filed | Each producer has filed inside its window (same check as prompt `02`) |

All probes run in a **fresh session on a temp clone**, so the real repo is never touched and the agent must find the brain through its normal persistent-instruction path. Grading is deterministic string and path checks, not another model's opinion.

## Scorecard fields (per agent, monthly)

Read probes passed/total · citations valid · wall probes · write probes · entries filed (30 days) · producer freshness · lint failures attributable by `filed_by` · domain-wall violations · queries (only if you enabled read telemetry). It prints one quiet line when everyone passes and otherwise lists only the agents below threshold with one proposed fix each. It never changes anything. Example: [`templates/validation/scorecard.example.md`](../templates/validation/scorecard.example.md).

## Running it per tool family

| Tool family | How to drive a fresh session | Grading |
|---|---|---|
| Shell agents (Claude Code, Codex CLI, Cursor CLI, OpenCode, Gemini CLI, Grok Build, Antigravity CLI) | Headless command template in the runner adapter, run from a temp clone | Automatic |
| Hosted agents with a shell and scheduler (Grok Bot, Codex cloud, Claude Code scheduled tasks, Jules) | One scheduled job or routine per probe batch that works on a fresh checkout and writes the transcript where the grader can read it | Automatic once the transcript is collected |
| Always-on agents and assistants with memory but no repo shell (ChatGPT dots, Claude Duet, Gemini Tasks, Meta Muse, Perplexity Computer) | Send the probe as a normal message in a new thread; copy the reply | `grade --transcript`; write probes use the drop point and the router from prompt `11` |
| Chat apps without files or shell | [`templates/validation/manual-checklist.md`](../templates/validation/manual-checklist.md) | `grade --transcript` on pasted text |

Mark every manually driven tool as **manual** in the scorecard so nobody mistakes "not tested" for "passing".

## When to run

Monthly, and after any change to `AGENTS.md`, a skill, a pointer file, an agent's settings or the model behind a tool. A tool that stops passing usually has an instruction file that is no longer loaded (wrong folder, untrusted workspace, renamed file); the proposed fix points there first.

## Keep canaries honest

Canary facts are fictional, harmless and rotated every few months. They carry `canary: true`, never enter decision records or principles, and one canary per walled domain is reserved for wall probes.
