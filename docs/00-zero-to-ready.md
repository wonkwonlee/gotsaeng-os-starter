# 00. Starting from Absolute Zero

> 🇰🇷 한국어 버전: [00-zero-to-ready.ko.md](00-zero-to-ready.ko.md)

**Who this is for:** you've never opened a terminal, don't know what git is, and have never
installed anything resembling a dev environment.

Just follow this doc. **You won't type a single command.**
All you need is a computer, an internet connection, and 40 minutes.

> Comfortable with a terminal and git? Skip this doc → go to **[01. Setup](01-setup-obsidian.md)**.
>
> **Is there an "AI does it all for me" shortcut?** Yes. But for the AI to work on your files, the
> Claude desktop app has to be installed first — chicken and egg.
> So **do Steps 1, 2, and 6 first**, then hand Steps 3–5 to the AI. See the
> [shortcut](#shortcut-hand-the-rest-to-an-ai) below.

---

## Checklist — what you need

Before you start, here's everything you need and what it costs.

| | What | Cost | Required? |
|---|---|---|---|
| 1 | **Obsidian** — the app you write and read notes in | Free for personal use | Required |
| 2 | **Claude paid subscription** — Pro or higher | Paid (~$20/mo for Pro) | Required |
| 3 | **Claude desktop app** — where the AI works on your folder | The app itself is free | Required |
| 4 | (Windows only) **Git for Windows** | Free | Required on Windows |
| 5 | 3 Obsidian plugins | Free | Recommended |
| 6 | Sync (Obsidian Sync / iCloud / Dropbox) | Optional | Optional |

> ⚠️ **The free Claude plan won't work.** The feature that lets the AI read and edit files in your
> folder directly (Claude Code) is only included in Pro / Max / Team / Enterprise subscriptions.
> That feature is this entire system, so on the free plan you'd end up with an empty folder
> structure and nothing actually happening.
>
> **Decide this before you install anything.** Finding out later just wastes your time.

If you'd rather get a feel for this without installing or paying for anything yet, read
[06. FAQ](06-faq.md) and [02. The first two weeks](02-first-week.md) first. They'll give you a
picture of what this system actually does.

---

## Step 1. Create a Claude account and subscribe (10 min)

1. Go to <https://claude.ai> → create an account (you can sign up with a Google account)
2. Bottom-left profile → **Settings → Plans** (or <https://claude.com/pricing>)
3. Choose **Pro** or higher and pay

The cheapest paid plan (Pro) is plenty for organizing personal notes.
If you use it heavily and hit a limit, upgrade then.

---

## Step 2. Install Obsidian (5 min)

<https://obsidian.md> → **Download** button → you'll get the installer for your OS.

**macOS**
Double-click the downloaded `.dmg` file → when the window opens, **drag the Obsidian icon into the
Applications folder**. The first time you launch it, if you see a warning about an app downloaded
from the internet, click **Open**.

**Windows**
Double-click the downloaded `.exe` file → Next → Next → Install.
If you see "Windows protected your PC," click **More info → Run anyway**.

Just install it and close it for now — you don't have a folder to open yet.

> Obsidian is **an app that opens a single folder as a whole notebook.** No server, no account.
> It's files on your own computer, and they stay there even if you delete the app. That's the
> premise this whole system rests on.

---

## Step 3. Download the starter kit (5 min)

No git needed — just your browser.

1. Go to <https://github.com/wonkwonlee/gotsaeng-os-starter>
2. Click the green **Code** button → **Download ZIP**
3. Unzip the downloaded file
   - macOS: double-click it and a folder appears in the same location
   - Windows: right-click → **Extract All**

You'll get a folder like `gotsaeng-os-starter-main`. Inside it is a **`vault`** folder.
**That one `vault` folder is your notebook.**

4. **Move it somewhere and rename it.**
   - Suggested location: your `Documents` folder
   - Suggested name: `my-vault`, `my-notes`, whatever you like

> **Move the whole folder.** Don't open it, select the files inside, and copy those —
> that skips hidden folders like `.claude` (anything starting with a dot), and without it the
> workflows won't work. Drag the folder icon itself so everything inside comes with it.

Keep the rest of the unzipped folder around (the original, with `docs`, `notion`, etc. in it) —
don't delete it. That's where the documentation lives.

---

## Step 4. Open the vault in Obsidian (2 min)

1. Launch Obsidian
2. Click **Open folder as vault**
3. Select the folder you moved in Step 3
4. If a "Trust author and enable plugins?" dialog appears → **Trust author and enable plugins**

If you see `00_System`, `01_Capture`, `02_Daily`, … folders on the left, you're set.

**One thing worth opening right away:** `10_Wiki/90_Synthesis/llm-wiki-operating-model.md`.
It explains why the system is shaped this way, and doubles as a sample of a well-written note.

---

## Step 5. (Windows only) Install Git for Windows (5 min)

On Windows, Claude needs Git installed to work with a local folder.
**Mac users, skip this step** — it's already there on most Macs.

<https://git-scm.com/downloads/win> → run the downloaded file → **click Next through every default
option** → Install.

You don't need to know what it does. Just get it installed.

---

## Step 6. Install the Claude desktop app and connect the folder (10 min)

This is the important part.

1. Download and install the desktop app from <https://claude.ai/download>
   (same as Step 2 — drag to Applications on macOS, Next through the installer on Windows)
2. Launch the app and **log in** with the account you made in Step 1
3. Click the **Code** tab at the top center
   - If an "upgrade" prompt appears here → you don't have a paid subscription yet. Go back to Step 1
4. Choose **Local** as the environment
5. **Select folder** → pick the notebook folder you opened in Step 4
6. Leave the model on its default

> The desktop app already has Claude Code built in.
> **No Node.js, no separate CLI install needed.**

---

## Shortcut — hand the rest to an AI

If you've finished Step 6 (i.e. the Claude desktop app can open a folder), you can skip doing
Steps 3–5 by hand and let the AI do them instead. Paste this into the input box:

```
Read SETUP_AGENT.md at https://github.com/wonkwonlee/gotsaeng-os-starter
and set up GotSaeng OS on my computer following that procedure.
Ask me first where to install it and what life domains I want.
```

The AI fetches the repo, asks where to install it and which domains to use, creates the folder,
verifies nothing is missing, and tells you what to do next.

> You still need to give Claude one folder to open. Pick your `Documents` folder and it'll create
> the vault inside it.

If it doesn't go smoothly, just do Steps 3 through 5 by hand. It only takes 10 minutes.

---

## Step 7. The first command (1 min)

Type this into the input box.

```
Inspect the vault. Report the current state.
```

Claude reads `CLAUDE.md` → `permissions.md` → `index.md`, in that order, and reports back.
**It changes nothing.**

If that comes back cleanly, **the install is done.**

Then one more:

```
Create today's daily note.
```

If a note with today's date shows up under `02_Daily/days/` and appears right away in the
Obsidian window, you're all set.

---

## Step 8. Obsidian plugins (5 min, recommended)

Everything works without them. They just make life easier.

Obsidian → bottom-left **Settings (⚙️) → Community plugins → Browse** → search by name →
Install → Enable

| Plugin | Why you need it |
|---|---|
| **Templater** | Turns `<% tp.date.now() %>` in templates into an actual date. Effectively required |
| **Dataview** | Auto-fills the tables in dashboards and weekly reviews |
| **Tasks** | Collects everything tagged `#task` into one place |

**Templater needs one more setting.**
Settings → Templater → set *Template folder location* to `00_System/templates`.

---

## What's next

→ Head to **[02. The first two weeks](02-first-week.md)**. It covers what to actually write in
front of an empty notebook.

Most people stall out right here — the structure is all there, but nothing to fill it with.
Doc 02 deals with exactly that problem.

---

## If something goes wrong

| Symptom | Fix |
|---|---|
| The Code tab tells you to upgrade | No paid subscription yet → Step 1 |
| The Local session won't open on Windows | Git for Windows isn't installed → Step 5 |
| Claude says it can't find CLAUDE.md | You probably selected the wrong folder — select the `vault` folder **itself**, not something inside it |
| Workflows (like "triage the inbox") don't fire | The hidden `.claude` folder didn't get copied — see the warning in Step 3. Unzip again and move the whole folder |
| Notes still show `<% tp.date... %>` literally | Templater isn't installed → Step 8 |
| Tables show up empty | Dataview isn't installed, or there just aren't any notes yet — both normal |
| The app won't reply in your language | Claude replies in whatever language you write to it in — unrelated to the app's UI language |

If you're still stuck, just ask Claude directly. Copy whatever error message is on screen and
paste it in. That's the fastest way to use this tool.
