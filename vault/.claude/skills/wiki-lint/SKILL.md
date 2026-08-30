---
name: wiki-lint
description: >
  Use weekly/monthly or when the operator asks to clean up or audit the wiki. Scans
  10_Wiki/ for orphan pages, duplicates, contradictions, stale claims, missing
  metadata, and concepts/notes that should graduate into their own page, a
  project, or a public output. Proposes a plan BEFORE editing.
---

# Wiki Lint

A health audit of the synthesis layer.

When invoked, scan `10_Wiki/` (and cross-check `20_Projects/`, `80_Output/`) and report:

1. **Orphan pages** — no inbound or outbound `[[links]]`.
2. **Duplicates / near-duplicates** — candidates to merge.
3. **Contradictions** — pages that disagree on a fact or claim.
4. **Stale claims** — assertions with old `updated:` dates or overtaken by newer sources.
5. **Missing / malformed metadata** — frontmatter gaps vs the standard schema.
6. **Concepts deserving their own page** — recurring ideas buried inside other notes.
7. **Notes that should become projects** (`20_Projects/`) or **public outputs** (`80_Output/`).
8. **Missing provenance** — `type: wiki|output` pages with no `sources:` field, or an empty `sources: []` that should list real inputs. Propose backfilling from the `00_System/log.md` ingest history.
9. **Cascade-delete discipline** — when a raw source has been removed/renamed, find pages whose `sources:` still reference it and flag the now-dead reference plus any orphaned `[[links]]` for cleanup (preserve shared pages; only prune the dead entry).

**Output a prioritized plan first. Do not edit until the operator approves.** Then apply approved fixes, cross-link, and log to `00_System/log.md`.

Allowed edit paths (after approval): `10_Wiki/`, `00_System/index.md`, `00_System/log.md`.
