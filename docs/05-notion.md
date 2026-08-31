# 05. Notion Version

> 🇰🇷 한국어 버전: [05-notion.ko.md](05-notion.ko.md)

**It works. It's just different.** Let's be honest up front about what does and doesn't carry
over.

---

## Why Notion works too

Connect a **Notion connector** to Claude and it can search your Notion workspace directly, read
pages, create new ones, and edit existing ones.
(claude.ai → Settings → Connectors → connect Notion)

So the core idea of this system — "an AI maintains my wiki" — holds up in Notion too.

## Why Obsidian is still better

| | Obsidian + Claude Code | Notion + Notion connector |
|---|---|---|
| AI's file access | Reads/writes local files directly | Goes through an API (slower, rate-limited) |
| How much it can scan at once | Grep the whole folder in one pass | A handful of pages per search-API call |
| Workflows (skills) | Files in the repo — versioned and shareable | Managed as projects/prompts in your Claude account |
| Permission model | Enforced cleanly by folder path | Per-page — relies on instructions |
| Link graph | `[[wikilinks]]` + graph view | Backlinks exist, no graph view |
| Data ownership | `.md` files on your own disk | Notion's servers (export is possible) |
| Offline | Works fully | Limited |
| Cost | Obsidian free + Claude subscription | Notion plan + Claude subscription |
| Mobile capture | Works, but clunky | **Much better** |
| Collaboration/sharing | Weak | **Strong** |

**One-line summary:** Notion is strong at *capture and sharing*; Obsidian is strong at *the AI
doing bulk organizing.* This system's value is concentrated in the latter.

## So, which do we recommend

- **Working solo, want deep accumulation** → Obsidian
- **Everything's already in Notion** → Start with Notion. The cost of migrating beats the cost of
  not starting
- **Need to share with a team/family** → Notion
- **A terminal scares you** → Notion, or Obsidian + the Claude desktop app
  ([doc 01](01-setup-obsidian.md), Path B)

> Markdown can leave for anywhere. Obsidian → Notion is an easy move; the reverse is messy.
> When in doubt, starting in Obsidian keeps your options open longer.

---

## Setting up the Notion version

Everything you need is in the **[`notion/`](../notion/) folder.**

1. Import the Markdown files in **[`notion/notion-import/`](../notion/notion-import/)** into
   Notion with **Import → Markdown**. This builds the page structure.
2. Put the **operating instructions page** (`00-operating-instructions`) at the top level of your
   workspace. This is the Notion equivalent of the Obsidian version's `CLAUDE.md`.
3. Connect the Notion connector to Claude.
4. Open every conversation with:

   ```
   First read the "GotSaeng OS / Operating Instructions" page in Notion, and work by the rules
   there.
   ```

   If you use Claude Projects (or project instructions), put this line in the project
   instructions once and you won't need to type it every time — similar to how `CLAUDE.md` gets
   read automatically in the Obsidian version.

5. Copy workflow prompts from **[`notion/prompt-pack.md`](../notion/prompt-pack.md)**.

## What to watch for in the Notion version

**Database properties = frontmatter.** Move Obsidian's YAML fields over to Notion database
properties so the AI can filter by status, domain, or source. Skip this and you just end up with
a pile of pages.
The schema is in `notion/notion-import/03-database-schema.md`.

**"Don't touch the original" is enforced only by instruction.** Notion has nothing like folder
permissions, so the diary and reflection databases need a convention: prefix page titles with
`[RAW]` and put "never edit any page whose title starts with `[RAW]`" in your instructions. Loose,
but far better than nothing.

**Ask for less at a time.** Because everything goes through the API, something like "lint the
whole wiki" doesn't work well. Narrow the scope — "just check the seed-status pages in this
database" instead.

Next → **[06. FAQ](06-faq.md)**
