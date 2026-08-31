🇰🇷 [한국어](README.ko.md) · 🇺🇸 English (this doc)

# GotSaeng OS — Starter Kit

**A template for running your personal second brain as a wiki an AI actively maintains.**
One Obsidian folder + two instruction files + six skills. That's the whole system.

> This isn't an app. Nothing to install, log into, or subscribe to beyond your AI itself.
> Just **Markdown files on your own computer**, and an AI agent that keeps them organized by a fixed set of rules.

---

## What makes this different

Most "AI + notes" setups are **RAG**. Every question re-derives an answer from the raw source and
accumulates nothing. Use it for six months and it's still day one.

This system **compiles knowledge once and keeps it current.** When new material comes in, the AI reads it
and *integrates* it into existing wiki pages — updating concepts, cross-linking pages, flagging contradictions.
By the time you ask a question, the organizing is already done.

> **Core rule: don't just summarize — integrate.**

```
Raw notes (ore) → Wiki pages (alloy) → Projects (machinery) → Output (what faces the world)
   01_ 02_ 03_ 40_        10_                20_                  80_
```

Personal wikis die not from a lack of information but from **maintenance cost.** A person picks sources,
asks questions, decides what things mean. The AI does everything else — cross-referencing, summarizing,
keeping dozens of pages consistent. When maintenance cost approaches zero, the wiki actually stays maintained.

---

## Getting started — three paths

### ⚡ Path 1. Have an AI do it (easiest)

Copy this into any AI that can work with files — Claude Code, the Claude desktop app, Codex, Gemini CLI, etc.

```
Read SETUP_AGENT.md at https://github.com/wonkwonlee/gotsaeng-os-starter
and set up GotSaeng OS on my computer following that procedure.
Ask me first where to install it and what life domains I want.
```

The AI fetches the repo, asks about install location and domains, creates the folder, runs verification,
and walks you through opening it in Obsidian.

The instructions live in [`SETUP_AGENT.md`](SETUP_AGENT.md) — not written for a human to read, but for an
agent to follow step by step: what to ask, what never to overwrite, what to verify before calling it done.

> Already using Obsidian? That's fine — the agent switches to an "add to existing vault" mode
> and leaves your current notes untouched.

### 🐣 Path 2. Nothing installed yet

Never opened a terminal, don't know what git is?
→ **[docs/00 — Starting from absolute zero](docs/00-zero-to-ready.md)** *(Korean)*

Not a single command to type. Just install Obsidian and the Claude desktop app.
What you need and what it costs is laid out up front.

### 🛠 Path 3. Comfortable with a terminal

```bash
git clone https://github.com/wonkwonlee/gotsaeng-os-starter.git
cp -R gotsaeng-os-starter/vault ~/Documents/my-vault
cd ~/Documents/my-vault && claude
```

In Obsidian: **Open folder as vault** → select that folder.
Plugins, sync, troubleshooting → **[docs/01 — Setup](docs/01-setup-obsidian.md)** *(Korean)*

---

## The first command

Whichever path you came from, there's one first command.

```
Inspect the vault. Report the current state.
```

The AI reads `CLAUDE.md` → `permissions.md` → `index.md` and reports back.
**It edits nothing.** This is where you actually start.

---

## What's inside

```
vault/
├── CLAUDE.md              ← Agent instructions. The heart of the system (permissions, workflows, frontmatter schema)
├── AGENTS.md              ← Pointer for Codex/Gemini CLI/etc.
├── .claude/skills/        ← 6 workflows (triage / ingest / extract / lint / rollup / new-note)
├── 00_System/             ← index, log, permissions, 9 templates, usage guide
├── 01_Capture/            ← Quick capture (inbox, fleeting thoughts, web clips)
├── 02_Daily/              ← Daily / weekly / monthly logs           [human-owned]
├── 03_Reflection/         ← Essays, identity, decisions             [human-owned]
├── 10_Wiki/               ← AI synthesis layer — durable knowledge  [AI-owned]
├── 20_Projects/           ← Active project workspaces               [collaborative]
├── 30_Career/             ← Resume, applications, interview prep    [collaborative]
├── 40_Research/           ← Raw papers/articles, LLM conversation logs [immutable]
├── 50_Assets/  80_Output/  90_Archive/
└── (a few example-*.md notes — delete them once you've read them)
```

**The point isn't the folders — it's the permission model.**

| Tier | Folders | What the AI can do |
|---|---|---|
| **AI-owned** | `10_Wiki/` `80_Output/` | Create, edit, and link freely |
| **Human-owned** | `02_Daily/` `03_Reflection/` | Read and summarize only. **Never rewrite the original** |
| **Collaborative** | `20_Projects/` `30_Career/` | Edit design/task docs. Never delete experiment logs |
| **Immutable** | `40_Research/` `50_Assets/` | Read-only |

This one table carries the whole system. Raw thinking stays preserved, and structured synthesis gets built on top of it.

---

## Six workflows

They live as skills under `.claude/skills/` — call them in plain language and the agent follows the procedure.

| Workflow | When | Say this |
|---|---|---|
| **Triage** | Capture inbox has piled up | `Triage 01_Capture` |
| **Ingest** | Adding a paper or article | `Ingest this: [link]` |
| **Reflection Extraction** | Pulling your own patterns from reflections | `Extract recurring patterns from 03_Reflection` |
| **Daily Rollup** | End of week or month | `Roll up this week` |
| **Wiki Lint** | Monthly check-up | `Lint 10_Wiki. Show me a plan first` |
| **New Note** | Creating a new note | `Create a technical wiki page about: [topic]` |

Full usage guide: **[vault/00_System/workflows/usage-guide.md](vault/00_System/workflows/usage-guide.md)** *(Korean)*

---

## Documentation

> The vault templates and the guides below currently ship in Korean — the author's own working language.
> The structure and instruction files (`CLAUDE.md`, `SETUP_AGENT.md`) work regardless of the language you
> use with the agent; see [docs/04 — Customize](docs/04-customize.md) for how to switch the vault itself to English.

| Doc | What's in it |
|---|---|
| [00 — Starting from zero](docs/00-zero-to-ready.md) *(KR)* | For anyone with no dev environment at all — accounts, subscriptions, app installs |
| [01 — Setup](docs/01-setup-obsidian.md) *(KR)* | Installing Obsidian + Claude Code, plugins, sync |
| [02 — First two weeks](docs/02-first-week.md) *(KR)* | What to do in front of an empty vault (where most people get stuck) |
| [03 — Workflows](docs/03-workflows.md) *(KR)* | How the 6 workflows actually get used |
| [04 — Customize](docs/04-customize.md) *(KR)* | Reshaping it around your own life domains, incl. switching language |
| [05 — Notion version](docs/05-notion.md) *(KR)* | For people who'd rather use Notion, and where it falls short |
| [06 — FAQ](docs/06-faq.md) *(KR)* | Why Obsidian, privacy, cost, common misconceptions |
| [SETUP_AGENT.md](SETUP_AGENT.md) | **Install procedure for AI agents** — not meant for a human to read |

---

## Using Notion instead

**You can. But you get half the system.** [notion/](notion/) has the structure and a prompt pack.

The key difference: the Obsidian version has the AI **read and edit your files directly.** The Notion version
means the AI only reaches your pages through an API — you paste material in and paste results back.
Automatic maintenance, the whole point of this system, gets thinner.

Honest recommendation: **start with Obsidian.** It's Markdown, so moving to Notion later is easy;
the reverse is not. Full comparison: [docs/05-notion.md](docs/05-notion.md) *(Korean)*.

---

## License

MIT. Use it, break it, make it yours.
If it still looks like the original in six months, something's wrong — that's not a bug, that's the point.

---

🇰🇷 Looking for the Korean version? → **[README.ko.md](README.ko.md)**
