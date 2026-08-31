---
type: system
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - system
  - permissions
---
# Permission Model

> 🇰🇷 한국어 버전: [permissions.ko.md](permissions.ko.md)

> This file is the heart of the system. It decides what the AI can and can't touch.
> **Most important rule: the AI never rewrites raw, human-written text.**

## LLM-Owned

The agent may freely create, edit, refactor, and link here:

- `10_Wiki/`
- `80_Output/`
- `00_System/index.md`
- `00_System/log.md`

## Human-Owned

The agent may read and summarize, but **must never rewrite the original text**:

- `02_Daily/`
- `03_Reflection/`
- `01_Capture/fleeting-thoughts/`

## Project-Collaborative

The agent may edit design docs, task files, architecture notes, and project wiki pages here:

- `20_Projects/`
- `30_Career/` (never fabricate achievements that aren't real)

Must never delete:

- `raw-notes/`
- `experiments/`
- decision logs

## Immutable Sources

Read-only, never modified:

- `40_Research/source-notes/`
- `40_Research/conversations/` — raw LLM conversation logs (the "ore"). Ingest into the wiki only; never rewrite
- `50_Assets/`
- original PDFs, screenshots, exported files

## Never Touch

Without an explicit instruction:

- `.obsidian/`
- `.git/`

## Operating principle

Human-written notes are raw cognitive material. Preserve the original wording.
Build synthesis in `10_Wiki/` instead of rewriting the source.
