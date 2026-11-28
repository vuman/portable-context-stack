# 07 Write-back skill for every agent

## Goal
Every agent and tool you use files durable knowledge into the brain the same way: when something worth keeping happens, one entry per domain, with provenance, nothing sensitive, and no writes outside the inbox.

## Ask the adopter
1. The list of agents and tools that should file (assistants, coding agents, chat UIs) and how each takes instructions (skill file, rules file, custom instructions, system prompt).
2. The name each one should use in `filed_by` (these go in the producers registry, prompt `10`).
3. Where each agent can write: directly to the repo clone, a shared folder, or "paste into a note I file" for chat-only tools.

## Build
For each agent, an instruction file in that agent's native format containing:
- **When to file**: a decision the owner made (what, why, what was traded off); a correction (also append a line to `corrections.md`); an outcome or status change; a research finding with sources; a person, org or preference fact the owner would expect remembered.
- **Do not file**: chat logs, drafts, "nothing changed" runs, fast facts that live in a source app (balances, positions, tracking numbers, inbox counts).
- **Pick exactly one domain** from the domain map; split entries that touch two; never use `shared` to avoid choosing; ask when unsure.
- **Where**: short fact -> append to `raw/inbox/<domain>/agent-memory-staging.md`; longer note -> new `raw/inbox/<domain>/YYYY-MM-DD-<slug>.md` from `templates/raw/raw-note.md`. Coding agents write on their review branch and repeat the note in the PR body. Never write `raw/<domain>/`, `wiki/` or `core/`; never commit or push for this.
- **Entry format** (from `templates/raw/staging-entry.md`): heading `## [YYYY-MM-DD HH:MM TZ] title`, then `filed_by:`, `source:` (message id, PR URL, file path, email subject), `status: decided | correction | outcome | finding | fact`, 2-6 lines.
- **Never write list** (see `docs/operating-principles.md`).
- **Isolated side project rule**: published output stays faceless.
- **Before finishing**: re-read the entry; tell the owner in one line what was filed and where; say nothing when nothing was filed.

## Invariants
- Same content for every agent; only the wrapper format differs.
- Provenance fields match what the lint (prompt `02`) checks.

## Acceptance tests
- For each generated instruction file, a test that it contains the domain list from the domain map (so it stays in sync), the never-write list, and the staging format.
- A sample entry produced by following the instructions passes the provenance lint.
- A sample entry that mixes two walled domains is rejected by lint or by the agent's own check.

## Safety
- Do not give any agent write access beyond the inbox for this purpose.
