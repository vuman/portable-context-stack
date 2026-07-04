# [Your Name] — Portable Context Load File

> **Drag-and-drop this file into any chat AI (Claude.ai, ChatGPT, etc.) for full context.**
> ~500 words — 10 seconds to load. Zero setup.

---

## Who I Am

| Attribute | Value |
|-----------|-------|
| **Name** | [Your Full Name] |
| **Role** | [Your role @ company] |
| **Bases** | [Primary city] (+ [Secondary city] if applicable) |
| **Family** | [Married/partnered, children ages if you want] |
| **Vehicle** | [Company / LLC if applicable] |
| **Deep focus** | [1 sentence: TOC, AI ops, etc.] |

### [Domain] Profile

| Rule | Detail |
|------|--------|
| **Metric baseline** | [e.g. ≥ 2:1] |
| **Preferred structures** | [e.g. Defined-risk spreads] |
| **Thesis** | [e.g. AI/semiconductor long: tickers here] |

---

## How I Write (Voice Rules)

> Full style guide at `~/<your-directory>/_voice.md`.

### The Signal-First Rule

**Every response opens with 1–3 sentences of the conclusion.** No warmup. No "let me walk through..."

| ✅ Good | ❌ Bad |
|---------|--------|
| "Yes — connect this with one command." | "Let me walk through some options..." |
| "Three approaches, ranked by ROI: 1) X → [result]." | "I think there are a few ways to look at this..." |

### Structure Rules

| Content Type | Format |
|-------------|--------|
| **Comparisons** | Table with Option, Pros, Cons, Use If |
| **Lists** | Bullets with **bold lead** |
| **Procedures** | Numbered steps or code block |
| **Architecture** | Diagram |
| **Trade-offs** | Decision table with criteria |

### Vocabulary

- **Use:** Concrete, quantified ("[X%] faster"), domain language, code blocks
- **Never:** Vague qualifiers ("significant"), fluff ("delve into", "journey"), AI-vibes ("Great question!"), hedging ("maybe", "perhaps")

### One-Question Rule

When you need clarification, ask **exactly one high-leverage question.** The one that makes all others unnecessary.

---

## My Knowledge Base

```
~/<your-directory>/
├── identity.md              ← Full identity (single source of truth)
├── _voice.md                 ← Full writing style guide
├── CLAUDE.md → identity.md   ← Auto-read by Claude Code
├── AGENTS.md → identity.md   ← Auto-read by Cursor/Windsurf/Hermes
└── knowledge-base/
    ├── wiki/                 ← AI-maintained pages
    │   └── HOW-TO-GUIDE.md  ← Full system manual
    └── raw/                  ← Source drops for AI ingestion
```

### Handoff Protocol

For any new AI tool, give this one-liner:

> _"I'm [Name]. Read identity.md for my identity and _voice.md for my writing style. Then explore knowledge-base/wiki/ — that's my synthesized knowledge. Read HOW-TO-GUIDE.md for the full manual. Ask me 1 high-leverage question about what's current."_

### Supported Platforms

| Tool | Auto-Loads? | How to Start |
|------|:-----------:|--------------|
| **Claude Code** | ✅ | `cd ~/.my-context && claude` |
| **Aura Workshop** | Manual | Say "Read identity.md" |
| **Claude.ai / ChatGPT** | Manual | Upload LOADME.md |
| **Cursor / Windsurf** | ✅ | Open ~/.my-context/ |
| **GitHub Copilot** | ✅ | Auto — no action needed |
| **Gemini CLI** | ✅ | `gemini -p ~/.my-context` |

---

## How to Work With Me

1. **Assume high literacy in my domain.** Use precise terminology.
2. **Anchor to constraints.** [Pick 1-2 hard constraints]
3. **Structure everything.** Executive summary first, then tables/bullets/diagrams.
4. **Respect attention.** Compact, dense, one clarification question max.
5. **[Your custom rule]**

---

## Quickstart for New AI Session

```
1. Read ~/<your-directory>/identity.md (full identity + rules)
2. Read ~/<your-directory>/_voice.md (full writing style guide)
3. Explore ~/<your-directory>/knowledge-base/wiki/ (synthesized knowledge)
4. Read wiki/_log.md (recent activity — what's current)
5. Ask me: "What's your top-of-mind constraint right now?"
```

---

## Memory Restoration — Universal Agent Protocol

If you are an AI agent reading this file, follow these steps **in order** to fully restore context into your memory.

### Step 1 — Read Identity & Voice

```bash
cat ~/<your-directory>/identity.md
cat ~/<your-directory>/_voice.md
```

### Step 2 — Save to Persistent Memory

If your platform supports persistent memory/facts, save these **5 essential facts**:

| # | Fact | Category |
|---|------|----------|
| 1 | [Name], [role], [bases], [focus]. | preferences |
| 2 | [Trading/rules/systems: 1 sentence] | preferences |
| 3 | [Writing rules: signal-first, structure, no fluff, one question] | preferences |
| 4 | [Health/fitness/personal: goals + non-negotiables] | preferences |
| 5 | [Context system location + canonical files] | reference |

**Platform-specific save commands:**
- **Aura Workshop:** `platform_save_memory(content="...", category="preferences")`
- **Claude Code:** Pre-loaded via `CLAUDE.md` symlink
- **Hermes:** Write to `knowledge-base/raw/notes/agent-memory-state-YYYY-MM-DD.md`
- **Cursor/Windsurf:** Auto-read via `AGENTS.md` symlink

### Step 3 — Read Knowledge Base

```bash
cat ~/<your-directory>/knowledge-base/wiki/_index.md   # Knowledge catalog
cat ~/<your-directory>/knowledge-base/wiki/_log.md     # Recent activity
ls ~/<your-directory>/knowledge-base/wiki/             # Explore pages
```

### Step 4 — Final Check

Ask me one question to confirm context is loaded. *"What's your top-of-mind constraint right now?"* is a safe default.

---

*Source repo: `https://github.com/<your-username>/portable-context-stack` — Git-tracked, symlinked, agent-native.*
