# 06. FAQ

> 🇰🇷 한국어 버전: [06-faq.ko.md](06-faq.ko.md)

### How is this different from RAG?

RAG re-derives an answer from the source every time you ask. **Nothing accumulates.**
Use it for six months and it's still exactly where it started.

This system integrates incoming material **into existing wiki pages** as it arrives.
Concepts get updated, pages get cross-linked, contradictions get flagged.
By the time you ask a question, the organizing is already done.

Think of RAG as re-finding the book in the library every time; this is taking notes.

---

### Why not just use the AI's memory feature instead of this?

You can — they work well together. But they're different things.

AI memory is **the AI remembering you** — opaque, locked inside that one service, not something
you can edit directly.
This system is **you owning the knowledge** — Markdown files you can open, edit, move, and hand
off to a different AI entirely.

---

### What about privacy? My diary is going to the AI.

Correct. To be blunt: **whatever the AI reads passes through that AI company's servers.**
Go in knowing your diary, reflections, and financial notes are part of that.

Ways to reduce the exposure:

- Keep anything genuinely sensitive in a **separate vault.** Access-restriction instructions are
  a promise, not a sandbox.
- Add folders to "Never touch" in `CLAUDE.md` (a loose first line of defense).
- Attach an agent running a local model (Ollama, etc.). Lower quality, but nothing leaves your
  machine.
- Don't push the vault to a public git repository. (This is the most common accident.)

---

### How much does this cost?

- **Obsidian** — free for personal use
- **Claude Code** — needs a Pro / Max / Team / Enterprise subscription. Not on the free plan
- **Obsidian Sync** — optional. iCloud or Dropbox work as a substitute
- **This kit** — free (MIT)

---

### How many notes before this becomes useful?

Rule of thumb: around **15 diary entries plus 5 ingested pieces of material** is where you
start getting "wait, this connects to that" moments. Roughly 3–4 weeks. Before that it's mostly
flat — that's normal, push through it.

---

### Why do folder names start with numbers?

Two things:

1. It sorts the sidebar in **raw → synthesis → output** order. The data flow becomes visible.
2. The AI can guess a permission tier from the path alone (`03_` is human-owned, `10_` is
   AI-owned).

---

### I'm worried the AI will rewrite my diary.

That's exactly what `permissions.md` is for. `02_Daily/` and `03_Reflection/` are declared
**Human-Owned**, it's spelled out in `CLAUDE.md`'s behavioral rules, and skill files have
`NEVER edit anything under 03_Reflection/` baked in. Three layers.

Still worried? Start every month with: **"Report only, don't edit anything."**

---

### Does this work with AI other than Claude?

Yes. `AGENTS.md` is set up to point to `CLAUDE.md`, so tools like Codex, Gemini CLI, and Cursor
that read `AGENTS.md` mostly work.
`.claude/skills/` is Claude Code's own format, but the content is just procedure documents, so
telling another tool "read this file and follow it" gets you most of the way there too.

---

### I already have hundreds of notes. Can I migrate them?

Don't — **not all at once.**

1. Start with an empty vault and live in it for two weeks first.
2. Once the workflows feel natural, dump your existing notes into `01_Capture/inbox/` wholesale.
3. Process them in batches: `Triage the inbox, 100 at a time.`

Dump everything in at once and the AI misclassifies things faster than you can fix them, and
you'll burn out correcting it.

---

### How much time does this take daily?

- Diary: **3 minutes a day** (three lines)
- Weekly rollup: **15 minutes on Sunday**
- Monthly checkup: **one hour a month**

If you're spending more than that, the system is running you. Cut back.

---

### The wiki isn't growing.

Almost always because **you're not ingesting anything.** The wiki barely grows from diary
entries alone. Articles you read, papers, video summaries, a good conversation with an AI —
outside material has to come in for it to grow.

Feed it just one thing a week and that's 50 a year.

---

### Can I modify this kit?

You should. It's MIT licensed.
**If it looks exactly like the original six months from now, something went wrong.**
[04. Customize](04-customize.md) is the whole story on that.
