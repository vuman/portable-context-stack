# raw/

Sources exactly as received. **Append-only**: never edit, rename or delete a file here. `MANIFEST.sha256` must keep matching.

- `inbox/<domain>/`: new drops and `agent-memory-staging.md`. Any agent may add here.
- `<domain>/<kind>/`: filed by the promote job only (kinds: notes, articles, exports, ...).
- Every new markdown file carries `filed_by`, `source`, `date` (see `raw-note.md`).
