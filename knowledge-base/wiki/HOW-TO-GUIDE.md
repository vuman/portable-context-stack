# Full System Manual

## Maintenance Cadence

| Frequency | Time | Action |
|-----------|------|--------|
| Per session | 1 min | Write to `knowledge-base/raw/notes/` or directly to wiki |
| Weekly | 5 min | Run `promote-raw-notes.sh`; commit/push |
| Monthly | 5 min | Review `identity.md` freshness |
| On push/PR (auto) | 0 min | `wiki-lint.yml` validates structure and links |
| Weekly (auto) | 0 min | GitHub Actions rebuilds index + staleness report |
| **Total manual** | **~11 min/month** | |

## Capture Rules

- Use `knowledge-base/raw/notes/` for transient session notes
- Use `knowledge-base/wiki/` for durable, curated knowledge
- Use `knowledge-base/raw/urls/` for URL captures
- Use `knowledge-base/raw/articles/` for downloaded articles
- Use `knowledge-base/raw/pdfs-summarized/` for PDF summaries
- Raw sources live in `knowledge-base/raw/`, refined content lives in `knowledge-base/wiki/`

## Organization Rules

- `wiki/entities/` — people, projects, concepts with stable identity
- `wiki/topics/` — deep dives by subject
- `wiki/references/` — cross-linked source summaries
- `wiki/sources/` — ingested URL source pages
- `wiki/raw/` — direct captures / exports
- `wiki/_index.md` — auto-generated catalog of all wiki pages
- `wiki/_log.md` — append-only changelog of recent additions

## Agent Instructions

1. Agents should read `identity.md` first, then `_voice.md`
2. After reading, agents should save 5 essential facts to their persistent memory
3. Agents should explore `knowledge-base/wiki/` for project context
4. One high-leverage clarification question per turn
5. Git is the only required sync layer; do not depend on external services

## Platform Routing

| Platform | Auto-load? | Notes |
|----------|-----------|-------|
| Claude Code | ✅ | `CLAUDE.md` symlink |
| Cursor / Windsurf / Hermes | ✅ | `AGENTS.md` symlink |
| GitHub Copilot | ✅ | `.github/copilot-instructions.md` symlink |
| Gemini CLI | ✅ | Auto-read project root |
| Claude.ai / ChatGPT | Manual | Upload `LOADME.md` |

## Troubleshooting

| Issue | Fix |
|-------|-----|
| Symlinks broken | Re-run `scripts/setup-symlinks.sh` |
| Wiki index stale | Run `scripts/promote-raw-notes.sh` |
| Health check fails | Read output; fix missing files/symlinks/git state |
| Git dirty | Commit or stash before running promotion scripts |

## Contributing Back

If you improve this template:
1. Test on a fresh clone
2. Commit with clear message
3. Push to your fork or upstream
