# Templates

Skeletons for the files the build prompts expect. **Everything here is EXAMPLE content** for a fictional person, **Alex Example**, with example domains `personal`, `work`, `consulting` (walled from `work`), `side-project` (isolation folder of personal) and `shared`. Replace it with your own; never commit someone else's data.

| Template | Becomes | Used by prompt |
|---|---|---|
| `AGENTS.md` | `AGENTS.md` (+ identical `CLAUDE.md`) | 00 |
| `LOADME.md` | `LOADME.md` | 00 |
| `core/*.md` | `core/*.md` | 00, 13 |
| `logs/decisions.md`, `logs/corrections.md` | your two logs | 07, 12 |
| `raw/README.md`, `raw/raw-note.md`, `raw/staging-entry.md` | `raw/README.md`, note and entry formats | 02, 04, 05 |
| `wiki/page.md`, `wiki/decision-record.md`, `wiki/principles-page.md` | page schemas | 06, 12 |
| `out/intake-unsorted.md` | held intake items | 07 |
| `config/domains.example.yaml` | input to your domain map | 01 |
| `config/producers.example.txt` | `scripts/producers.txt` | 02 |
| `config/routing-rules.example.md` | intake routing rules | 01, 07 |
| `config/gitleaks.example.toml` | secret scanner config | 03 |
| `validation/probes.example.yaml`, `validation/manual-checklist.md`, `validation/scorecard.example.md` | usage probes, manual checklist, scorecard | 09 |
