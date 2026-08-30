---
name: triage-inbox
description: >
  Use when the operator wants to process 01_Capture items (fleeting-thoughts, inbox, web-clips). 
  Classifies each item, extracts durable insights
  into wiki/project pages, and routes actions — without deleting or rewriting the
  original captured text.
---

# Triage the Capture Inbox

**Capture pipeline:** `web-clip / fleeting note → triage → ingest`. Web articles land
in `01_Capture/web-clips/` (via the Obsidian Web Clipper browser extension — a manual
hotkey step the operator runs). Triage classifies and routes them; anything source-worthy is
then handed to **ingest-source** (filed under `40_Research/`, integrated into `10_Wiki/`).

When invoked, process `01_Capture/inbox/` (and `fleeting-thoughts/`, `web-clips/` if asked):

1. **Never delete or rewrite** the original capture items. They are human-owned raw material.
2. **Classify** each item into one of: `daily_action`, `project_idea`, `reflection`, `career`, `technical`, `investing`, `health`, `archive`.
3. **Extract durable insights** into the right home:
   - `technical` / `investing` / etc. → integrate into `10_Wiki/`
   - `project_idea` → add to `20_Projects/_Project_Backlog.md` (create if missing)
   - `daily_action` → surface for `02_Daily/TODO.md` (suggest, let the operator add)
   - `reflection` → note it belongs in `03_Reflection/` (do not author reflections yourself)
4. **Update** `00_System/log.md` with what was triaged.
5. **Report** a table: item → classification → action taken / proposed.

Allowed edit paths: `10_Wiki/`, `20_Projects/_Project_Backlog.md`, `00_System/index.md`, `00_System/log.md`.
Leave the original inbox items in place unless the operator explicitly says to clear them.
