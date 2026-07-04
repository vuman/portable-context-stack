# Maintenance Workflows

## Capture Phase

What goes where:
- Session notes → `knowledge-base/raw/notes/`
- URL captures → `knowledge-base/raw/urls/`
- Articles → `knowledge-base/raw/articles/`
- PDF summaries → `knowledge-base/raw/pdfs-summarized/`
- Direct exports from tools → `knowledge-base/wiki/raw/`

## Promotion Phase

Move stable knowledge from `raw/` to `wiki/`:
```bash
bash scripts/promote-raw-notes.sh
```

## Indexing Phase

`_index.md` is auto-regenerated during promotion.
`_log.md` should be appended when new wiki pages are added.

## Git Sync Phase

```bash
git add -A
git commit -m "data: weekly knowledge sync"
git push origin main
```

## Staleness Checks

- `knowledge-base/wiki/_log.md` — last activity date per page
- `knowledge-base/raw/notes/` — if older than 90 days and not promoted, archive or synthesize
- `identity.md` — review quarterly

## Failure Modes

- Script fails mid-run: rerun from scratch; scripts are idempotent
- Git conflicts on push: pull, rerun scripts, push
- Missing note source: raw notes are source of truth; never delete `raw/` without archiving
