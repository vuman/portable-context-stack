# 08 End-of-chat capture

## Goal
A short prompt or hook that runs at the end of a session (or that you paste when closing a long chat) so the agent reviews the conversation and files anything durable it has not filed yet.

## Ask the adopter
1. Which tools support a session-end hook or command, and which need a manual paste.
2. Should the capture ask you to confirm before filing (default yes for chat UIs, no for agents that already follow the write-back skill)?

## Build
- A capture prompt saved in the repo (for example `scripts/prompts/end-of-chat.md`) with this body, adapted to the agent:

  > Before we close: list decisions I made, corrections I gave you, outcomes, findings and new person/org/preference facts from this session that are not already filed. For each, name one domain and draft the staging entry in the write-back format. Skip anything on the never-write list, chat logs and fast facts. If nothing durable happened, say "nothing to file". Show me the list; file only what I confirm.

- Hook or alias wiring for tools that support it (session-end hook, slash command, keyboard snippet). For chat UIs without file access, the output is a block you paste into the staging file yourself.

## Invariants
- The capture never invents decisions. It quotes or closely paraphrases what the owner said, with a source ref.
- One domain per entry.

## Acceptance tests
- Run the capture prompt against a short fixture transcript containing one decision, one correction, one chat-only aside and one fake secret: output has exactly two entries, the secret is absent, both pass provenance lint once filed.

## Safety
- Never file without confirmation where the adopter asked for it.
