# 10 Graph build and graph-first query

## Goal
One knowledge graph per domain, built only from that domain's wiki, with duplicate entities merged, and a query helper every agent uses first, which prints the wiki pages to cite.

## Ask the adopter
1. Which graph builder to use (any tool that turns a folder of markdown into nodes and edges JSON), or "build a minimal one" (wikilinks + front matter + headings).
2. Is the builder installed? (The prompt never installs it.)
3. Rebuild cadence (default weekly, plus after a large ingest; if the builder has a token or time budget flag, use a small budget with partial results allowed for the post-ingest rebuild).

## Build
- `graph-build <domain> [builder args]`: copy **only** `wiki/<domain>/` (no `raw/`, `core/`, `private/`, archives or other domains) into a temp dir, run the builder there, move output to `graph-out/<domain>/` (gitignored) with `graph.json`, `manifest.json` and a `DOMAIN` stamp (name, source path, build time). Exit 3 with an install hint if the builder is missing. A `graph-build-all` loops over the domain map, one graph each; graphs are never merged.
- `graph-canonicalize <domain>` (runs after each build): fold a node whose label matches exactly one page's title, filename or `aliases:` into that page's node; fold remaining concept-type nodes with the same normalized label across 2+ pages into the highest-degree one; remap edges, drop self-loops, collapse duplicates keeping best confidence; record `aliases`, `merged_ids`, `mentioned_in`; write an audit file. Idempotent.
- `ctx-query <domain> query "<q>" | explain "<node>" | path "<a>" "<b>"`: exactly one domain per call (exit 2 on none, unknown, repeated-different or walled-pair); `--graph PATH` and a builder-command env override for tests; an ambiguous node name exits 3 and prints node ids to retry with; filters address-like nodes and lines from all output; prints the wiki page paths (and raw sources) to cite; falls back to `wiki/<domain>/INDEX.md` with a clear message if the graph is missing. Optional **usage line** (time, domain, caller, hit or miss, never the question) appended to a state file outside the repo for the scorecard in prompt `09`.
- Add to `AGENTS.md` load order: graph-first lookup, cite the wiki page not the graph, log a miss as `graph miss: <question>` in that domain's staging file.

## Invariants
- A graph never contains another domain's content (the `DOMAIN` stamp is checked before every query).
- Canonicalize never prints node labels unless verbose, and masks address-like labels even then.
- Raw citations are printed as `raw/<domain>/...` paths, not nested under wiki paths.

## Acceptance tests
- Build on a fixture with two domains -> two separate outputs; the snapshot dir of one contains no file from the other.
- Canonicalize merges "Alex Example" and "Alex" when a page declares the alias; second run changes nothing.
- Query output for a fixture lists the right wiki page; an address-like fixture node is not printed.
- Asking for a walled pair in one call -> refused, exit 2.
- Builder missing -> exit 3 with install hint, nothing written. Ambiguous name -> exit 3 and node ids printed.
- Adding a domain to the map makes `graph-build-all` and `ctx-query` accept it with no other edit (no hardcoded domain list).

## Safety
- Never install software automatically. Never commit `graph-out/`.
