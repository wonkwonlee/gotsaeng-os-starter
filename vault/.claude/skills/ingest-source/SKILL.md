---
name: ingest-source
description: >
  Use when the operator adds a new source (paper, article, book, URL, report, or a
  note in 40_Research/) and wants it folded into the knowledge base. Integrates
  the source into existing 10_Wiki/ pages rather than just summarizing it,
  cross-links, updates index.md and log.md, and proposes a project/output artifact.
---

# Ingest a Source

**Guiding rule: Do not summarize only. Integrate.**

When invoked:

1. **Read the source.** If it's a URL, fetch it. Treat the source as **immutable** — never edit it. If it's raw and not yet filed, suggest saving it under `40_Research/` using `00_System/templates/source.md`.
2. **Extract** entities, concepts, claims, contradictions, and action items.
3. **Integrate into existing wiki pages** in `10_Wiki/` — update the relevant synthesis pages first; create a new page (from `templates/wiki.md`) only if no good home exists.
4. **Cross-link** related pages with `[[wiki-links]]`.
5. **Record provenance** — for every wiki/output page you create or update, append this source's vault-root-relative path to its `sources:` frontmatter list (don't drop existing entries). New pages from `templates/wiki.md` already carry `sources: []`.
6. **Flag contradictions** with anything already in the wiki — surface them, don't silently overwrite.
7. **Update** `00_System/index.md` (if a new page was created) and append an entry to `00_System/log.md`.
8. **Propose one concrete artifact** this source enables — a project doc in `20_Projects/`, a `30_Career/` item, or an `80_Output/` draft.

**Optional — 2-step mode for dense sources** (long papers/reports): split the pass.
*Step A (analysis):* extract entities, claims, contradictions, and which existing pages
are affected — surface this to the operator first. *Step B (generation):* only then write/update
the pages. Keeps "what's in the source" separate from "what we write."

Allowed edit paths: `10_Wiki/`, `20_Projects/`, `00_System/index.md`, `00_System/log.md`.
Never modify the source itself, `02_Daily/`, `03_Reflection/`, or `50_Assets/`.
