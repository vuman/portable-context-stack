# templates/ (EXAMPLE only)

Skeletons for the files the prompts expect, for a fictional **Alex Example** with domains `personal`, `work`, `consulting` (walled from `work`), `side-project` (isolation folder of personal) and `shared`. Replace everything; never commit someone else's data.

| Template | Becomes | Prompt |
|---|---|---|
| `AGENTS.md` (with layout version), `HANDOFF.md` | repo root; `CLAUDE.md` is a copy of `AGENTS.md` | 00 |
| `core/*.md`, `core/private/README.md` | `core/` | 00, 10 |
| `ops/README.md`, `ops/decisions.md`, `ops/corrections.md` | `ops/` front door and logs | 00, 06 |
| `raw/README.md` | `raw/README.md` with entry and note formats | 02, 04 |
| `wiki/SCHEMAS.md` | page, decision record and principles schemas | 05, 10 |
| `config/brain.example.yaml` | input to the domain map and producers registry | 01, 02 |
| `config/gitleaks.example.toml` | secret scanner config | 03 |
| `validation/probes.example.yaml` | usage probes | 08 |
