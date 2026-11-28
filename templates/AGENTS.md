# AGENTS.md: EXAMPLE second brain (Alex Example)

<!-- EXAMPLE. Replace names, domains and paths with your own. CLAUDE.md is an identical copy. -->

Alex Example's private, lifelong knowledge repo: who Alex is, how Alex writes, two logs of decisions and corrections, and an agent-maintained wiki built from raw sources, split into contained domains. This repo is the memory; agent platform memory holds only operational preferences.

## Load order
1. `corrections.md` (a correction beats everything below).
2. `core/me.md` + `wiki/INDEX.md`.
3. Pick **one** domain for the task and load only `wiki/<domain>/INDEX.md`. Never load `work` and `consulting` in the same session.
4. Graph-first lookup: `scripts/ctx-query <domain> query "<question>"`. Cite the wiki page it points to, not the graph. If the graph lacks a fact the wiki has, log `graph miss: <question>` in that domain's staging file. If the helper is missing, say so and use the domain INDEX.
5. Before any write: `core/rules.md`. Before memory work: `core/long-term-context.md`. Before any draft: `core/voice.md` (+ that domain's tone page).
6. Pages on demand. `raw/` only to check a claim's source. `unconfirmed` pages may be stale: confirm at the source.
7. Never auto-load `core/private/` or bulk `raw/`.

## Folder map
| Path | What | Who writes |
|---|---|---|
| `core/` | Identity, voice, rules, attention, long-term-context; `private/` never auto-loaded | Alex (agents propose diffs) |
| `raw/inbox/<domain>/` | New drops, `agent-memory-staging.md` | Any agent (write-back), intake gate |
| `raw/<domain>/<kind>/` + `raw/MANIFEST.sha256` | Sources as received, append-only | Promote job |
| `wiki/<domain>/<kind>/`, `INDEX.md`, `wiki/log.md` | Synthesized pages, generated indexes, append-only log | Librarian agent |
| `out/` | Proposals, audit reports, `intake-unsorted.md` | Librarian, auditor, intake gate |
| `scripts/` | Generated tools and tests (see prompts) | Owner-approved PRs |

Domains (EXAMPLE): `personal`; `work` (day job); `consulting` (walled from `work`); `side-project` (isolation folder of personal, faceless published output); `shared` (generic only).

## Roles and write rules
- **Capture agent (any agent):** writes only `raw/inbox/<domain>/`. Never edits existing raw, never writes `wiki/` or `core/`.
- **Librarian agent:** writes only `wiki/` and drafts in `out/`, in the source's domain. Never `raw/`. `core/` only with Alex's yes.
- **Auditor (read-only):** runs lint, writes reports in `out/`. Never fixes.

## Domain containment
- Never link, copy facts or load sessions across `work` and `consulting`. CI fails on such a link.
- `personal` links to `shared` and `side-project` only. `side-project` may link to and from `personal`.
- Published `side-project` output never names Alex, Alex's handles or employers.
- One domain per answer, draft and entry (plus `shared`). Unsure: ask Alex. Never guess; never use `shared` to avoid choosing.

## End-of-session write-back
File decisions, corrections, outcomes, findings and person/org/preference facts, one domain per entry, to `raw/inbox/<domain>/agent-memory-staging.md` with `filed_by:` and `source:` under a `## [YYYY-MM-DD HH:MM TZ] title` heading. Longer notes: a new file from the raw-note template. Never: secrets, account or ID numbers, DOB, street addresses, health records.

## Operating principles
- Only Alex's own words count as approval. Draft first; draft PRs; no send, spend, merge, delete, publish or visibility change without Alex's yes.
- Check `corrections.md` before acting; append a line when corrected.
- Capped retry loop (cap 3), quiet until hit, dependency graph from live evidence, graph-first lookup with cited wiki pages.
- Live state over memory: check the source before calling anything open, due or lapsed.
- Fail closed on secrets. `raw/` is append-only. No force push.

## Decide like Alex
Check corrections -> find precedent (graph + principles page) -> check live state -> write "Alex would likely choose X because P#, precedent ID, confidence N" -> act only inside a standing approval in `decisions.md`; otherwise recommend. A prediction is never approval.
