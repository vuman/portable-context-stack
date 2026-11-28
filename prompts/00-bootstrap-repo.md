# 00 Bootstrap the repo

## Goal
A private Git repo with the Portable Context Stack layout, an `AGENTS.md` schema every agent reads, loader files for the tools I use, a `.gitignore` that keeps derived and sensitive paths out, and a pre-commit hook that refuses commits without a clean secret scan.

## Ask the adopter
1. Repo name and where it lives (local path, remote host). Confirm it is **private**.
2. Which agents and tools will read it (for example Claude Code, Cursor, Codex, Copilot, Gemini CLI, a hosted assistant, chat UIs).
3. Your timezone and its short label (used in every timestamp).
4. Where secrets live (password manager, OS keychain, a note app's locked folder). Only the *name* of the place, never contents.
5. Where the two logs live: inside the repo (`logs/`) or in a folder all your agents share outside it.
6. Are you migrating from v1 of this framework? If yes, follow `docs/migrating-from-v1.md`.

## Build
- Tree: `core/` (`me.md`, `voice.md`, `rules.md`, `attention.md`, `long-term-context.md`, `private/README.md`), `raw/` (`README.md`, `inbox/`), `wiki/` (`INDEX.md`, `log.md`), `out/.gitkeep`, `scripts/`, `scripts/tests/`, `scripts/hooks/`.
- Copy the skeletons from the framework's `templates/` (they are labeled EXAMPLE); replace placeholders only with answers I gave you. Leave unknown fields as `TODO(owner)`.
- `AGENTS.md` from `templates/AGENTS.md`: load order, folder map, roles and write rules, domain containment, write-back summary, hard rules, operating principles. `CLAUDE.md` identical (copy or symlink). For each tool I named, the file it auto-reads (for example `.github/copilot-instructions.md`, `.cursor/rules/*`, `GEMINI.md`) as a short pointer to `AGENTS.md`, not a copy.
- `LOADME.md` (from template): a short loader for chat UIs that cannot read the repo.
- `.gitignore`: `out/*` except `.gitkeep` and audit reports you choose to keep, `graph-out/`, `raw/inbox/**/unsorted/`, env files, editor/OS junk, local state files.
- `scripts/hooks/pre-commit`: calls the secret gate in staged mode (prompt `13`); if the gate script does not exist yet, call the scanner directly. Fail closed if the scanner is missing. Install it (`git config core.hooksPath scripts/hooks`).
- A `scripts/health-check` that verifies the tree, the loader files, the hook path and a clean working tree, quiet on success.

## Invariants
- No personal data is invented. Placeholders stay placeholders.
- `core/private/` is listed in `AGENTS.md` as never auto-loaded.
- The repo is private; nothing in the build changes visibility or adds collaborators.

## Acceptance tests
- Health check passes on the fresh tree and fails with one clear line each when: a core file is missing, a loader file is missing, the hook path is unset.
- The pre-commit hook blocks a commit that stages an obviously fake test secret (for example a string matching a generic API-key rule), and blocks when the scanner binary is hidden from PATH.
- `git ls-files` shows no file under `graph-out/` or `out/` (except kept ones).

## Safety
- Never make the repo public. Never push without my yes.
- Do not copy anything from my other repos or platform memory into `core/`; ask me.
