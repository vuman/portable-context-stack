# 12 Voice guide

## Goal
`core/voice.md` describes how you actually write, built from real messages you sent, with optional tone pages per domain, and a small loop that keeps it accurate as you edit drafts.

## Ask the adopter
1. Which sent writing the agent may read (an export folder, pasted samples, a mail search you run yourself). Default: samples you paste.
2. Depth: **thin** (a few rules and examples) or **full** (sentence defaults, structure, vocabulary, tone by context, anti-patterns, lint check). Thin is a valid choice.
3. Your habits to keep verbatim (greeting, sign-off, punctuation such as hyphens or dashes, emoji or none).
4. Whether you want a tone page per domain (who you write to there).

## Build
- Draft `core/voice.md` from `templates/core/voice.md` using only patterns that appear in 2+ samples; each rule cites a short, anonymized example. Habits from question 3 go in first and are never "corrected" by style preferences.
- Optional `wiki/<domain>/topics/voice-and-tone-<domain>.md` per domain, loaded one domain at a time.
- **Learning loop**: when an agent notices a durable pattern (an edit you keep making, a phrase you reject), it files a staging note in `personal` with the example; the librarian batches these monthly into a `core/voice.md` proposal in `out/`; applied only on your yes.
- A voice lint (optional) that checks a draft against the rules and prints violations, quiet when clean.

## Invariants
- `core/voice.md` changes only with your yes. The agent proposes diffs.
- Samples are never committed; only short, anonymized examples.

## Acceptance tests
- The voice lint flags a fixture draft that breaks two rules and passes one that follows them.
- The proposal job produces a diff file in `out/` from two fixture notes and does not touch `core/`.

## Safety
- Do not read mail or messages the adopter did not point to.
