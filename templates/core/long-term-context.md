# Long-term context: how this memory works

<!-- EXAMPLE. Copy the layer table, lifecycle and platform-memory rule from docs/architecture.md and adapt paths and schedule. -->

## Lifecycle
```
session fact / approval / correction
  -> raw/inbox/<domain>/ (write-back, intake gate)
  -> nightly: sync staging -> promote (append-only, manifest, secret gate) -> backup
  -> librarian: wiki/<domain>/ on a review branch -> refresh indexes -> lint
  -> auditor report in out/ -> owner reviews and merges
```

## Platform memory vs repo
Platform memory: operational preferences only. Everything about the owner lives here.

## Schedule (local time)
| When | Job |
|---|---|
| daily ~21:00 | nightly chain |
| weekly | graph rebuild |
| monthly | decision refresh, memory export, voice proposal |
