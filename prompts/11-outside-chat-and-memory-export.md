# 11 Outside-chat capture and monthly memory export

## Goal
Knowledge that lives in tools which cannot write to the repo (chat apps, hosted assistants with their own memory) still reaches the brain: chats are captured at the end, and once a month each tool exports what it remembers. Both land in the inbox through the normal gates.

## Ask the adopter
1. Which tools have no repo access (chat apps) and which keep their own platform memory (assistants, always-on agents).
2. A **drop point** per domain that you can reach from those tools: pages in a note app, files in a synced folder, or an email-to-self label. One per domain, titled exactly `Brain Drop - <domain>`.
3. How drops get from the drop point into `raw/inbox/<domain>/` (an export job, a sync, or by hand) and your secret store's name so the export skips it.
4. Day and time for the monthly export; where its one-line replies go.

## Build
- **End-of-chat capture prompt** saved in the repo (adapt per tool) and pasted at the end of a useful chat:

  > Before we finish, write a capture of this chat for my second brain. Pick exactly one domain from <list>; if the chat covered more than one, write one capture per domain and never mix walled domains. Only durable things: decisions I made (what, why, tradeoff), corrections, findings that would change a future recommendation (with source links), status changes, preferences. Skip small talk, drafts and anything I can look up live. Never include secrets, account or ID numbers, DOB, street addresses or health readings. Plain text, under 25 lines, exactly:
  >
  > `## [YYYY-MM-DD HH:MM TZ] <short title>` / `filed_by: <this tool>` / `source: <chat title or share link>` / `domain: <one domain>` / `status: decided | correction | outcome | finding | fact` / bullet points / `Sources: <links, if any>`
  >
  > Show it to me; I will file it.

- **Drop router** (only if you want automation): reads exports of the drop points, routes each drop by its page **title** or its `domain:` line into `raw/inbox/<domain>/`, **never by guess**; drops with no clear domain go to `out/intake-unsorted.md` by title only. The export step must pass a secret guard that skips the secrets folder/tag/title and any content matching credential patterns, logging skips by id and reason only. Until the router exists, filing by hand at the nightly run is fine.
- **Monthly export request**, sent to each tool with memory (one message per tool, or pasted by you):

  > Monthly memory export. Review what you remember about me and my work. For each durable fact not already in the brain (check with the lookup skill first), file one entry with the write-back skill: your usual domain unless the fact clearly belongs to another, never mixing walled domains; heading `## [YYYY-MM-DD HH:MM TZ] memory export: <short title>`; lines `filed_by: <your name>`, `source: memory export YYYY-MM`, `status: fact`. Include decisions and reasons, corrections, preferences, project status, people and org facts. Exclude secrets, account or ID numbers, DOB, addresses, health readings and fast facts that live in a source app. Afterwards keep only operational preferences in your own memory; do not delete anything yet: list what you would remove and wait for my OK. Reply with one line: entries filed per domain, or "nothing new".

- A **roster table** of tools the request goes to, with each one's usual domain. Re-check it before each run: a tool added or retired changes this table and the producers registry (prompt `02`). Tools that only audit or only report are not sent the request.
- A scheduler entry for the monthly request where the platform can message other agents (prompt `08` adapters); otherwise a reminder to you.

## Invariants
- Everything lands in the inbox only and passes the normal promote, lint and secret gate.
- The request never contains brain content; a tool that does not reply is reported once, not retried more than 3 times.
- One domain per capture; never mix walled domains on one drop point.

## Acceptance tests
- Run the capture prompt against a fixture transcript with one decision, one correction, one chat-only aside and one fake secret: exactly two entries, no secret, both pass provenance lint once filed.
- Router fixture: two drops titled for different domains land in the right inboxes; an untitled drop is held by title only; a drop with a fake secret is rejected.
- Given two fake tool replies (one fact in a walled domain, one with a fake secret), the first is filed correctly and the second is blocked by the gate. Summary is one line per tool.

## Safety
- Never file without confirmation where the adopter asked for it. Never paste anything into the secrets area.
