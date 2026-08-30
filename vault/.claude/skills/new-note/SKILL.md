---
name: new-note
description: >
  Use when the operator wants to create a new note (wiki page, source, project, output,
  reflection stub, daily) with correct YAML frontmatter. Picks the right template
  from 00_System/templates/, fills frontmatter per the vault schema, and files it
  in the correct folder.
---

# New Note

Scaffold a correctly-structured note.

When invoked:

1. **Determine the note type** from the operator's request: `wiki`, `source`, `project`, `output`, `reflection`, `daily`, `weekly`, `monthly`.
2. **Load the matching template** from `00_System/templates/` (`wiki.md`, `source.md`, `project.md`, `output.md`, `reflection.md`, `daily.md`, `weekly.md`, `monthly.md`).
3. **Fill frontmatter** per the vault schema:
   - `type`, `status`, `domain`/`subdomain`, `created`/`updated` (today: ask if unknown), `llm_access`, `privacy`, `tags`.
   - For `wiki`/`output` notes, initialize `sources: []` (populate it if the note is created from a known source — add that source's path).
   - Use the correct `llm_access`: `owned` for wiki/output, `read_only` for reflection/daily, `collaborative` for project, `immutable` for source.
4. **File it** in the correct folder (e.g. wiki → `10_Wiki/<subdomain>/`, source → `40_Research/`, project → `20_Projects/`, output → `80_Output/`).
5. **Cross-link** to related existing pages with `[[wiki-links]]`.
6. For a **reflection** note, create only an empty stub with frontmatter — never author reflection content for the operator.

If creating a wiki/output page, update `00_System/index.md` and log to `00_System/log.md`.
