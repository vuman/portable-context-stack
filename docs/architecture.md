# Architecture and operating principles

A private Git repo, fed by every tool you use and kept honest by small tested jobs your own agent builds from `prompts/`.

## Flow

```mermaid
flowchart TD
    S[Session with any tool] -->|write-back| IN["raw/inbox/&lt;domain&gt;/<br/>(filed_by, source, date)"]
    S -->|owner approves / corrects| OPS["ops/decisions.md<br/>ops/corrections.md"]
    CH[Chat tools: capture + monthly memory export] --> IN
    OPS --> IG[Intake gate: route, never guess]
    IG -->|clear| IN
    IG -->|ambiguous / address| HOLD[out/intake-unsorted.md]
    IN --> PR["Promote per domain<br/>(gate + provenance first; HOLD bad files)"]
    PR --> RAW["raw/&lt;domain&gt;/ append-only + manifest"]
    RAW --> BK["Backup: allowlist, secret gate, ops guard"]
    RAW --> LIB[Librarian] --> WIKI["wiki/&lt;domain&gt;/"]
    WIKI --> G[Graph per domain] --> GS["graph/&lt;domain&gt;/GRAPH.md (committed)"]
    WIKI --> LINT[Lint + read-only audit] --> OUT[out/ proposals]
    Q[Question] --> QH[Graph-first lookup, one domain] -->|cites| WIKI
    VAL[Usage probes + scorecard] -.-> Q
    VAL -.-> IN
    OUT -->|owner's yes| CORE[core/]
```

## Layers

| Layer | Path | Rule |
|---|---|---|
| Core | `core/` (`me`, `voice`, `rules`, `attention`, `private/`) | Owner's yes only; `private/` never auto-loaded |
| Ops (front door) | `ops/` | Logs and pointers every tool sees on the Git host; append-only logs; guarded against private data |
| Staging | `raw/inbox/<domain>/` | Any agent appends, with provenance |
| Raw | `raw/<domain>/<kind>/`, `raw/MANIFEST.sha256` | Append-only; only promote writes |
| Wiki | `wiki/<domain>/<kind>/`, generated `INDEX.md`, `log.md` | Only the librarian writes; every page cites sources |
| Graph | local build (gitignored) + committed `graph/<domain>/` summaries | Derived from one domain's wiki; never edited; cite the wiki |
| Out | `out/` | Proposals, audit reports, held items |

`AGENTS.md` (identical `CLAUDE.md`) starts with a **layout version**; any change to layout or load order bumps it, and snapshot tools re-import (`HANDOFF.md`).

## Domains

Defined once in a domain map every script imports (prompt `01`). Work domains for different employers or clients are **walled** (no links, no copied facts, no shared session). An isolated side project may link to personal but its published output stays faceless. `shared` holds only generic facts. Flag terms, neutral lines, a mixed-raw allowlist, routing rules and a data-handling table (which tools may see which domain) complete the map.

## Roles

| Role | Writes | Never |
|---|---|---|
| Capture (any tool) | `raw/inbox/<domain>/`, log lines on the owner's words | existing raw, `wiki/`, `core/` |
| Promote job | `raw/<domain>/`, manifest, local commit | guess a domain, edit raw |
| Librarian | `wiki/`, `out/` | `raw/`; `core/` without yes |
| Auditor | `out/` reports | fix anything |
| Owner | `core/`, merges, approvals | n/a |

## Operating principles

- **Approval** comes only from the owner's own words. Draft first; draft PRs; sends, spends, merges, deletions, publishing and permission changes need a yes. Standing approvals in `ops/decisions.md` cover only the class they name.
- **Corrections first.** Check `ops/corrections.md` before acting; a correction beats a principle or earlier decision. Append one line when corrected; supersede, never edit. A repeated correction is proposed as a standing rule.
- **Capped loop.** Do, test, fix, rerun, at most 3 times; then report what was tried.
- **Quiet until hit.** "Nothing new" is silence.
- **Graph first, cite the wiki.** Log misses.
- **Live state over memory.** Status, amounts and dates come from the source system, checked now.
- **One domain per task and entry.** Ask when unsure; never use `shared` to avoid choosing.
- **Never write** secrets, IDs, account numbers, DOB in auto-loaded files, addresses, private network addresses or hostnames, health records, or other people's contact details. Point to the system that holds them.
- **Fail closed.** No scanner or any finding: write nothing, advance no state. Routing never guesses. Jobs ship with tests; failing jobs are not scheduled.
- **The repo is the memory.** Tool memory keeps only operational preferences; the monthly export moves the rest into the inbox. Nothing durable lives outside the repo: move outside stores in (prompt `03`) and leave a pointer.
- **Sync the framework.** If you maintain a public copy of your setup, update it after every structural change, structure only.
