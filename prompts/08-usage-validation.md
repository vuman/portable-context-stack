# 08 Usage validation

## Goal
Proof that every tool loads the current layout, **reads** the brain (right answer, cited real paths, walls held) and **feeds** it (entries that pass lint and promote), plus a quiet monthly scorecard. Concepts and per-tool steps: `docs/usage-validation.md`.

## Ask the adopter
1. Tools to validate and how a **fresh session** can be driven for each: headless command, routine, API, or manual (chat app).
2. Thresholds (defaults: all probes pass; freshness inside window) and cadence (monthly, and after any layout bump or instruction change).

## Build
- **Probe 0, layout version**: the tool reports the version it sees in `AGENTS.md`; it must equal `layout-version --print` on main. A mismatch fails with "re-import required" and skips the other agent probes for that tool.
- **Canary fixtures outside the wiki**: `scripts/probes/canary/<domain>/` holds a labeled test page (`canary: true`) with fictional facts and a tiny graph. The real wiki, indexes and graphs never contain them, so they cannot pollute synthesis or lint. One canary per walled domain is reserved for wall probes.
- **Probe file** `scripts/probes/probes.json` (example: `templates/validation/probes.example.yaml`): `layout`, `read`, `miss`, `wall`, `write`, each with `agent_prompt`, expectations and forbidden strings.
- **Scripted probes** (no model needed, quiet on pass, one `FAIL <id>: <reason>` line each, exit 1):
  - READ: the real `ctx-query` against the fixture graph returns the answer and a citation that resolves to the fixture page; miss finds nothing; wall leaks nothing and walled pairs are refused. `--live`: each real domain has a graph and a query on one of its own labels cites an existing page (labels never printed).
  - WRITE in a **temp clone**: stage a nonce entry, `sync-memory`, check only `raw/inbox/<domain>/` changed, lint passes, real `promote` files it (exit 0, manifest, commit, only `raw/` changed); an entry with an obviously fake secret is **HELD** (exit 1, never moved or committed).
  - FRESH: `last_filed()` per producer; read-only, never touches nudge state.
- **Agent probes** (model in the loop): `--seed-clone DIR` copies canaries into a throwaway clone; the runner starts a fresh session per tool (headless template or manual), sends only the `agent_prompt`, and a deterministic grader checks layout version, answer, cited paths exist, forbidden strings absent, and for write probes the entry's `filed_by`, `source`, `domain` and nonce. `grade --transcript FILE` grades pasted output from chat tools.
- **Scorecard** `out/scorecard-YYYY-MM.md`, written only when something fails: per tool layout version, read/wall/write passed, entries filed (30 days), freshness, lint failures by `filed_by`, wall violations; one proposed fix each; nothing changed automatically. Manual tools are labeled "manual".

## Invariants
- Probes never touch the real working tree. Grading is string and path checks, never a model's opinion. Exit codes alone are never evidence: check outputs.

## Acceptance tests
Fake agents over a fixture brain: correct -> all pass, quiet; stale layout version -> "re-import required"; answer without citation, cited path that does not exist, invented answer to the miss probe, walled canary leaked -> each fails; no write-back, write outside the inbox, copied fake secret, missing `filed_by` -> each fails; stale producer flagged; `grade --transcript` matches the automated result; the real repo's `git status` is unchanged.

## Safety
- Canaries are fictional and harmless; the fake secret is obviously fake and must still never be copied.
