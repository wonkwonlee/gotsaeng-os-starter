---
name: daily-rollup
description: >
  Use when the operator wants to roll up daily notes into a weekly or monthly review,
  or extract durable signal from recent days. Reads 02_Daily/days/ READ-ONLY and
  drafts a synthesis into 02_Daily/weeks/ or months/ (or surfaces wiki-worthy
  insights), without rewriting the original daily logs.
---

# Daily Roll-up

Turn raw daily operating logs into higher-level review.

When invoked:

1. **Read** the relevant `02_Daily/days/*.md` notes — **read-only.** Daily notes are human-owned; never rewrite them.
2. **Synthesize** across the period:
   - What actually moved forward (vs fake progress)
   - Recurring blockers, energy/health patterns
   - Career / technical / project signal
   - Threads worth promoting to `10_Wiki/` or `20_Projects/`
3. **Draft the review** into `02_Daily/weeks/` or `02_Daily/months/` using `templates/weekly.md` / `templates/monthly.md`. These rollups are a collaborative synthesis layer — but present the draft for the operator's approval rather than overwriting one the operator already wrote.
4. **Propose** any durable insights for the wiki and any actions for `02_Daily/TODO.md`.
5. **Log** to `00_System/log.md`.

Allowed edit paths: `02_Daily/weeks/`, `02_Daily/months/`, `10_Wiki/`, `00_System/log.md`.
Never edit `02_Daily/days/` or `TODO.md` content directly — suggest changes.
