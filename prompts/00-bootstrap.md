# 00 Bootstrap the repo

## Goal
A private repo every agent loads the same way: the framework tree, an in-repo `ops/` folder for the shared logs, an `AGENTS.md` that starts with a **layout version**, a pointer-only `HANDOFF.md` for other tools, a health check and one local CI entry point.

## Ask the adopter
1. Repo name. Confirm it is **private**.
2. Which tools will read it (see `docs/tool-bootstrap.md`) and how each takes persistent instructions.
3. Timezone and short label (used in every timestamp).
4. Where secrets live (name of the store only, never contents).
5. Hosted CI available for private repos on your plan? How should local CI results be recorded (PR comment, file in `out/`, commit status)?
6. Any box-local or outside stores (notes folders, trackers) that should move in (see prompt `03`, importing a store).

## Build
- Tree: `core/` (`me.md`, `voice.md`, `rules.md`, `attention.md`, `private/`), `ops/` (`README.md`, `sources.md`, `domains.md`, `decisions.md`, `corrections.md`, `policies/`, optional `backlog/graph.json`, `decision-test.md`, `decision-test-answers/`), `raw/` (`README.md`, `inbox/`), `wiki/` (`INDEX.md`, `log.md`), `graph/` (committed summaries, prompt `09`), `out/`, `scripts/`, `scripts/tests/`, `scripts/hooks/`. Copy skeletons from `templates/`; fill only given answers; leave `TODO(owner)`.
- `ops/` is the **front door**: logs and pointers every tool can see on the Git host. Pointers, never copies of originals. If an older outside folder exists, move it in and leave a symlink or a one-line README at the old path.
- `AGENTS.md` from the template, starting with the **layout version block**: `> **Context layout version: YYYY-MM-DD.N**` and 3-5 "what changed" lines, newest first. `CLAUDE.md` is an identical copy (or symlink). Other tools get pointer files in their native format (`GEMINI.md`, `.cursor/rules/*`, ...) that only say "read `AGENTS.md`".
- `HANDOFF.md`: how to switch tools. Repo-capable tools read `AGENTS.md`. Snapshot tools get a **pointer-only bootstrap snippet** ("Load <repo>, branch main. Read AGENTS.md, report the layout version you see, then follow its load order. Without a shell, use `graph/<domain>/GRAPH.md`.") plus the **re-import rule**: after a version bump, re-import or re-sync every snapshot and ask the tool to report the version again; an older version means a stale copy.
- `scripts/layout-version`: checks the block exists, `CLAUDE.md` matches, version format `YYYY-MM-DD.N`, 3-5 entries strictly descending with the first equal to the header. `--base <ref>`: if the diff touches layout (load order, top-level paths, listed layout files), the version must be greater than on `<ref>`. `--print` prints the version.
- `.gitignore`: `out/*` (keep `.gitkeep` and audit reports), local graph build output, env and `secrets*` paths, state files, large binaries, OS junk.
- `scripts/health-check`: quiet on success, one line per problem (missing core file, missing pointer, hooks path unset, dirty tree); `--status` prints counts (pages per domain, confirmed vs unconfirmed, inbox drops, `out/` items).
- `scripts/ci-local`: one entry point, in a clean temp worktree of the PR head: secret gate (history), layout version (`--base` main), raw manifest, lint, provenance, ops guard, every test in `scripts/tests/` (each prompt's acceptance tests live there), the no-hardcoded-domains test. One line per check plus PASS/FAIL. Hosted CI (if any) only calls `ci-local`, read-only, pinned scanner, full-history checkout.
- Hooks path `scripts/hooks` (hooks come from prompt `03`).

## Invariants
- Nothing personal is invented. Visibility and collaborators never change.
- `core/private/` is never auto-loaded. Pointer files never carry a second copy of the rules.
- Any PR that changes layout or load order bumps the version and adds a line; `ci-local` enforces it.
- Hosted and local CI run the same checks and never write to the repo.

## Acceptance tests
- Health check passes on the fresh tree and prints one clear line each for a missing core file, missing pointer and unset hooks path; `--status` matches a fixture.
- `layout-version`: passes on the template; fails on a missing block, `CLAUDE.md` drift, bad format, unsorted entries; with `--base`, a load-order change without a bump fails and with a bump passes.
- Every pointer file contains `AGENTS.md` and is under 20 lines. `HANDOFF.md` contains the snippet and the re-import rule.
- `ci-local` on a clean fixture -> PASS; with a fake secret -> FAIL naming the gate.

## Safety
- Never make the repo public or push without the owner's yes. Never copy platform memory into `core/`.
