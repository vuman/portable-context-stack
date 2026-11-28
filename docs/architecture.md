# Architecture

The stack is a private Git repo plus two append-only logs, fed by every agent you use and maintained by a few small, tested jobs that your own agent builds from the prompts in `prompts/`.

## Diagram

```mermaid
flowchart TD
    subgraph Capture["Capture (any agent, any tool)"]
        S[Session with an agent] -->|write-back skill| SI["raw/inbox/&lt;domain&gt;/<br/>staging + notes<br/>(filed_by, source, date)"]
        S -->|owner approves| DL[decisions.md]
        S -->|owner corrects| CL[corrections.md]
        BL[Backlog: Done items] --> IG
        DL --> IG
        CL --> IG
        ME[Monthly memory export<br/>from each agent] --> SI
    end

    subgraph Nightly["Nightly routine (quiet until hit)"]
        IG[Intake gate<br/>route by domain, never guess] -->|clear| SI
        IG -->|ambiguous / address-like| UNS[out/intake-unsorted.md]
        SI --> PR[Promote per domain<br/>append-only + manifest]
        PR --> RAW["raw/&lt;domain&gt;/&lt;kind&gt;/"]
        RAW --> BK[Backup push<br/>allowlist + secret gate]
        SP[Silent-producer check] -.nudge, cap 3.-> S
    end

    subgraph Synthesis["Synthesis"]
        RAW --> LIB[Librarian agent]
        LIB --> WIKI["wiki/&lt;domain&gt;/<br/>pages, decisions, principles"]
        WIKI --> LINT[Lint + read-only audit]
        LINT --> OUT[out/ reports and proposals]
        WIKI --> GB[Graph build per domain<br/>+ canonicalize]
        GB --> G["graph-out/&lt;domain&gt;/graph.json"]
    end

    subgraph Use["Use"]
        Q[Agent question] --> CQ[Graph-first lookup<br/>one domain]
        CQ --> G
        CQ -->|cites| WIKI
        CQ -->|miss logged| SI
        CORE["core/<br/>identity, voice, rules"] --> Q
        DEC[Decide-like-owner protocol] --> Q
    end

    VAL[Usage validation<br/>probes + scorecard] -.fresh-session probes.-> Q
    VAL -.write-back probe.-> SI
    VAL --> OUT
    OUT -->|owner's yes| CORE
    OUT -->|owner's yes| WIKI
```

## Layers

| Layer | Path | Rule |
|---|---|---|
| **Core** | `core/me.md`, `core/voice.md`, `core/rules.md`, `core/attention.md`, `core/long-term-context.md`, `core/private/` | Changes only with the owner's explicit yes. Agents propose diffs in `out/`. `core/private/` is never auto-loaded. |
| **Staging** | `raw/inbox/<domain>/agent-memory-staging.md`, `raw/inbox/<domain>/YYYY-MM-DD-<slug>.md` | Any agent may append or add files. Every entry carries provenance. |
| **Raw** | `raw/<domain>/<kind>/`, `raw/MANIFEST.sha256` | Append-only. Only the promote step writes here. Hashes must keep matching. |
| **Wiki** | `wiki/<domain>/{people,projects,orgs,topics,sources,decisions,answers}/`, generated `INDEX.md` files, `wiki/log.md` | Only the librarian agent writes. Every page has front matter (`domain`, `claim`, `sources`, `last_confirmed`, `status`). |
| **Graph** | `graph-out/<domain>/` (gitignored) | Derived from one domain's wiki only. Never merged across domains. Cite the wiki page, never the graph. |
| **Out** | `out/` | Proposals, audit reports, held intake items. Waits for the owner. |
| **Logs** | `decisions.md`, `corrections.md` (inside the repo or in a shared folder all agents can reach) | Append-only, newest first, one line each. Only the owner's own words create an entry. |

## Domains and walls

Domains are defined **once**, in a domain map the other tools import (prompt `01`). Each entry, page and note belongs to exactly one domain.

| Kind of domain | Example | Rule |
|---|---|---|
| Life | `personal` | Default home for side projects, family, finances, tools, health goals. |
| Work domains | `work`, `consulting` | **Walled from each other**: never link, never copy facts, never load both in one session. Lint fails the build on a cross-link. |
| Isolated side project | `side-project` | Split out of `personal` for isolation, not as a wall: it may link to and from `personal` privately. Anything **published** for it stays faceless (a public-output term list warns before export). |
| Shared | `shared` | Only generic facts with no domain detail (an open-source tool, a public article). Never a dumping ground for "unsure". |

Other rules the domain map encodes:

- **Flag terms** per work domain (clients, vendors, contacts). A page in another domain that mentions one is flagged for review.
- **Neutral lines**: one fixed sentence (for example "Day job: role at employer") that other domains may carry without a flag, with no link and no detail.
- **Mixed raw** allowlist for legacy raw files that predate a domain split; never for a walled pair.
- **Routing rules** for the intake gate's edge cases (see below).

## Flows

### 1. Capture
- **Write-back** (prompt `05`): at the end of a session that produced something durable, the agent files one entry per domain into `raw/inbox/<domain>/` with `filed_by`, `source`, `date`.
- **Logs**: when the owner approves something, an agent appends a line to `decisions.md`; when the owner corrects an agent, a line to `corrections.md`. Only the owner's own words count.
- **Outside-chat capture** and **monthly memory export** (prompt `11`) sweep what chat-only tools and platform memories learned but did not file, through per-domain drop points.
- **Front door** (optional, prompt `00`): a small shared folder outside the repo with the two logs, a domain list and a `sources.md` pointer map to where each domain's live data lives. Agents follow pointers; nothing is copied into it.

### 2. Intake gate (nightly, prompt `07`)
Reads new log lines and backlog Done items since the last run and files them as raw inbox notes tagged `type: decision | correction | backlog-done`.

- Routes by explicit domain terms only. **Never guesses.**
- Work-domain items become a **pointer line only** (date, line number, type), never content, so work detail stays in the source system.
- Ambiguous items (both work domains, office-like wording with no domain term, address-like text) are **held** in `out/intake-unsorted.md` by date and line number for the owner.
- Owner-defined **routing rules** settle known edge cases, for example "personal devices that sit in the work office are personal unless the entry names work business content".
- **Fails closed**: if the secret scanner is missing or finds anything, nothing is written and state does not advance.
- First run marks existing lines as seen; backfill is explicit (`--since`).

### 3. Promote (nightly, per domain, prompt `04`)
Moves inbox drops into `raw/<domain>/<kind>/`, appends hashes to the manifest, runs the secret gate, commits locally. One domain per run. Never edits an existing raw file. Undomained drops are listed, never guessed.

### 4. Synthesis (prompt `06`)
The librarian agent turns new raw into wiki pages in the same domain, refreshes front matter and indexes, appends to `wiki/log.md`, and works on a review branch. A read-only auditor runs lint and writes a report to `out/`; it never fixes anything.

### 5. Graph (weekly, prompt `10`)
Builds one knowledge graph per domain from a snapshot of `wiki/<domain>/` only, then canonicalizes (merges same-entity nodes by page title and `aliases:`, dedupes edges, idempotent). A query helper answers `query | explain | path` against one domain, prints wiki pages to cite, filters address-like nodes, and refuses to mix walled domains. A miss is logged to staging as a `graph miss`.

### 6. Decision model (prompt `12`)
High-signal decision and correction notes become **decision records** (`wiki/<domain>/decisions/`). Principles with confidence and evidence are distilled per domain. A monthly refresh (draft PR) fills outcomes, recounts evidence and proposes principle changes. Agents use the decide-like-owner protocol to **predict and recommend**; a prediction is never an approval.

### 7. Operations and validation (prompts `02`, `03`, `08`, `09`, `14`)
A nightly chain runs intake gate -> per-domain sync and promote -> allowlisted, secret-gated backup push -> librarian ping -> producer freshness check. Each step uses capped retries (cap 3) and is quiet until something needs the owner. Weekly and monthly jobs (graph rebuild, scorecard, decision refresh, memory export) run on one scheduler of your choice. A local CI fallback runs the same checks when hosted CI is unavailable.

### 8. Usage validation (prompt `09`, [`usage-validation.md`](usage-validation.md))
Fresh-session probes prove each agent **reads** (canary facts, citations of real wiki and raw paths, no-answer and wall probes) and **feeds** the brain (a write-back probe whose entry must pass lint and promote in a temp clone). Freshness per producer comes from provenance. A monthly scorecard speaks only when an agent is below threshold.

## Roles

| Role | Writes | Never |
|---|---|---|
| **Capture agent** (any assistant or tool) | `raw/inbox/<domain>/` (staging, notes); log lines on the owner's words | Edits existing raw, writes `wiki/` or `core/` |
| **Promote job** | `raw/<domain>/`, manifest, local commit | Guesses a domain, edits existing raw |
| **Librarian agent** | `wiki/`, drafts in `out/` | Writes `raw/`; writes `core/` without the owner's yes |
| **Auditor** (read-only) | Reports in `out/` | Fixes, moves or deletes anything |
| **Owner** | `core/`, merges, approvals | n/a |

One agent can hold several roles if your setup is small. Keep the write rules per role anyway.

## Load order for any agent

1. `AGENTS.md` (schema), then `corrections.md`.
2. `core/me.md` + `wiki/INDEX.md` (small, always).
3. Pick **one** domain; load only `wiki/<domain>/INDEX.md`.
4. Graph-first lookup in that domain; cite wiki pages.
5. `core/rules.md` before writes, `core/voice.md` before drafts.
6. Pages on demand. `raw/` only to check a source. Never bulk-load `raw/` or `core/private/`.

## Data handling

Each domain declares which AI providers or tools may see it (for example "work domains only on providers with no data retention"). The table lives in `core/rules.md` and in `AGENTS.md`; the tool matrix in [`tool-bootstrap.md`](tool-bootstrap.md) tells you which tools can reach which paths. A viewer such as a markdown note app should open `wiki/` (or one domain) only, never the whole repo, so `raw/` and `core/` are not casually edited.

## Platform memory vs repo

The repo is the memory. Agent platform memory holds only operational preferences (paths, branch rules, report style). Personal facts are never copied into platform memory; the monthly export (prompt `11`) pulls anything durable out of it and into `raw/inbox/`.
