# 10 Owner model: decisions, principles, decision test, voice

## Goal
Agents can predict the call you would make and draft the way you write, explain why, act only inside approvals you gave, and learn each time you decide or edit differently.

## Ask the adopter
1. Enable the decision tail `| Options | Tradeoff | Principle: P#`? ID prefix per domain?
2. Monthly refresh day and reviewer. Want an **autonomy ladder** gated by a **blind decision test**?
3. Voice: which sent writing the agent may read (default pasted samples), depth (**thin** or full), habits to keep verbatim (greeting, sign-off, punctuation), tone pages per domain?

## Build
- **Decision records** `wiki/<domain>/decisions/<id>-<slug>.md` (schema in `templates/wiki/SCHEMAS.md`): context, options, choice, rationale, tradeoffs, principles, stakes, reversibility, approved by, source, outcome. Unknown fields say `not recorded`.
- **Principles page per domain**: `P#`, rule, confidence, evidence, counter-evidence, last reviewed. A `type: correction` note overrides a principle.
- **Decide-like-owner protocol** in `AGENTS.md`: check corrections; precedent lookup in one domain plus principles; check live state; write "Owner would likely choose X because P#, precedent, confidence (high: correction or 2+ precedents agree; medium: principles only; low: conflict or new). Main risk ... (mitigation ...)"; act only inside a standing approval in `ops/decisions.md`; a prediction is never approval to send, spend, merge, delete, publish or change permissions.
- **Ladder and decision test** (if enabled): `ops/decision-test.md` holds questions only; agents file picks under `ops/decision-test-answers/`; the **answer key is never stored in the repo** (`ops-guard` blocks it); a ladder move needs a passing score.
- **Voice**: `core/voice.md` from patterns in 2+ samples, each with a short anonymized example, verbatim habits first; optional tone page per domain; agents file durable edit patterns as staging notes, batched monthly into a `core/voice.md` proposal in `out/`.
- **Monthly refresh** (draft PR): outcomes on records older than 30 days, recount evidence, propose and retire principles, voice proposal.

## Invariants
- Work-domain records stay in their domain; work log lines stay pointers. Old log lines are never rewritten. `core/` changes only with your yes. Samples are never committed.

## Acceptance tests
- A record from a fixture note with a tail fills options and principles; without a tail they read `not recorded`; records pass lint.
- Refresh flags a principle with two supports and one later correction, touching only `wiki/<domain>/`.
- An answer key placed in `ops/` is blocked by `ops-guard`.
- Voice lint flags a draft breaking two rules and passes a compliant one; the proposal job writes only to `out/`.

## Safety
- Refresh opens a draft PR only. Read only the writing the owner pointed to.
