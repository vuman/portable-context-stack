# 01 Domains and walls

## Goal
One domain map, in one file every other tool imports: domains, walled pairs, isolation folders, flag terms, neutral lines, routing rules and data handling.

## Ask the adopter
1. Your domains. Typical: `personal`, one per job or client (`work`, `consulting`), an isolated side project (`side-project`), `shared`.
2. **Walled** pairs (never link, copy facts or share a session). Different employers or clients are almost always walled.
3. **Isolation folders** of `personal` (may link to and from personal) and whether their published output must stay **faceless**; if so, the terms that must never appear in it.
4. Flag terms per work domain (client, vendor, product, colleague names).
5. Neutral lines other domains may carry (for example "Day job: <role> at <employer>"), exact text.
6. Routing edge cases for the intake gate (for example "my own devices at the work office are personal unless the entry names work business").
7. **Data handling**: which AI providers or tools may see which domains.

## Build
- `scripts/domains.<ext>` (or a data file plus loader, see `templates/config/brain.example.yaml`): `DOMAINS`, `KINDS` (`people, projects, orgs, topics, sources, decisions, answers`), `WALLED`, `PERSONAL_SIBLINGS`, `FLAG_TERMS`, `PUBLIC_OUTPUT_TERMS`, `NEUTRAL_LINES`, `MIXED_RAW` (path -> domains allowed to cite + why), `FLAG_ALLOWLIST` (page -> allowed terms + reason), `ROUTING_RULES` (ordered pattern -> domain, `pointer` or `hold`).
- `domain_of(path)` and `link_verdict(src, dst)` -> `ok | warn | error`: same domain or into `shared` ok; personal <-> sibling ok; walled pair error; else warn.
- A shell helper for scripts that are not in the map's language, so shell tools read the same list.
- Propose the `core/rules.md` domain and data-handling tables and the `AGENTS.md` containment section from the map (apply on yes). Create `raw/inbox/<domain>/` and `wiki/<domain>/<kind>/`.

## Invariants
- The domain list exists in exactly one place. A hardcoded list anywhere else is a bug: a new domain joins every loop with no other edit.
- Never allowlist a walled pair. Reports name page and term, never surrounding private text.

## Acceptance tests
- `link_verdict` table test (same, shared, sibling, walled both ways, other).
- A fake domain added in a temp copy appears in every consumer with no other edit.
- Loading the map has no side effects.
- **No-hardcoding test**: any literal domain name in `scripts/` outside the map and its tests fails.

## Safety
- Never invent flag terms or rules. The map lives only in the private repo.
