# [Your Name] — Portable Context Stack

> One source of truth for identity, knowledge, and voice — portable across any AI tool.

## What This Is

A Git-backed, agent-native personal knowledge base that travels with you across multiple AI tools. No lock-in. No external runtime required. If Git is available, your context is available.

## One-Time Setup

1. Get the template:
   ```bash
   git clone https://github.com/<your-username>/portable-context-stack.git ~/.my-context
   ```
   Or copy the `template/` folder into your own repo.

2. Edit the identity and voice files:
   ```bash
   vim ~/.my-context/identity.md
   vim ~/.my-context/_voice.md
   ```

3. Install the symlinks so your AI tools auto-load context:
   ```bash
   bash ~/.my-context/scripts/setup-symlinks.sh
   ```

4. Validate:
   ```bash
   bash ~/.my-context/scripts/health-check.sh
   ```

5. Push to your private GitHub repo:
   ```bash
   cd ~/.my-context && git add -A && git commit -m "init: personal context stack" && git push origin main
   ```

## Directory Tree

```
~/.my-context/
├── README.md                          ← You are here
├── LOADME.md                          ← Portable bootstrap (drag-drop into chat AIs)
├── identity.md                        ← Your identity, rules, health, focus
├── _voice.md                          ← Your writing style / anti-patterns
├── CLAUDE.md → identity.md            ← Symlink for Claude Code
├── AGENTS.md → identity.md            ← Symlink for Cursor / Windsurf / Hermes
│
├── .github/
│   ├── copilot-instructions.md → ../identity.md   ← Symlink for GitHub Copilot
│   └── workflows/
│       ├── wiki-lint.yml              ← Validates wiki on every push/PR
│       └── auto-sync.yml              ← Weekly index rebuild
│
├── scripts/
│   ├── setup-symlinks.sh              ← One-time symlink installer
│   ├── health-check.sh                ← Validates tree + git sync
│   ├── promote-raw-notes.sh           ← Moves raw/notes/* → wiki/notes/
│   └── bootstrap.sh                   ← One-time placeholder substitution
│
└── knowledge-base/
    ├── wiki/
    │   ├── _index.md                  ← Auto-generated content catalog
    │   ├── _log.md                    ← Append-only changelog
    │   ├── HOW-TO-GUIDE.md            ← Full system manual
    │   ├── entities/                  ← People, projects, concepts
    │   ├── topics/                    ← Deep dives by subject
    │   ├── references/                ← Cross-linked source summaries
    │   ├── sources/                   ← Ingested source pages
    │   └── raw/                       ← Direct captures / exports
    │
    ├── raw/
    │   ├── notes/                     ← Session notes, staging memory
    │   ├── articles/                  ← Downloaded articles
    │   ├── urls/                       ← URL captures
    │   └── pdfs-summarized/           ← PDF summaries
    │
    └── schema/
        └── workflows.md               ← Maintenance rules + cadence
```

## Supported Platforms

| Tool | Auto-Load? | How to Start |
|------|-----------|--------------|
| **Claude Code** | ✅ | `cd ~/.my-context && claude` |
| **Cursor / Windsurf / Hermes** | ✅ | Open `~/.my-context/` in project |
| **GitHub Copilot** | ✅ | Auto — reads `.github/copilot-instructions.md` |
| **Gemini CLI** | ✅ | `gemini -p ~/.my-context` |
| **Claude.ai / ChatGPT** | Manual | Upload `LOADME.md` |
| **Any AI with file access** | Manual | Read `identity.md`, then explore `knowledge-base/wiki/` |

## Memory Workflow

```
Session write → knowledge-base/raw/notes/ → promote-raw-notes.sh → wiki/notes/ → _index/_log update → Git → GitHub
```

**Per session:** save notable facts in `knowledge-base/raw/notes/` or directly in the wiki.
**Weekly:** run `promote-raw-notes.sh` to move raw notes into tracked wiki pages.
**Monthly:** review `identity.md` freshness.

## Universal Handoff One-Liner

> _"I'm [Name]. Read identity.md for my identity and _voice.md for my writing style. Explore knowledge-base/wiki/ — that's my synthesized knowledge. Read HOW-TO-GUIDE.md for the full manual. Ask me 1 high-leverage question about what's current."_

## Source Repo Pattern

```
https://github.com/<your-username>/portable-context-stack
```

Private by default. Clone on any machine. Sync via Git.
