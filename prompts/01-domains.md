# 01 Domains and walls

## Goal
One domain map, in one file the other tools import, that defines every domain, which pairs are walled, which domains are isolation folders of `personal`, the flag terms per domain, allowed neutral lines, a legacy mixed-raw allowlist and the intake routing rules.

## Ask the adopter
1. Your domains. Typical: `personal`; one folder per job or client relationship (for example `work`, `consulting`); an isolated side project (`side-project`); `shared`.
2. Which pairs are **walled** (never link, never copy facts, never in one session). Work domains for different employers or clients are almost always walled.
3. Which domains are **isolation folders** of `personal` (may link to and from personal privately) and whether their **published output must stay faceless**. If so, the terms that must never appear in published output (your name, handles, employer names).
4. For each work domain: flag terms (client, vendor, product, colleague names) that should be flagged if they show up in another domain.
5. Neutral lines other domains may carry (for example "Day job: <role> at <employer>"), exact text.
6. Known routing edge cases for the intake gate (for example "my own devices in the work office are personal unless the entry also names work business content", "items naming project X go to side-project").
7. **Data handling** per domain: which AI providers or tools may see which domains (for example "work domains only on providers with no data retention", "personal anything"). Record it as a table; `docs/tool-bootstrap.md` lists the tools.

## Build
- `scripts/domains.<ext>` (or a data file plus loader) exposing: `DOMAINS` (name -> one-line description), `KINDS` (`people, projects, orgs, topics, sources, decisions, answers`), `WALLED` (set of pairs), `PERSONAL_SIBLINGS`, `FLAG_TERMS` (domain -> regex or none), `PUBLIC_OUTPUT_TERMS` (isolated domain -> regex), `NEUTRAL_LINES`, `MIXED_RAW` (path -> domains allowed to cite + why), `ROUTING_RULES` (ordered list: pattern -> domain or `hold`, plus an override pattern that downgrades to a pointer line).
- `domain_of(path)` and `link_verdict(src, dst)` returning `ok | warn | error`: same domain or into `shared` is ok; personal <-> isolation sibling is ok; walled pair is error; anything else warns.
- `FLAG_ALLOWLIST` (page -> allowed other-domain terms + reason) for deliberate mentions the owner approved.
- Update `core/rules.md` domain table and `AGENTS.md` containment section from the map, including the data-handling table (propose the `core/` diff; apply only on my yes).
- Create `raw/inbox/<domain>/` and `wiki/<domain>/<kind>/` for every domain.

## Invariants
- The domain list exists in exactly one place. Every other script (index builder, lint, promote, staging sync, graph build and query, canonicalize, nightly loop, intake gate) imports it. A script that hardcodes a domain list is a bug: a new domain must join every loop with no other edit.
- Never allowlist a walled pair in `MIXED_RAW`.
- Flag-term regexes are not printed into reports with surrounding private context; reports name the page and term only.

## Acceptance tests
- `link_verdict` table test covering: same, into shared, personal <-> sibling, walled pair (both directions), other pairs.
- Adding a fake domain in a temp copy makes it appear in every consumer (index builder, lint, nightly loop list) with no other edits.
- A unit test that loading the map has no side effects (no file writes, no network).
- A **no-hardcoding test**: scan `scripts/` for any literal domain name outside the map file and its tests; any hit fails (whole-word match, excluding comments that explain the map).

## Safety
- Do not invent flag terms or routing rules; use only what I gave you.
- Flag terms are private configuration: the map lives only in the private repo.
