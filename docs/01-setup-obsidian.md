# 01. Setup — Obsidian + AI Agent

> 🇰🇷 한국어 버전: [01-setup-obsidian.ko.md](01-setup-obsidian.ko.md)

Goal: get `Inspect the vault` working on your own computer within **30 minutes**.

> **There are two shortcuts.**
> - You have zero dev environment (never used a terminal or git) →
>   **[00. Starting from Absolute Zero](00-zero-to-ready.md)**
> - You want to hand the whole thing to an AI → [`SETUP_AGENT.md`](../SETUP_AGENT.md) at the
>   repo root. Tell Claude Code or Codex "read this repo's SETUP_AGENT.md and set it up" and
>   you're done.
>
> This doc covers **installing it yourself, from a terminal.**

---

## Step 1. Install Obsidian (5 min)

Download and install it from [obsidian.md](https://obsidian.md). It's free.

Obsidian **opens a single folder as a vault.** No database, no server.
Just Markdown files on your disk — that's the premise this whole system rests on.

## Step 2. Get the starter kit and create your vault (5 min)

```bash
git clone https://github.com/wonkwonlee/gotsaeng-os-starter.git
cp -R gotsaeng-os-starter/vault ~/Documents/my-vault
```

No git? Grab **Code → Download ZIP** from the GitHub page, unzip it, and copy the `vault` folder
inside it wherever you want. Rename the folder however you like.

Open Obsidian → **Open folder as vault** → select the folder you just made.

> ⚠️ Inside the `vault` folder is a hidden folder starting with a dot, `.claude/` — that's where
> the workflows live. **Copying the folder icon itself** (`cp -R`, or dragging the folder in
> Finder) brings everything along. Opening the folder and selecting its contents with `Cmd+A` to
> copy leaves hidden files out — that's the only case to watch for.
> Run `ls -a` after copying to confirm `.claude` made it over.

## Step 3. Attach an AI agent (10 min)

Three paths. Pick based on how comfortable you are with a terminal.

### Path A — Claude Code (terminal, most powerful)

Requires a Claude **Pro / Max / Team / Enterprise** subscription. Not included in the free plan.

**macOS / Linux / WSL**

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

**Windows PowerShell**

```powershell
irm https://claude.ai/install.ps1 | iex
```

**If you use Homebrew**

```bash
brew install --cask claude-code
```

Confirm it installed:

```bash
claude --version   # success looks like "2.x.x (Claude Code)"
```

Then run it from the vault folder:

```bash
cd ~/Documents/my-vault
claude
```

On first run, a browser opens and asks you to log in.
If something's off, `claude doctor` will tell you what.

Latest install instructions: <https://code.claude.com/docs/en/setup>

### Path B — Claude desktop app (no terminal)

If a terminal feels intimidating, install the [Claude desktop app](https://claude.ai/download)
and **connect the vault folder (Add folder)** from inside the app.
The desktop app **already has Claude Code built in** — no Node.js, no separate CLI install.
It's the same engine as the CLI and shares its config, so `CLAUDE.md` and the workflows in
`.claude/skills/` work exactly the same.

**This is the easiest path to recommend to someone else.** They never type a single command.
For the detailed steps → [00. Starting from Absolute Zero](00-zero-to-ready.md), Step 6.

> Using a local folder session on Windows needs [Git for Windows](https://git-scm.com/downloads/win)
> installed. Most Macs already have the equivalent.

### Path C — Other agents (Codex, Gemini CLI, Cursor, etc.)

`AGENTS.md` is set up to point to `CLAUDE.md`. Most CLI agents read this file.
The skills (`.claude/skills/`) are Claude Code's own format, but they're really just procedure
documents, so telling another agent "read this file and follow it" mostly works too.

## Step 4. The first command (1 min)

```
Inspect the vault. Report the current state.
```

The AI reads `CLAUDE.md` → `permissions.md` → `index.md` and reports back.
**It edits nothing.** If something looks off here, go back to Step 3.

---

## Optional — Obsidian plugins

Everything works without them, but they make life easier.

| Plugin | Why | Required? |
|---|---|---|
| **Templater** | Turns `<% tp.date.now() %>` in templates into a real date | Effectively required |
| **Dataview** | Fills in the automatic tables in dashboards and weekly reviews | Recommended |
| **Tasks** | Collects everything tagged `#task` into one place | Recommended |
| **Calendar** | Click into daily notes from a calendar view | Nice to have |
| **Web Clipper** (browser extension) | Saves web articles straight into `01_Capture/web-clips/` | Recommended |

Install: Obsidian Settings → Community plugins → Browse.

**Templater setting:** set Template folder location to `00_System/templates`.

---

## Optional — Sync

`CLAUDE.md` assumes **Obsidian Sync** by default (paid, a few dollars a month, includes version
history).

To go free:

- Put the vault folder inside **iCloud / Dropbox / Google Drive**. You'll get the occasional
  conflict file.
- **Git** — safest if you're a developer. You'll need to rewrite `CLAUDE.md`'s "Change safety"
  section to say "this vault is under git," so the AI actually makes commits. Keep in mind large
  PDFs piling up in `50_Assets/` will make the repository heavy.

**Careful:** whichever you pick, this folder holds your personal diary and reflections.
Don't push it to a public repository.

---

## If something's not working

| Symptom | Check |
|---|---|
| `claude: command not found` | Open a fresh terminal window. Still stuck? Run `claude doctor` |
| The AI doesn't seem to read CLAUDE.md | Confirm you ran `claude` from the vault **root** |
| Skills never fire | Check that `.claude/skills/` actually got copied (`ls -a`) |
| Templates still show `<% %>` literally | Templater plugin isn't installed |
| Dataview tables are empty | Dataview plugin isn't installed, or that folder just has no notes yet |

Next → **[02. The first two weeks](02-first-week.md)**
