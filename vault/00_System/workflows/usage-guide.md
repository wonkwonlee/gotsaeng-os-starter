---
type: system
status: active
domain: system
llm_access: read_only
privacy: private
tags:
  - system
  - workflow
  - guide
---
# LLM Wiki — Workflow Usage Guide

> 🇰🇷 한국어 버전: [usage-guide.ko.md](usage-guide.ko.md)

> **Audience:** the vault operator (you)
> **Purpose:** a quick reference for which workflow to use in which situation when running the vault with Claude Code (or another CLI agent)
> **Permissions:** Human-Owned — Claude does not edit or rewrite this file

---

## Quick reference

| Situation | Workflow | One-liner | Skills |
| --- | --- | --- | --- |
| Opening the vault after a while | **Inspect** | Get oriented, no edits | |
| Notes/clips piling up in the inbox | **Triage** | Classify + extract to wiki | triage-inbox |
| Adding a new paper/article/source | **Ingest** | Integrate (not just summarize) | ingest-source |
| Pulling scattered notes into one place | **Synthesize** | Build a strategy/knowledge page | |
| Pulling your own patterns out of reflections | **Reflection Extraction** | Extract without touching the originals | extract-reflection |
| Updating project status | **Project Update** | Refresh tasks/decisions | |
| Vault quality check (weekly/monthly) | **Wiki Lint** | Find orphans, duplicates, contradictions | wiki-lint |
| Answering a question from the vault | **Answer a Query** | Synthesized answer from your own knowledge | |

---

## Workflows in detail

---

### 1. Inspect — "What's the state of the vault right now?"

**When to use it**
- Opening the vault after being away for a while
- Before starting a big task, when you need a status check
- When you want to ask Claude "where should I start?"

**How to say it**
```
Inspect the vault. Give me a status report.
```
```
Run inspect before we start anything.
```

**What Claude does**
- Reads `CLAUDE.md` → `permissions.md` → `index.md`, in that order
- Maps the relevant folder structure
- Summarizes findings in a report

**What Claude doesn't do**
- Edit anything — 100% read and report

**Tip**
> Inspect is always step one. If something feels off, start there too.

---

### 2. Triage — "Clean up the inbox"

**When to use it**
- Notes, links, and clips have piled up in `01_Capture/inbox.md`
- You want to process a few days' worth of fleeting notes

**How to say it**
```
Triage the 01_Capture inbox.
```
```
Triage whatever's been captured this week.
```

**What Claude does**
- Classifies each item:
  `daily_action` / `project_idea` / `reflection` / `career` / `technical` / `investing` / `health` / `archive`
- Proposes insights worth extracting to the wiki
- Updates `00_System/log.md`

**What Claude doesn't do**
- Delete the original notes ❌
- Rewrite the original text ❌

**Tip**
> After triage, if Claude asks "should I put this in the wiki?" — say yes and it flows straight into Ingest.

---

### 3. Ingest — "Integrate this source into the vault"

**When to use it**
- Adding a new external source — a paper, article, book, video summary, lecture notes
- "I just read this, fold it into the vault"

**How to say it**
```
Ingest this paper. [content/file attached]
```
```
Integrate the article below into the vault. Don't just summarize it — connect it to the existing wiki.
[content]
```

**What Claude does**
- Treats the source as immutable (never edits the original)
- Updates existing wiki pages, or creates a new one
- Adds `[[wiki-links]]` to connect related concepts
- Updates `index.md` and `log.md`
- Proposes one concrete output or project this source enables

**How this differs from summarizing**

| Summary | Ingest |
| --- | --- |
| "This paper argues X" | "This paper's claim X conflicts with Y on the existing `[[ai-safety]]` page → updated" |
| Produces one standalone file | Gets folded into several existing wiki pages |
| Read once and done | Accumulates permanently in the vault |

**Tip**
> For a long source: "just ingest the key sections first and keep the rest in source-notes" works fine.

---

### 4. Synthesize — "Turn these scattered notes into one strategy page"

**When to use it**
- Related notes have piled up in several places
- You want everything you know about a topic in one place
- You're gathering related knowledge before a decision

**How to say it**
```
Synthesize my job-search notes into job-search-strategy.md.
```
```
Pull together everything on infra automation and build a synthesis page under 10_Wiki/30_Technical/.
```

**What Claude does**
- Reads the related notes as evidence
- Clearly separates fact from interpretation
- Flags uncertainty explicitly (`TODO`, `Open Questions` sections)
- Cross-links related pages with `[[wiki-links]]`
- Saves under `90_Synthesis/` or wherever you specify

**What Claude doesn't do**
- Invent or overstate facts ❌
- Edit the original notes ❌

**Tip**
> You can suggest a page name and location up front, or leave it to Claude — e.g. "suggest where this should live too."

---

### 5. Reflection Extraction — "Pull the patterns out of my reflections"

**When to use it**
- Essays, journal entries, and reflections have piled up in `03_Reflection/`
- You want to see what you keep thinking or doing on repeat
- Quarterly self check-in

**How to say it**
```
Read 03_Reflection, extract recurring patterns, and update recurring-themes.md.
```
```
Pull my decision-making patterns from recent reflections. Add them to decision-patterns.md.
```

**Where Claude writes**
- `10_Wiki/10_Self/recurring-themes.md`
- `10_Wiki/10_Self/decision-patterns.md`
- `10_Wiki/10_Self/founder-identity.md`
- `10_Wiki/10_Self/emotional-cycles.md`
- `10_Wiki/10_Self/motivation-map.md`

**What Claude never does**
- Edit the originals in `03_Reflection/` ❌
- Overpsychologize ❌ (extract only visible patterns, carefully)

**Tip**
> "Don't overinterpret — just pull out words/themes/situations that actually repeat" gets you a more restrained result.

---

### 6. Project Update — "Update project status"

**When to use it**
- Summarizing progress on something in `20_Projects/`
- Refreshing tasks, decisions, and architecture docs after a work session
- Getting your next steps organized

**How to say it**
```
Update the [project name] project. Refresh tasks.md and decisions.md, and lay out next steps.
```
```
Give me a status report on [project name] — open issues and risks too.
```

**Files Claude edits**
- `project-brief.md`
- `architecture.md`
- `tasks.md`
- `decisions.md`
- `README.md`
- `wiki/`, `output/` (under the project)

**What Claude doesn't do**
- Delete `raw-notes/` or `experiments/` ❌
- Delete the decision log ❌

**What Claude reports**
- Current status summary
- Next task list
- Open questions
- Risks
- List of files changed

---

### 7. Wiki Lint — "Check the vault's quality"

**When to use it**
- Regular weekly or monthly check-in
- When the vault feels like it's gotten too tangled
- Cleaning out stale content

**How to say it**
```
Lint all of 10_Wiki. Find orphan notes, duplicates, and stale content, and report back.
```
```
Run this month's wiki lint. Show me the plan before you edit anything.
```

**What Claude looks for**
- **Orphan notes**: pages nothing links to
- **Duplicates**: pages that overlap in content
- **Contradictions**: claims that conflict with each other
- **Stale claims**: content that's old or has been superseded
- **Missing metadata**: pages with incomplete frontmatter
- **Standalone-page candidates**: important concepts buried inside other pages
- **Project/output candidates**: notes worth developing further

**Important: plan first, always**
> Claude always proposes a change plan before editing.
> Actual edits happen only after you approve it.

**Tip**
> "Just report, don't edit" gets you a safe, read-only pass.

---

### 8. Answer a Query — "Explain this using my vault"

**When to use it**
- You want an answer grounded in the knowledge you've accumulated
- You want a synthesis of your vault's relevant content before making a decision
- Checking "what did I already think about this?"

**How to say it**
```
Based on my vault, which fits me better right now — option A or option B?
```
```
Pull together everything I've written in the vault about investing and explain it to me.
```

**What Claude does**
1. Reads `index.md` first
2. Searches related wiki pages
3. Synthesizes an answer
4. If the answer is worth keeping → proposes saving it as a new wiki page

**Tip**
> "Save that answer as a wiki page" flows straight into Synthesize.
> The question itself often makes a good page title.

---

## Workflow combinations

Flows you'll actually use in practice:

**📥 New material pipeline**
```
Inspect → Triage (clean the inbox) → Ingest (good sources) → Synthesize (merge related notes)
```

**🗓 Weekly routine**
```
Inspect → Triage → Project Update → Wiki Lint (light pass)
```

**🔭 Monthly check-in**
```
Inspect → Wiki Lint (full) → Reflection Extraction → Synthesize (quarterly strategy page)
```

**❓ Making a decision**
```
Answer a Query → Synthesize (save the result as a page) → Project Update (reflect the decision)
```

---

## Prompt cheat sheet

```
# Quick start
Inspect the vault.

# Regular triage
Triage the 01_Capture inbox. Flag anything worth extracting to the wiki.

# Integrate a source
Ingest this → [content]

# Synthesize a topic
Synthesize the notes on [topic] into a wiki page. Suggest where it should live.

# Extract reflection patterns
Carefully extract recurring patterns from 03_Reflection. No overinterpreting.

# Project update
Update [project name]. Lay out next steps and open issues.

# Vault cleanup
Lint 10_Wiki. Show me the plan before editing anything.

# Knowledge query
Based on my vault, [question]. If the answer's good, save it to the wiki.
```

---

## Permissions quick reference

| Folder | Claude's access | Meaning |
| --- | --- | --- |
| `10_Wiki/` | **Owned** | Free to create, edit, refactor |
| `80_Output/` | **Owned** | Manages public artifacts |
| `00_System/index.md`, `log.md` | **Owned** | Keeps the index and log current |
| `20_Projects/` | **Collaborative** | Can edit design/tasks, can't delete experiment logs |
| `30_Career/` | **Collaborative** | Never fabricates achievements |
| `02_Daily/`, `03_Reflection/` | **Read-only** | Summarize only, never rewrite |
| `01_Capture/fleeting-thoughts/` | **Read-only** | Classify and extract only |
| `40_Research/`, `50_Assets/` | **Immutable** | Never touched |
| `.obsidian/`, `.git/` | **No access** | Never edited, period |

---

*This document is maintained directly by the operator. The AI does not edit this file.*
*Feel free to reword the example prompts and folder names to fit your own life.*
