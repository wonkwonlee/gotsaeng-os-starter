# AGENTS.md

> 🇰🇷 한국어 버전: [AGENTS.ko.md](AGENTS.ko.md)

This repo is the **GotSaeng OS starter kit** — an Obsidian-based personal LLM Wiki vault template.

## What the agent does here

When a user points you at this repo and says "set this up,"
read **[`SETUP_AGENT.md`](SETUP_AGENT.md)** and follow that procedure exactly.
Confirm install location, domains, and language first, and never overwrite the user's existing files.

## When editing this repo itself

- `vault/CLAUDE.md` is the **instruction file for the vault that gets installed** — it is not this
  repo's own instructions. Don't confuse the two.
- If you change the folder structure inside `vault/`, update `vault/CLAUDE.md`,
  `vault/00_System/index.md`, `vault/00_System/permissions.md`, and the MANIFEST in
  `SETUP_AGENT.md` **together**.
- Docs under `docs/` are numbered and link to each other. Adding or removing one means updating the
  doc tables in **both** `README.md` (English, default) and `README.ko.md` (Korean), plus each
  doc's "Next →" link.
- **Every paired file in this repo now follows the same convention: English is the default
  (`X.md`), Korean is the sibling (`X.ko.md`).** This applies to `README`, `AGENTS`, `SETUP_AGENT`,
  and everything under `vault/` (`CLAUDE.md`, `permissions.md`, `index.md`, the 9 templates,
  `workflows/usage-guide.md`, `EXAMPLES.md`) and `docs/00`–`06`. Each pair carries a
  language-switch line right under its title. **Exceptions:**
  - `.claude/skills/*/SKILL.md` **must stay named exactly `SKILL.md`** — that's the only filename
    Claude Code loads as a skill. The functional file is English; a `SKILL.ko.md` sibling exists
    only as a human-readable reference and is never read by the agent. Say so explicitly at the top
    of every `SKILL.ko.md`.
  - Templates under `00_System/templates/` don't carry a switch line in the body — that text would
    get copied into every real note created from them. The pairing is filename-only
    (`wiki.md` / `wiki.ko.md`).
  - `notion/` and the example notes (`example-*.md`, the dashboard, the project backlog) are not
    yet bilingual. Don't assume they are.
- Example notes use an `example-` prefix. That's what the bulk-delete script keys off of.
  `vault/10_Wiki/90_Synthesis/llm-wiki-operating-model.md` is the one intentional exception.
- Never include personally identifying information. Examples must be fictional or anonymized.
