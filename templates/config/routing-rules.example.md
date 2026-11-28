# EXAMPLE intake routing rules (prompt 01 -> prompt 04)

Ordered. First match wins. Every rule was stated by the owner; the gate never invents one.

| # | If the item... | Route | Why |
|---|---|---|---|
| 1 | looks like it holds a street address | hold | never copy addresses |
| 2 | names both `work` and `consulting` terms | hold | walled pair |
| 3 | names one of the owner's personal devices kept at the work office (for example "desk display", "personal laptop") and no work business content | personal | owner's own devices are personal |
| 4 | same as 3 but also names work business content | work (pointer only) | business content stays in work |
| 5 | names a `work` term | work (pointer only) | work detail stays in the source system |
| 6 | names a `consulting` term | consulting (pointer only) | same |
| 7 | names the side project | side-project | isolation folder |
| 8 | uses office-like wording ("the office", team names) with no domain term | hold | never guess |
| 9 | anything else | personal | default |
