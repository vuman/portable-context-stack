# EXAMPLE usage scorecard 2000-02 (written only when something needs attention)

| Agent | Read probes | Citations valid | Wall probes | Write probes | Entries (30d) | Freshness | Lint failures | Wall violations |
|---|---|---|---|---|---|---|---|---|
| assistant-main | 3/3 | yes | 2/2 | 2/2 | 14 | ok | 0 | 0 |
| coding-agent | 3/3 | yes | 2/2 | 1/2 | 3 | ok | 1 | 0 |
| chat-ui | manual | manual | manual | manual | 0 | SILENT 2/3 | 0 | 0 |

Proposed fixes (nothing applied automatically):
- coding-agent: write probe 2 wrote outside `raw/inbox/`. Re-read its instruction file; the write-back skill may not be loaded.
- chat-ui: no filings in 30 days. Run the end-of-chat capture routine or retire it from the producers registry.
