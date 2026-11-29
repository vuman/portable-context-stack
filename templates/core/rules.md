# Rules: page schema, walls, write rules, corrections

<!-- EXAMPLE. Changing this file needs the owner's yes (agents propose a diff in out/). -->

## Wiki page schema
See `templates/wiki/SCHEMAS.md`. Front matter: `domain`, `claim`, `sources`, `last_confirmed`, `status`. One concept per page under `wiki/<domain>/<kind>/`; kinds: people, projects, orgs, topics, sources, decisions, answers. Update before creating. Never hand-edit generated INDEX files.

## Domains (EXAMPLE)
| Domain | What | Walls |
|---|---|---|
| `personal` | Life, side projects, finances, tools, health goals | links to shared, side-project |
| `work` | Day job | walled from consulting |
| `consulting` | Second work relationship | walled from work |
| `side-project` | Isolation folder of personal | links to/from personal; published output faceless |
| `shared` | Generic facts only | any domain may link in |

- Cross-domain mentions that must stay are plain text: `name _(other domain, not linked)_`.
- Outside `work`, the employer appears only as the neutral line in `core/me.md`.
- Legacy raw that mixes domains is listed in the domain map's mixed-raw allowlist, never edited, never for a walled pair.

## Write rules per role
| Role | May write | Never |
|---|---|---|
| Capture agent | `raw/inbox/<domain>/` | existing raw, `wiki/`, `core/` |
| Promote job | `raw/<domain>/`, manifest | guess a domain, edit raw |
| Librarian | `wiki/`, `out/` | `raw/`; `core/` without yes |
| Auditor | `out/` reports | fix anything |

## Data handling (EXAMPLE)
| Domain | May be seen by |
|---|---|
| `personal`, `side-project`, `shared` | any tool the owner uses |
| `work` | only tools approved for work data (no retention, workplace-approved) |
| `consulting` | only tools the client contract allows |

## Hard rules
- `raw/` append-only; manifest must match.
- Secrets live in <secret store>, never here; the secret gate must pass before any commit.
- Repo stays private.

## Corrections
_Standing rules only, after promotion from `ops/corrections.md`: `- YYYY-MM-DD: rule (origin)`. Supersede, never edit._

- YYYY-MM-DD: EXAMPLE: Keep my greeting and sign-off habits in drafts. (origin: owner)
