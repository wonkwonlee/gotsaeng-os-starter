# 03. Workflows

> 🇰🇷 한국어 버전: [03-workflows.ko.md](03-workflows.ko.md)

The full usage guide lives inside the vault —
**[`vault/00_System/workflows/usage-guide.md`](../vault/00_System/workflows/usage-guide.md)**.
For each workflow it lays out "when to use it / how to phrase it / what the AI does / what it
doesn't do."

This doc is the map that sits above that.

---

## 8 workflows, 3 operations

The original LLM Wiki pattern really only has three operations. Everything else is a variation
on them.

| Operation | Workflows | Skills |
|---|---|---|
| **Ingest** | Ingest · Triage · Synthesize · Reflection Extraction | `ingest-source` `triage-inbox` `extract-reflection` |
| **Query** | Answer a Query | — |
| **Lint** | Wiki Lint | `wiki-lint` |
| (Operations) | Inspect · Project Update · Daily Rollup | `daily-rollup` `new-note` |

The skills live as Markdown files in `vault/.claude/skills/`. Call them in plain language and the
AI finds the right one on its own.
**Want to change a procedure? Edit that file.** That's what counts as "programming" in this
system.

---

## Combinations you'll use often

```
📥 When new material piles up
Inspect → Triage → Ingest → Synthesize

🗓 Weekly routine (15 min every Sunday)
Daily Rollup → Triage → Project Update

🔭 Monthly checkup (one hour)
Wiki Lint (full) → Reflection Extraction → Synthesize

❓ When you need to make a decision
Answer a Query → Synthesize (save the answer as a page) → Project Update
```

---

## Prompt cards (copy-paste)

```text
# Get a status report
Inspect the vault. Don't edit anything, just report the current state.

# Clean up the inbox
Triage 01_Capture. Sort it and flag candidates worth extracting to the wiki.

# Integrate a piece of material
Ingest this: [link/content]
Don't just summarize it — integrate it into the existing wiki pages, and flag any
contradictions.

# Synthesize a topic
Find every note related to [topic] and synthesize them.
Separate fact from interpretation, leave anything uncertain in Open Questions, and suggest
where to save it.

# Extract reflection patterns
Extract recurring patterns from 03_Reflection.
No over-interpretation — only things that repeated 3+ times. Don't touch the source notes.

# Weekly rollup
Do this week's daily rollup. Separate what actually moved forward from what just looks like
progress.

# Wiki checkup
Lint 10_Wiki. Find orphan notes, duplicates, contradictions, and stale claims. Plan before you
edit.

# Ask a question
Based on my vault, [question]. If the answer is useful, save it as a wiki page.
```

---

## Three traits of a good instruction

1. **Give it a scope** — "clean up the vault" (✗) vs. "lint just 10_Wiki/30_Technical" (○)
2. **State the edit permission** — "report only" / "show me a plan first" / "apply it directly"
3. **Give it a judgment criterion** — "only things that repeated 3+ times" / "only material from
   2024 onward" / "mark anything uncertain as tentative"

---

## Building a new workflow

Copy one of the files in `vault/.claude/skills/` and edit it. That's the whole format:

```markdown
---
name: my-workflow
description: >
  When this skill should be used. The AI decides whether to call it based on this sentence,
  so be specific — "use this when ~".
---

# Workflow name

When called:

1. What it reads
2. What it judges
3. What it writes

Allowed edit paths: `...`
Never edit: `...`
```

**The last two lines matter most.** A skill without explicit editable paths is an accident
waiting to happen.

Next → **[04. Customize](04-customize.md)**
