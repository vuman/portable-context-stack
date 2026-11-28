# 04 Agent skills: write-back, lookup, outside capture, memory export

## Goal
Every tool reads the brain the same way (one domain, graph first, cite pages) and feeds it the same way (one entry per domain, with provenance, inbox only). Tools that cannot write to the repo still feed it through capture and a monthly memory export.

## Ask the adopter
1. Tools that read and file, how each takes instructions, and the `filed_by` name each uses (goes to the producers registry, prompt `02`).
2. Which tools cannot write to the repo, and a **drop point** per domain they can reach (note pages, synced folder, email label), titled `Brain Drop - <domain>`.
3. Day for the monthly memory export and where replies go.

## Build
Identical content in each tool's native format (skill, rules file, project instructions):
- **Write-back skill.** File: decisions (what, why, tradeoff), corrections (also a line in `ops/corrections.md`), outcomes, findings with sources, person/org/preference facts. Skip: chat logs, drafts, "nothing changed", live facts that belong to a source app. Exactly one domain per entry; never `shared` to avoid choosing. Short fact -> append to `raw/inbox/<domain>/agent-memory-staging.md`; longer -> new `raw/inbox/<domain>/YYYY-MM-DD-<slug>.md` (formats in `templates/raw/README.md`). Never write `raw/<domain>/`, `wiki/`, `core/`, `graph/`. Tell the owner in one line what was filed; say nothing when nothing was.
- **Lookup skill.** (1) `ops/README.md`, `ops/sources.md`, `ops/corrections.md`; (2) one domain (walled never together, `shared` may join); (3) `ctx-query <domain> query|explain|path` (exit 3 = ambiguous, retry with a printed id). **No shell:** read `graph/<domain>/GRAPH.md` (or `graph.slim.json`). (4) Open the wiki page and **cite it** (raw path for a claim's source), never the graph or the summary. (5) Graph lacks a fact the wiki has -> `graph miss: <question>` in that domain's staging file. Helper or summary missing -> say so, use `wiki/<domain>/INDEX.md`. Never print addresses or secrets.
- **Session start** for snapshot tools: report the layout version seen in `AGENTS.md`; if older than the owner's current one, ask for a re-import (`HANDOFF.md`).
- **End-of-chat capture prompt** for chat tools: one capture per domain, durable items only, no secrets/IDs/addresses/health readings, under 25 lines, format `## [YYYY-MM-DD HH:MM TZ] title` / `filed_by` / `source` / `domain` / `status` / bullets / `Sources`. The owner files it or pastes it into the drop point.
- **Drop router** (optional): routes drop-point exports by title or `domain:` line into `raw/inbox/<domain>/`, never by guess; unclear drops go to `out/intake-unsorted.md` by title only; a secret guard skips the secrets area and credential-like content, logging id and reason only.
- **Monthly memory export request** to each tool with platform memory: check lookup first, file new durable facts with the write-back format (`source: memory export YYYY-MM`), exclude secrets/IDs/addresses/health/live facts, then list what it would remove from its own memory and **wait for OK**; reply in one line. A **roster table** (tool, usual domain) kept in sync with the producers registry.

## Invariants
- Same rules for every tool; only the wrapper differs. Fields match lint (prompt `02`); domains match the map.
- Everything lands in the inbox only and passes promote and the secret gate. Requests never carry brain content; a silent tool is reported once, retried at most 3 times.

## Acceptance tests
- A diff of the shared content across all generated instruction files is empty; each contains the domain list, never-write list, entry format and lookup steps.
- An entry made by following the skill passes provenance lint; one mixing walled domains is rejected.
- Lookup dry run on a fixture returns the right wiki path, uses `GRAPH.md` when the helper is absent, and logs a graph miss.
- Capture prompt on a fixture transcript (one decision, one correction, one aside, one fake secret) -> two entries, no secret. Router: two titled drops land correctly, untitled held, secret rejected.

## Safety
- Write access to the inbox only. Never paste into the secrets area. Prompt `08` must pass for each tool, or the tool is marked capture-only.
