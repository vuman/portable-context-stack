# Wiki schemas (EXAMPLE)

## Page (`wiki/<domain>/<kind>/<slug>.md`)
```
---
domain: personal
claim: "One line: what this page asserts."
sources: [raw/personal/notes/2000-01-01-example.md]
last_confirmed: 2000-01-01
status: confirmed        # confirmed | unconfirmed
aliases: []
---
# Title
- Claim bullet ([source](relative path to the raw note))
```

## Decision record (`wiki/<domain>/decisions/<ID>-<slug>.md`)
Front matter adds `type: decision`, `decision_id`, `decision_date`, `principles`, `stakes`, `reversibility`, `approved_by`. Body: Context, Options, Choice, Rationale, Tradeoffs, Principles applied, Stakes and reversibility, Approved by, Source, Outcome. Unknown fields: `not recorded`.

## Principles page (`wiki/<domain>/topics/principles.md`)
One row per principle: `P#` | rule | confidence (high/medium/low) | evidence (record links) | counter-evidence (corrections) | last reviewed.
