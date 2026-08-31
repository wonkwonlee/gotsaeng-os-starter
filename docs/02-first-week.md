# 02. The First Two Weeks — What to Do in Front of an Empty Vault

> 🇰🇷 한국어 버전: [02-first-week.ko.md](02-first-week.ko.md)

**Most people die right here.** The structure looks great, but there's nothing to fill it with,
so they use it for three days and stop opening it.

This doc has one job: **get you to experience "the AI actually pulls something out of my notes"**
at least once within two weeks. Until you've had that experience, this system is just a
good-looking empty folder.

---

## Three big rules

**1. Don't try to build the wiki first.**
`10_Wiki/` is where the AI writes. The only things you fill in are `02_Daily/` and `01_Capture/`.
No raw material, nothing to synthesize.

**2. Don't try to write well.**
A diary entry doesn't need to be a full sentence. Typos are fine. Three lines are fine.
`03_Reflection/` and `02_Daily/` are **Human-Owned** — the AI never rewrites them. That's the
rule, and it's there on purpose.

**3. Don't add more folders.**
By week two you'll want to create new folders. Resist it. There's no rush to argue about
structure before you've got 30 notes piled up.

---

## Day 0 — the day you set up (20 min)

1. **Read** the example notes. Don't delete them yet — read them. The point is to get a feel for
   how dense the writing should be.
   - `02_Daily/days/example-2026-03-14.md` — this level of "barely trying" is fine
   - `10_Wiki/10_Self/example-recurring-themes.md` — what the AI will produce for you in two weeks
   - `10_Wiki/90_Synthesis/llm-wiki-operating-model.md` — why the structure looks like this

2. Tell the AI one thing:
   ```
   Inspect the vault.
   ```

3. Write today's diary entry. `02_Daily/days/2026-XX-XX.md`. Three lines is plenty.

## Day 1–7 — just pile up raw material

**Every day (3 min)**

One diary entry. Filling in these three lines is enough.

```
🎯 One step forward today:
💡 Something learned / a thought that came up:
📌 Capture / tomorrow's to-do:
```

**Whenever something comes to mind (10 sec)**

Make a file in `01_Capture/inbox/` and drop one line in it. Don't organize it.
Send articles you're reading to `01_Capture/web-clips/` with the Web Clipper.

**Never do this in week one**

- Hand-build wiki pages
- Change the folder structure
- Design a tagging system

## Day 7 — the first bit of magic (10 min)

Once you've got about 5 diary entries, give the AI its first real job.

```
Do this week's daily rollup. Separate what actually moved forward from what just looks like
progress.
```

```
Triage the inbox. Sort it, and flag anything worth promoting to the wiki.
```

**If you feel something here, the system worked.** If you don't, you just don't have enough raw
material yet — pile up another week and try again.

## Day 8–14 — your first wiki page

**Feed it one piece of material**

Pick one article or paper you've read:

```
Ingest this: [link or content]
Don't just summarize it — connect it to the existing wiki.
```

The first ingest can feel flat since there's nothing existing to connect it to. That's normal.
**By the third ingest**, you start getting "oh, this connects to that" moments.

**Ask it a question**

```
Based on my vault, what have I gotten stuck on repeatedly this week?
If the answer is useful, save it as a wiki page.
```

This is the real use of this system — **the answer to a question becomes an asset in its own
right.**

## Day 14 — the first checkup

```
Lint 10_Wiki. Report only, don't edit.
```

At two weeks, the lint result is usually "you don't have enough pages yet." That's information
too.

---

## What comes after week two

| When | What you do | Prompt |
|---|---|---|
| Every Sunday | Weekly rollup | `Do this week's rollup` |
| Every two weeks | Clean up the inbox | `Triage the inbox` |
| End of month | Extract reflection patterns | `Extract recurring patterns from 03_Reflection` |
| End of month | Wiki checkup | `Lint 10_Wiki. Plan first.` |
| Anytime | Integrate material | `Ingest this: ...` |

---

## Common traps

**"I don't know what to write."**
→ Write about whatever annoyed you today. Annoyance produces patterns. In practice, most of the
material for `10_Self/` pages comes from exactly this.

**"The AI summarizes my diary in a weird way."**
→ Add a line to the behavioral rules in `CLAUDE.md`. That file exists to be rewritten.
   Example: `- Don't interpret emotions — just report facts and how often they recur.`

**"The wiki isn't growing."**
→ You're not ingesting anything. The wiki barely grows from diary entries alone. It needs
outside material coming in.

**"There are too many folders."**
→ Delete the ones you don't use. If `50_Investing/` looks like it'll stay empty forever, delete
it now. See [04. Customize](04-customize.md).

**"The example notes are annoying me."**
→ Once you've read them, delete them: `find . -name 'example-*.md' -delete`

Next → **[03. Workflows](03-workflows.md)**
