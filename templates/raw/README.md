# raw/ (EXAMPLE)

Sources as received, append-only, one folder per domain: `raw/<domain>/<kind>/`. Only the promote job writes here; hashes in `raw/MANIFEST.sha256` must keep matching. New drops go to `raw/inbox/<domain>/`.

## Staging entry (append to `raw/inbox/<domain>/agent-memory-staging.md`)

```
## [YYYY-MM-DD HH:MM TZ] <short title>
filed_by: <registry name>
source: <session, chat link or log path>
status: decided | correction | outcome | finding | fact
<2 to 6 lines: what is true or decided, why, the tradeoff, what it replaces>
```

## Raw note (`raw/inbox/<domain>/YYYY-MM-DD-<slug>.md`, for anything longer)

```
---
filed_by: <registry name>
source: <where it came from>
date: YYYY-MM-DD
domain: <domain>
---
# <title>
<2 to 10 lines or the source material; never secrets, IDs, addresses or health records>
```
