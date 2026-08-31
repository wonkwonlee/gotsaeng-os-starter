# SETUP_AGENT.md — install procedure for AI agents

> 🇰🇷 한국어 버전: [SETUP_AGENT.ko.md](SETUP_AGENT.ko.md)

> **This file is written for an AI agent to read, not a human.**
> When a user points Claude Code / Codex / Gemini CLI / etc. at this repo and says
> "set this up for me," the agent reads this file and follows the procedure below.
>
> For a human installing by hand → [docs/00-zero-to-ready.md](docs/00-zero-to-ready.md) *(Korean)*

---

## ROLE

You are installing and doing initial configuration of **GotSaeng OS** (a personal LLM Wiki vault)
on the user's computer. The result is a folder Obsidian can open, containing `CLAUDE.md`
(agent instructions), `00_System/` (permissions, templates, index), and `.claude/skills/`
(6 workflows).

This repo: `https://github.com/wonkwonlee/gotsaeng-os-starter`
Raw base: `https://raw.githubusercontent.com/wonkwonlee/gotsaeng-os-starter/main/`

---

## HARD RULES (never violate these)

1. **Never overwrite or delete the user's existing files.** If the target path already contains a
   folder, stop and ask.
2. **Never pick the install location yourself.** Always confirm it with the user.
3. **Always copy hidden files (`.claude/`, `.gitkeep`) along with everything else.** Skipping them
   breaks every workflow. After copying, verify `.claude/skills/` contains exactly **6** `SKILL.md` files.
4. **Don't do everything in one shot.** Report briefly after each PHASE before moving to the next.
5. **Once installed, don't write the vault's notes for the user.** The raw material is theirs to fill in.
6. If the user already has an Obsidian vault, use MODE B (layer onto an existing vault). Don't create
   a new folder.

---

## PHASE 0 — Confirm before you start

Confirm the following with the user unless they've already answered. In a non-interactive
environment (a scheduled run, etc.), proceed with the **defaults** and state what you assumed in
the first line of your report.

| Question | Default |
|---|---|
| A. Install mode — create new (A) / layer onto an existing Obsidian vault (B) | A |
| B. Install location (e.g. `~/Documents/my-vault`) | `~/Documents/gotsaeng-os` |
| C. `10_Wiki/` subdomains — 5–7 areas of the user's life | keep the repo defaults |
| D. Note-writing language — English / Korean / bilingual | English (the vault ships English-default; see docs/04-customize for a bilingual or other-language setup) |
| E. Keep the example notes (`example-*.md`)? | keep (useful for the first two weeks) |

**When asking about C, give examples.** The defaults are `10_Self / 20_Career / 30_Technical /
40_Founder / 50_Investing / 60_Health / 90_Synthesis`; a grad student, a designer, a clinician, and
a parent each need a different set (see the alternatives in `docs/04-customize.md`).

Also **check and inform the user** of the following (this does not block the install):

- Claude Code requires a **Pro / Max / Team / Enterprise subscription**. It does not work on the
  free plan.
- Whether Obsidian is installed (`/Applications/Obsidian.app`, `%LOCALAPPDATA%\Obsidian`). If not,
  point them to <https://obsidian.md>. The install itself can proceed regardless.

---

## PHASE 1 — Fetch the repository

Fetch into a temporary location. Don't clutter the user's home directory.

```bash
# First choice
git clone --depth 1 https://github.com/wonkwonlee/gotsaeng-os-starter.git /tmp/gos-starter

# If git is missing or fails, fall back to this
curl -fsSL -o /tmp/gos.zip https://github.com/wonkwonlee/gotsaeng-os-starter/archive/refs/heads/main.zip
unzip -q /tmp/gos.zip -d /tmp && mv /tmp/gotsaeng-os-starter-main /tmp/gos-starter
```

**If there's no network access at all** (some sandboxes): fetch files one at a time from
`https://raw.githubusercontent.com/wonkwonlee/gotsaeng-os-starter/main/<path>` per the MANIFEST
below. If even that's unreachable, ask the user to download the ZIP manually and attach it, then stop.

---

## PHASE 2 — Install

### MODE A — Create a new vault

```bash
DEST="<the path confirmed in PHASE 0>"
test -e "$DEST" && { echo "already exists — needs user confirmation"; exit 1; }
cp -R /tmp/gos-starter/vault "$DEST"
```

Copy the **whole folder** with `cp -R`. Copying files one by one drops hidden files.

### MODE B — Layer onto an existing vault

Never touch the user's existing notes. Add only the following.

| Add | Target path | If it already exists |
|---|---|---|
| `CLAUDE.md` | vault root | Don't overwrite — save as `CLAUDE.gotsaeng.md` and propose a merge to the user |
| `AGENTS.md` | vault root | Same as above |
| `.claude/skills/` (6) | vault root | Skip only skills with the same name |
| `00_System/` (whole) | vault root | Add files that don't already exist, file by file |
| Empty `10_Wiki/` structure | vault root | Leave as-is if it already exists |

Then **reflect the user's actual folder structure in `CLAUDE.md`.** Rewrite the "Vault structure"
table to match their real folder names and permission tiers. Skipping this step means the agent
will later look for folders that don't exist.
Don't copy the example notes in MODE B.

---

## PHASE 3 — Customize

Apply what PHASE 0 answered. If the user took every default, skip this phase and say so.

**C. Swap domains**
Rename the `10_Wiki/` subfolders, and **update the following three files to match:**
`CLAUDE.md` (the "Vault structure" table and the `10_Wiki/` subfolder list) · `00_System/index.md`
(the Wiki section) · `00_System/permissions.md` (any line naming a path). If even one of the three
is missed, the agent ends up referencing a path that no longer exists.

**D. Language**
If the user wants a different note-writing language or a bilingual setup, edit the "Language"
section in `CLAUDE.md` to state the actual convention (e.g. "default to Korean prose in
`10_Wiki/10_Self/` and `03_Reflection/`, English elsewhere"). Templates and example notes stay in
English unless the user explicitly asks you to translate them too.

**E. Remove example notes**
```bash
find "$DEST" -name 'example-*.md' -delete
```
**Do not delete** `10_Wiki/90_Synthesis/llm-wiki-operating-model.md` — it isn't an example, it's
this system's own design document.

**Prune unused folders**
Delete only folders the user explicitly named. If you delete one, also remove the matching line
from `CLAUDE.md` and `permissions.md`. **Never delete based on a guess.**

---

## PHASE 4 — Verify (everything below must pass)

```bash
cd "$DEST"
test -f CLAUDE.md                                  # agent instructions
test -f 00_System/permissions.md                   # permission model
test -f 00_System/index.md                         # index
test -f 00_System/workflows/usage-guide.md         # human-facing usage guide
test "$(ls .claude/skills/*/SKILL.md | wc -l)" -eq 6   # 6 skills
test "$(ls 00_System/templates/*.md | wc -l)" -ge 9    # 9+ templates
```

Also confirm:

- Every folder named in `CLAUDE.md`'s "Vault structure" table **actually exists**
- Every `[[wikilink]]` target in `00_System/index.md` resolves (date placeholders in templates and
  generic terms like `[[wiki-links]]` are exceptions)
- None of the user's pre-existing files were touched by mistake (in MODE B, check `git status` or
  modification timestamps)

If anything fails, **don't report the install as done** — say exactly what failed and why.

---

## PHASE 5 — First run and handoff

1. **Run the Inspect workflow yourself once** — read `CLAUDE.md` → `permissions.md` → `index.md` in
   order and summarize the state. Edit nothing. This is the real verification of the install.
2. Append one line to `00_System/log.md`:
   `## [YYYY-MM-DD] system | vault initialized from gotsaeng-os-starter`
3. Report the following to the user.

**Report format**

```
Installed at: <path>

Configuration
- Domains: <the actual applied 10_Wiki subfolder list>
- Example notes: kept / removed
- Mode: A (new) / B (layered onto an existing vault)

Do this now
1. Obsidian → Open folder as vault → <path>
2. Settings → Community plugins → install Templater
   → Settings → Templater → Template folder location: 00_System/templates
   (optional: Dataview, Tasks)
3. First command in this folder: "Inspect the vault."

Read next: docs/02-first-week.md — how to fill an empty vault (Korean)
```

4. **Stop here.** Don't write the user's diary entries or wiki pages for them. A wiki page written
   without raw material behind it is just something you made up.

---

## MANIFEST — minimum viable set (for building this by hand, without network)

The system works with just this. Everything else is convenience.

```
CLAUDE.md                              required — permission model, workflows, frontmatter schema
AGENTS.md                              required — pointer to CLAUDE.md
00_System/permissions.md               required — permission-tier definitions
00_System/index.md                     required — content catalog (read first on every query)
00_System/log.md                       required — chronological work log
00_System/workflows/usage-guide.md     recommended — human-facing usage guide
00_System/templates/*.md               recommended — 9 templates (wiki/source/project/output/daily/weekly/monthly/reflection/conversation)
.claude/skills/{triage-inbox,ingest-source,extract-reflection,wiki-lint,daily-rollup,new-note}/SKILL.md
Empty folders: 01_Capture/ 02_Daily/{days,weeks,months} 03_Reflection/ 10_Wiki/{domains}
              20_Projects/ 30_Career/ 40_Research/ 50_Assets/ 80_Output/ 90_Archive/
```

---

## FAILURE MODES — common problems and fixes

| Symptom | Cause | Fix |
|---|---|---|
| Skill calls don't do anything | `.claude/` wasn't copied | Check with `ls -a`, then re-copy the whole folder |
| "Can't find CLAUDE.md" | Ran from above/below the vault root | Run from the vault root itself |
| Templates still show `<% %>` literally | Templater plugin isn't installed | Tell the user to install the plugin (the agent can't do this for them) |
| Fewer files than expected after `cp` | Hidden files were dropped | Use `cp -R <src> <dst>` — copy the whole folder |
| Target path already exists | Attempting a re-install | Don't overwrite — confirm with the user |
| Domains changed but references broke | Skipped syncing the 3 files in PHASE 3 | Re-check `CLAUDE.md` · `index.md` · `permissions.md` |
