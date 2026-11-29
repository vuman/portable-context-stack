# 09 Graph: build, query and committed summaries

## Goal
One graph per domain built only from that domain's wiki, duplicates merged, a query helper every shell agent uses first, and small **committed summaries** so tools without a shell can use the graph too.

## Ask the adopter
1. Graph builder (any markdown-to-graph tool) or "build a minimal one" (links, front matter, headings). Installed? (Never installed by the prompt.)
2. Rebuild cadence (default weekly and after large ingests).
3. Size budgets for the summaries (defaults 40 KB markdown, 256 KB JSON per domain).

## Build
- `graph-build <domain>`: snapshot only `wiki/<domain>/` into a temp dir, build, write to a gitignored local folder with a `DOMAIN` stamp. Missing builder -> exit 3 with a hint. `graph-build-all` loops over the map; graphs never merge.
- `graph-canonicalize <domain>`: fold a node matching one page's title, filename or `aliases:` into that page; fold same-label concept nodes across 2+ pages; remap and dedupe edges; idempotent; audit file.
- `ctx-query <domain> query|explain|path`: one domain per call (exit 2 on none, unknown or walled pair); ambiguous name -> exit 3 with node ids; address filter on all output (shared module, prompt `03`); prints wiki paths to cite (raw sources as `raw/<domain>/...`); falls back to the domain INDEX. Optional usage line (time, domain, hit/miss, never the question) to a state file outside the repo.
- `graph-export <domain>|--all [--check]`: writes `graph/<domain>/GRAPH.md` (hubs, groups, communities, relationships, each with a wiki path) and `graph/<domain>/graph.slim.json`. Keep only nodes whose source is a real, non-private wiki page of **this** domain; drop address nodes; **fail closed** (write nothing) if a walled domain's flag terms appear; deterministic (sorted, no timestamps, byte-identical reruns); shrink lists in tiers to meet the size budget, fail if the smallest tier is over. `--check` validates committed files and fails if stale. Exit 0 ok, 1 failed or stale, 2 usage, 3 graph missing. Never hand-edited.
- `AGENTS.md` load order gains: graph-first lookup, `GRAPH.md` for tools without a shell, cite the wiki page, log graph misses. This changes load order, so bump the layout version.

## Invariants
- A graph or summary never contains another domain's content. Labels are not printed unless verbose, and addresses never.

## Acceptance tests
- Two-domain fixture -> two separate graphs; alias fold works and reruns change nothing; query cites the right page and hides an address node; walled pair refused (exit 2); missing builder exit 3; ambiguous name exit 3.
- Export: byte-identical rerun; address node dropped; walled flag term -> nothing written, exit 1; over budget shrinks then fails at the smallest tier; `--check` fails after a wiki change and passes after re-export. A new domain in the map works with no other edit.

## Safety
- Never install software. Never commit the local graph build output.
