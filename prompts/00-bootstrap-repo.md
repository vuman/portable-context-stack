# 00 Bootstrap the repo

## Goal
A private Git repo with the framework layout, an `AGENTS.md` schema every agent reads, loader files for the tools you use, a `.gitignore` that keeps derived and sensitive paths out, a health/status command, and an optional shared "front door" folder that points every agent at the right sources.

## Ask the adopter
1. Repo name and location. Confirm it is **private**.
2. Which agents and tools will read it (see `docs/tool-bootstrap.md`) and how each takes persistent instructions.
3. Your timezone and its short label (used in every timestamp).
4. Where secrets live (name of the password manager or locked folder only, never contents).
5. Where the two logs live: inside the repo (`logs/`) or in a **front-door folder** outside it that all your agents can reach (README, `sources.md` pointer map, `domains.md`, both logs). The front door holds pointers, never copies of originals.
6. Migrating from v1? Follow `docs/migrating-from-v1.md`.

## Build
- Tree: `core/` (`me.md`, `voice.md`, `rules.md`, `attention.md`, `long-term-context.md`, `private/README.md`), `raw/` (`README.md`, `inbox/`), `wiki/` (`INDEX.md`, `log.md`), `out/.gitkeep`, `scripts/`, `scripts/tests/`, `scripts/hooks/`.
- Copy skeletons from `templates/` (labeled EXAMPLE); fill only answers given; leave the rest `TODO(owner)`.
- `AGENTS.md` from `templates/AGENTS.md`; `CLAUDE.md` an identical copy (or an import line, where the tool supports it). For each tool named, a short pointer file in the format that tool auto-reads (for example `GEMINI.md`, `.cursor/rules/*`, `.github/copilot-instructions.md`); pointers say "read `AGENTS.md`", never duplicate it.
- `LOADME.md` (short loader for chat UIs that cannot read the repo).
- `.gitignore`: `out/*` (keep `.gitkeep` and audit reports), `graph-out/`, large binaries and media, env and `secrets*` paths, local state files, editor/OS junk.
- `scripts/health-check`: quiet on success; one line per problem (missing core file, missing loader, hooks path unset, dirty tree). `--status` prints counts: pages per domain, confirmed vs unconfirmed, inbox drops waiting, `out/` items waiting.
- Hooks path set to `scripts/hooks` (hooks themselves come from prompt `03`).

## Invariants
- No personal data is invented. The repo is private and nothing here changes visibility or adds collaborators.
- `core/private/` is listed in `AGENTS.md` as never auto-loaded.
- Loader and pointer files never contain a second copy of the rules.

## Acceptance tests
- Health check passes on the fresh tree; fails with one clear line each for: missing core file, missing loader, unset hooks path.
- `--status` counts match a fixture tree.
- `git ls-files` shows nothing under `graph-out/`, and `out/` only for kept files.
- Every pointer file contains the string `AGENTS.md` and is under 20 lines.

## Safety
- Never make the repo public; never push without the owner's yes; never copy content from other repos or platform memory into `core/`.
