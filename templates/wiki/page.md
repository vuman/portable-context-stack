---
domain: personal                 # must equal the folder
claim: "One line: what this page asserts."
sources:                         # raw/ paths or URLs; [] if none
  - raw/personal/notes/2000-01-01-example.md
last_confirmed: 2000-01-01       # newest commit touching the page or a cited source
status: confirmed                # confirmed | unconfirmed (no sources or older than the stale window)
aliases: []                      # other names for this entity (used by graph canonicalize)
---
# EXAMPLE title

- One claim per bullet, linked to its source ([src](../../../raw/personal/notes/2000-01-01-example.md)).
- Related: [[another-page]]
