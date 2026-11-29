# HANDOFF: switching tools (EXAMPLE)

- **Tool with repo access** (coding agents, hosted agents with a shell): open the repo and read `AGENTS.md`.
- **Chat tool without repo access:** upload `AGENTS.md`, `core/me.md`, `wiki/INDEX.md`, one `wiki/<domain>/INDEX.md` and that domain's `graph/<domain>/GRAPH.md`, then say: "Follow AGENTS.md. Stay in the <domain> domain. Ask me what's current."
- Logs live in `ops/`; never keep a tool-local copy. New facts go to `raw/inbox/<domain>/`, never to tool memory.

## Bootstrap snippet (pointer only; paste this and nothing else)

> Load <git host>/<you>/<context-repo> (branch main). Read AGENTS.md, report the "Context layout version" you see at the top, then follow its load order. If you cannot run scripts, use `graph/<domain>/GRAPH.md` for graph lookups.

## Re-import after a version bump

Snapshot imports (project files, uploads, import codes) do not update themselves. When the first line of `AGENTS.md` changes, re-import or re-sync every snapshot tool, then ask it to report the version again. An older version means a stale copy: refresh before trusting its answers.
