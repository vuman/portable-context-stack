# 11 Decision model

## Goal
Your decisions become structured records with principles distilled from them, so any agent can predict the call you would likely make, explain why, act only inside approvals you already gave, and learn from every time you decide differently.

## Ask the adopter
1. Confirm the log formats (`templates/logs/`) and whether to enable the optional decision tail `| Options: a; b | Tradeoff: ... | Principle: P#`.
2. ID prefixes per domain (for example `PER-` personal, `SH-` shared, one per work domain).
3. Day for the monthly principles refresh and who reviews it.
4. Whether you want a blind calibration test (agents predict past decisions without seeing the answer).

## Build
- **Decision record template** (`templates/wiki/decision-record.md`) under `wiki/<domain>/decisions/<id>-<slug>.md`: front matter (`domain`, `claim`, `sources`, `last_confirmed`, `status`, `type: decision`, `decision_id`, `decision_date`, `principles`, `stakes`, `reversibility`, `approved_by`) and body (context, options considered, choice, rationale, tradeoffs accepted, principles applied, stakes and reversibility, approved by, source, outcome/review). Unknown fields say `not recorded`; never invented.
- **Principles page per domain** (`templates/wiki/principles-page.md`): `P#` name, one-line rule, confidence (high/medium/low), evidence (record links), counter-evidence (corrections), last reviewed.
- **Librarian synthesis rules**: high-signal intake notes become records; low-signal operational lines stay in raw. A `type: correction` note overrides a principle or earlier record and is cited as the source.
- **Decide-like-owner protocol** (add to `AGENTS.md` and `wiki/shared/topics/`): (1) check corrections; (2) graph-first precedent lookup in one domain + read the principles page; (3) check live state; (4) write `Owner would likely choose X because P#, precedent ID, confidence N. Main risk: ...`; (5) act only if a standing approval in `decisions.md` covers this exact class; else present as a recommendation; (6) a prediction is never approval for sends, spends, merges, deletions, publishing or permission changes. When the owner decides differently, append a correction line.
- **Monthly refresh job**: on a branch, fill Outcome on records older than 30 days, recount evidence, adjust confidence, propose new principles where 2+ records agree and retire ones contradicted by corrections, then open a **draft PR**. Wording changes to a principle are a diff for the owner.

## Invariants
- Work-domain records live only in their domain; work-domain log lines remain pointers with no tail.
- Old log lines are never rewritten; supersede with new lines.

## Acceptance tests
- Record template validates against lint (front matter complete).
- From a fixture intake note with a tail, the generated record fills Options/Tradeoff/Principles; without a tail, those fields read `not recorded`.
- Refresh on fixtures: a principle with two supporting records and one later correction is flagged for review in the draft PR body; no files outside `wiki/<domain>/` change.

## Safety
- The refresh opens a draft PR only; never merges.
