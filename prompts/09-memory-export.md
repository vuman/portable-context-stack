# 09 Monthly memory export

## Goal
Once a month, each agent that keeps its own platform memory exports what it remembers about you into the brain, so the repo stays the source of truth and platform memory shrinks back to operational preferences.

## Ask the adopter
1. Which agents have platform memory and how you can message them (chat, API, scheduled routine, manual).
2. Day and time for the monthly run, and where the summary goes.

## Build
- A request message, sent to each agent (or pasted by you):

  > Export what you remember about me that is durable and not already in the brain: decisions, corrections, preferences, people and org facts, project status. One entry per domain in the write-back staging format, `filed_by: <your name>`, `source: memory export YYYY-MM`. Skip secrets, ID and account numbers, addresses and health records. Skip operational preferences (paths, report style); those stay in your memory. If you are unsure of a domain, list it under "needs owner" instead of filing.

- A routine (prompt `16`) that sends the request on schedule where the platform allows it, collects replies into `raw/inbox/<domain>/YYYY-MM-DD-memory-export-<agent>.md`, and posts one summary line per agent: filed N, held N, no reply.
- A dedupe pass for the librarian: entries already present in the wiki are marked duplicate, not re-synthesized.

## Invariants
- Exports land in the inbox only and go through the normal promote and lint.
- An agent that does not reply is reported once, not retried more than 3 times.

## Acceptance tests
- Given two fake agent replies (one with a fact in a walled domain, one with a fake secret), the collector files the first to the right inbox and rejects the second via the secret gate.
- Summary output is one line per agent.

## Safety
- The request never includes existing brain content; it only asks agents to export.
