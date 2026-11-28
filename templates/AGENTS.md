# AGENTS.md: EXAMPLE second brain (Alex Example)

> **Context layout version: 2000-01-02.1**
> What changed (newest first, last 3-5 structural changes; any PR that changes layout or load order bumps this and adds a line; `scripts/layout-version` checks it):
> - 2000-01-02.1: `graph/<domain>/GRAPH.md` committed so tools without a shell can use the graph.
> - 2000-01-02.0: `ops/` holds the shared logs and pointers (front door).
> - 2000-01-01.0: initial layout.

<!-- EXAMPLE. Replace names, domains and paths. CLAUDE.md is an identical copy. Switching tools: HANDOFF.md. -->

Alex Example's private, lifelong knowledge repo, split into contained domains. This repo is the memory; tool memory holds only operational preferences.

## Load order
1. `ops/README.md`, `ops/sources.md`, `ops/corrections.md` (a correction beats everything below).
2. `core/me.md` + `wiki/INDEX.md`.
3. Pick **one** domain and load only `wiki/<domain>/INDEX.md`. Never `work` and `consulting` in one session; `shared` may join any.
4. Graph-first lookup: `scripts/ctx-query <domain> query "<question>"`. **No shell:** read `graph/<domain>/GRAPH.md`. Cite the wiki page, never the graph. Missing fact -> `graph miss: <question>` in that domain's staging file.
5. Before a write: `core/rules.md`. Before a draft: `core/voice.md` (+ that domain's tone page).
6. Pages on demand; `raw/` only to check a source; `unconfirmed` pages may be stale. Never auto-load `core/private/` or bulk `raw/`.

## Folder map
| Path | What | Who writes |
|---|---|---|
| `core/` | Identity, voice, rules, attention; `private/` never auto-loaded | Alex (agents propose diffs) |
| `ops/` | Logs (`decisions.md`, `corrections.md`), pointers, policies, backlog graph, decision test | Agents append to logs; structure on Alex's yes |
| `raw/inbox/<domain>/` | New drops, `agent-memory-staging.md` | Any agent, intake gate |
| `raw/<domain>/<kind>/`, `raw/MANIFEST.sha256` | Sources, append-only | Promote job |
| `wiki/<domain>/<kind>/`, `INDEX.md`, `log.md` | Synthesized pages | Librarian |
| `graph/<domain>/` | Generated graph summaries | Graph export only |
| `out/` | Proposals, audit reports, held intake items | Librarian, auditor, intake gate |

## Rules
- One domain per answer, draft and entry. Never link or copy across `work` and `consulting`. Published `side-project` output never names Alex. Unsure: ask.
- **Write-back** at session end: decisions, corrections, outcomes, findings, facts, one domain per entry, to `raw/inbox/<domain>/agent-memory-staging.md` with `filed_by:` and `source:` (formats: `raw/README.md`). Never secrets, IDs, account numbers, DOB, addresses, private network addresses or health records.
- Only Alex's own words are approval. Draft first; draft PRs; no send, spend, merge, delete, publish or visibility change without Alex's yes. Check corrections before acting; log approvals and corrections in `ops/`.
- Cap retries at 3; quiet until something needs Alex; fail closed on secrets; `raw/` append-only; no force push; each domain only in tools allowed by the data-handling table in `core/rules.md`.
- **Decide like Alex:** corrections -> precedent and principles -> live state -> "Alex would likely choose X because P#, confidence N" -> act only inside a standing approval in `ops/decisions.md`. A prediction is never approval.
