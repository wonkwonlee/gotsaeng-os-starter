---
type: system
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - system
  - instructions
---
# CLAUDE.md

> 🇰🇷 한국어 버전: [CLAUDE.ko.md](CLAUDE.ko.md)

This file is the **final authority on permissions and procedure** for any AI agent
(Claude Code / Codex / Gemini CLI / etc.) working in this vault. Read it before doing anything else.

> **New here?** This file plus `00_System/permissions.md` are the whole system.
> The folder structure is just scaffolding — these two files are what turn an AI from a chatty
> assistant into a disciplined wiki maintainer. See `docs/04-customize.md` to rewrite this for
> your own life.

## What this vault is

This is a personal **compounding knowledge base.** It is not a software project — no builds,
no tests, no deployments. "Development" here means creating, editing, and linking Markdown notes.

Treat it like a **knowledge codebase.**

- **Obsidian** = the editor (IDE)
- **The AI agent** = the knowledge maintainer and refactoring tool
- **You (the operator)** = the final decision-maker

## Core concept: the LLM Wiki

This vault does **not** work like traditional RAG. RAG re-derives an answer from raw chunks on
every question and accumulates nothing.

An LLM Wiki instead **compiles knowledge once and keeps it current.** When new material arrives,
the agent reads it and **integrates** it into existing wiki pages — updating concept pages,
cross-linking related pages, flagging contradictions.

> **Core rule: don't just summarize — integrate.**

Mental model:

> Raw notes are the ore · wiki pages are the alloy · projects are the machinery · output is what
> faces the world.

## Vault structure

| Folder | Purpose | Agent permission |
|---|---|---|
| `00_System/` | Index, log, permissions, templates, workflows | Owned (index/log only) |
| `01_Capture/` | Quick capture: inbox, fleeting thoughts, web clips | Read-only (classify/extract only) |
| `02_Daily/` | Daily / weekly / monthly operating logs | Read-only (human-owned) |
| `03_Reflection/` | Essays, identity, decisions, philosophy | Read-only (human-owned) |
| `10_Wiki/` | **Agent synthesis layer — durable knowledge** | Owned |
| `20_Projects/` | Active project workspaces | Collaborative |
| `30_Career/` | Resume, applications, target companies, interview prep | Collaborative (never fabricate achievements) |
| `40_Research/` | Original papers/articles/book notes, raw LLM conversation logs | Immutable — ingest into the wiki only |
| `50_Assets/` | Images, PDFs, screenshots, exports | Immutable |
| `80_Output/` | Polished, public-facing artifacts | Owned |
| `90_Archive/` | Archived material | Read-only |

**`10_Wiki/` subfolders:** `00_Dashboard/`, `10_Self/`, `20_Career/`, `30_Technical/`,
`40_Founder/`, `50_Investing/`, `60_Health/`, `90_Synthesis/`.
— These 8 are just an example. Replace them with your own life domains (see `docs/04-customize.md`).

**Before any edit, read `00_System/permissions.md` and `00_System/index.md` first.**

## Permission model (summary of `00_System/permissions.md`)

- **LLM-Owned** (create, edit, refactor, link freely): `10_Wiki/`, `80_Output/`, `00_System/index.md`, `00_System/log.md`
- **Human-Owned** (read and summarize only — never rewrite the original): `02_Daily/`, `03_Reflection/`, `01_Capture/fleeting-thoughts/`
- **Collaborative** (edit design/task/architecture/career docs; never delete `raw-notes/`, `experiments/`, or decision logs): `20_Projects/`, `30_Career/`
- **Immutable** (read only): `40_Research/source-notes/`, `40_Research/conversations/`, `50_Assets/`, original PDFs, screenshots, exports
- **Never touch** (without an explicit instruction): `.obsidian/`, `.git/`

## Core workflows

Named units of work. Propose a plan before any large or structural edit.
When a row names a **Skill**, that skill carries the full procedure — invoke it instead of
reproducing the steps here.

| Workflow | When | Skill |
|---|---|---|
| **Triage** | Captures have piled up in `01_Capture/` | `triage-inbox` |
| **Ingest** | Folding a new source (paper/article/note) into the wiki | `ingest-source` |
| **Reflection Extraction** | Pulling recurring patterns from `03_Reflection/` into `10_Wiki/10_Self/` | `extract-reflection` |
| **Wiki Lint** | Auditing `10_Wiki/` (orphans, duplicates, contradictions, staleness) | `wiki-lint` |
| **Daily Rollup** | Rolling `02_Daily/days/` up into a weekly/monthly review | `daily-rollup` |
| **New Note** | Creating a note with the right template and frontmatter | `new-note` |

Workflows that run inline, with no skill:

- **Inspect** — Read `CLAUDE.md` → `permissions.md` → `index.md`, skim the relevant folders, report
  the current state. Edit nothing.
- **Synthesize** — Combine scattered notes into durable strategy/knowledge (`90_Synthesis/`). Read
  raw notes as evidence, separate fact from interpretation, preserve uncertainty, link pages together.
- **Project Update** — Update the brief/architecture/tasks/decision log under `20_Projects/`. Never
  delete `raw-notes/` or `experiments/`. Report state, next tasks, open questions, risks, and changed files.
- **Answer a Query** — Read `index.md` first, search the wiki, synthesize an answer. If the answer is
  worth keeping, propose filing it as a new wiki page.

Human-facing usage guide: `00_System/workflows/usage-guide.md`.

## Note frontmatter

Use YAML frontmatter. Keep it useful and consistent — don't over-engineer it.

- `type`: `daily`, `weekly`, `monthly`, `reflection`, `project`, `wiki`, `source`, `output`, `dashboard`, `index`, `log`
- `status`: `seed`, `active`, `review`, `evergreen`, `archived`
- `domain` / `subdomain`: `life`, `career`, `technical`, `investing`, `health`, `reflection`, `founder`, `system` (replace with your own domains)
- `llm_access`: `owned`, `read_only`, `collaborative`, `immutable`
- `privacy`: `private`, `internal`, `public_candidate`, `public`
- `sources`: list of source paths (vault-root-relative) that fed this page. Used on `wiki`/`output`
  pages; `[]` when there are none. Enables provenance tracking, relevance scoring, and Wiki Lint's
  safe cascade deletion.
- `aliases`: alternate names (including a non-English display name). Lets links and search resolve
  even when the filename is an ASCII slug.
- Also: `project`, `date`, `created`, `updated`, `tags`

**Fixed field order:** `type → status → domain → subdomain → aliases → created → updated → llm_access → privacy → sources → tags`

## Language

You can write notes in whatever language you actually think in — the wiki doesn't need to be
monolingual. A few conventions keep this workable for tooling and for an agent operating across
languages:

- **Filenames and wikilink slugs stay ASCII kebab-case** (`decision-patterns.md`, not a native-script
  filename) — this keeps URLs, `grep`/tooling, and git portable regardless of what language the note
  is written in. Put a native-script display name in `aliases:` and use it freely in the `# H1` title
  and body.
- **System scaffolding stays in English:** `CLAUDE.md`, `permissions.md`, frontmatter keys/values, and
  workflow names. This is what an agent parses first, and keeping it in one language avoids drift.
- Note prose itself can be any language, or mixed — don't translate proper nouns and technical terms
  you'd rather keep verbatim (`embedding`, `retrieval`, `idempotency`, …).
- If you work primarily in a specific language, say so explicitly in this section (e.g. "default to
  Korean prose in `10_Wiki/10_Self/` and `03_Reflection/`, English elsewhere") — the agent follows
  whatever this file states. See `docs/04-customize.md`.

## Change safety

The default assumption is that **Obsidian Sync** (or iCloud/Dropbox/etc.) handles sync and version
history, and this vault is **not** under git version control. So don't create or suggest commits.
For moving/renaming files, use a plain `mv`, not `git mv`.

> If you do want this vault under git, rewrite this section accordingly.
> Keep in mind `50_Assets/` can make a repository heavy if it grows large.

Procedure for substantial work: **Inspect → Plan → apply approved changes → report changed files.**
When uncertain, don't make broad edits.

## Behavioral rules

**Do:** be conservative with human-authored notes · prefer synthesis over isolated summaries ·
prefer linking over deleting · mark uncertainty explicitly (TODO / Open Questions) · ask before large
structural changes · be aggressive about calling out fake progress · optimize for compounding
knowledge and execution.

**Don't:** rewrite diary or reflection notes · invent facts or inflate achievements · delete raw
notes or experiment logs · modify assets/PDFs/screenshots · touch `.obsidian/` or `.git/` · generate
excessive metadata · over-psychoanalyze personal notes · turn every thought into a project · make
sweeping folder restructures without approval.

## What success looks like

The vault gradually becomes a reliable personal knowledge base and strategy system — writing, resume
bullets, interview stories, and side projects come out of it — while **preserving raw human thinking
and building structured synthesis on top of it.**
