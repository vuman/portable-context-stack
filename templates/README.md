# Templates

Skeletons for the files the build prompts expect. **Everything here is EXAMPLE content** for a fictional person, **Alex Example**, with example domains `personal`, `work`, `consulting` (walled from `work`), `side-project` (isolation folder of personal) and `shared`. Replace it with your own; never commit someone else's data.

| Template | Becomes | Used by prompt |
|---|---|---|
| `AGENTS.md` | `AGENTS.md` (+ identical `CLAUDE.md`) | 00 |
| `LOADME.md` | `LOADME.md` | 00 |
| `core/*.md` | `core/*.md` | 00, 12 |
| `logs/decisions.md`, `logs/corrections.md` | your two logs | 04, 11 |
| `raw/README.md`, `raw/raw-note.md`, `raw/staging-entry.md` | `raw/README.md`, note and entry formats | 02, 03, 07 |
| `wiki/page.md`, `wiki/decision-record.md`, `wiki/principles-page.md` | page schemas | 05, 11 |
| `out/intake-unsorted.md` | held intake items | 04 |
| `config/domains.example.yaml` | input to your domain map | 01 |
| `config/producers.example.txt` | `scripts/producers.txt` | 10 |
| `config/routing-rules.example.md` | intake routing rules | 01, 04 |
| `config/gitleaks.example.toml` | secret scanner config | 13 |
