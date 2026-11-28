# 05 Write-back and lookup skills for every agent

## Goal
Every agent you use does two things the same way: **reads** the brain (one domain, graph first, cite pages) and **files** durable knowledge back (one entry per domain, with provenance, nothing sensitive, nothing outside the inbox).

## Ask the adopter
1. Agents and tools that should read and file (assistants, coding agents, chat UIs) and how each takes instructions (skill file, rules file, custom instructions, project instructions). See `docs/tool-bootstrap.md`.
2. The name each uses in `filed_by` (these go in the producers registry, prompt `02`).
3. Where each can write: directly to a repo clone, a shared folder, or "output a block I paste" for chat-only tools (those use prompt `11`).

## Build
For each agent, two instruction units in that agent's native format, with identical content across agents:

**Write-back skill**
- **When to file**: a decision the owner made (what, why, what was traded off); a correction (also append a line to `corrections.md`); an outcome or status change; a research finding with sources; a person, org or preference fact the owner would expect remembered.
- **Do not file**: chat logs, drafts, "nothing changed" runs, fast facts that live in a source app (balances, positions, tracking numbers, inbox counts).
- **Pick exactly one domain** from the domain map; split entries that touch two; never use `shared` to avoid choosing; ask when unsure.
- **Where**: short fact -> append to `raw/inbox/<domain>/agent-memory-staging.md`; longer note (more than about 10 lines) -> new `raw/inbox/<domain>/YYYY-MM-DD-<slug>.md` from `templates/raw/raw-note.md`. Coding agents write on their review branch and repeat the note in the PR body. Never write `raw/<domain>/`, `wiki/` or `core/`; never commit or push for this.
- **Entry format** (`templates/raw/staging-entry.md`): `## [YYYY-MM-DD HH:MM TZ] title`, then `filed_by:`, `source:`, `status: decided | correction | outcome | finding | fact`, 2-6 lines.
- **Never-write list** (`docs/operating-principles.md`) and the isolated-domain rule (published output stays faceless).
- **Before finishing**: re-read the entry; tell the owner in one line what was filed and where; say nothing when nothing was filed.

**Lookup skill (read path)**
- When: any question about the owner's people, projects, decisions, history or preferences. Not for live status (use the source app) and not for secrets.
- Steps: (1) read the front door `sources.md` pointers if present, then `corrections.md` and `decisions.md`; (2) pick **one** domain (walled domains never together; `shared` may accompany any); (3) `ctx-query <domain> query "<question>"` (also `explain`, `path`); if a name is ambiguous the helper exits 3 and prints node ids, so retry with one; (4) open the cited wiki page and confirm the fact there; **cite the wiki page** (and the raw source for a claim), never the graph; (5) if the graph misses a fact the wiki or raw has, log `graph miss: <question>` in that domain's staging file; if the helper is missing, say so and use `wiki/<domain>/INDEX.md`.
- Never output address-like text or secrets even if one slips through.

## Invariants
- Same rules for every agent; only the wrapper format differs.
- Entry fields match what lint checks (prompt `02`); domain list matches the domain map.

## Acceptance tests
- Each generated instruction file contains: the domain list from the map, the never-write list, the staging format, the lookup steps. A test diffs the shared content across all generated files.
- A sample entry made by following the skill passes provenance lint; one mixing two walled domains is rejected.
- A scripted dry run of the lookup steps on a fixture brain returns the expected wiki path and logs a graph miss for an unknown fact.
- The usage validation suite (prompt `09`) passes for each agent you enable, or the agent is marked read-only or capture-only in `docs`.

## Safety
- Give agents write access only to the inbox for this purpose.
