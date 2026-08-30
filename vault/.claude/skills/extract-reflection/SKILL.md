---
name: extract-reflection
description: >
  Use when the operator adds or updates a note in 03_Reflection/ and wants recurring
  patterns pulled into the self-knowledge wiki. Reads reflection notes READ-ONLY,
  extracts repeated themes/decision patterns/identity fragments into 10_Wiki/10_Self/,
  and never rewrites or psychologizes the original text.
---

# Extract Reflection Patterns

Reflection notes are the most protected material in the vault.

When invoked:

1. **Read** the target note(s) in `03_Reflection/` — **read-only, never edit them.**
2. **Extract carefully.** Identify *repeated* patterns across notes: recurring themes, decision patterns, identity fragments, emotional cycles, values. Quote evidence; separate fact from interpretation.
3. **Do not overpsychologize.** Preserve uncertainty — mark tentative reads as tentative.
4. **Write synthesis** only into `10_Wiki/10_Self/`:
   - `recurring-themes.md`
   - `decision-patterns.md`
   - `founder-identity.md`
   - `emotional-cycles.md`
   - `motivation-map.md`
   Update the existing page if one fits; create from `templates/wiki.md` otherwise.
5. **Cross-link** with `[[wiki-links]]` and cite which reflection note each pattern came from.
6. **Append** an entry to `00_System/log.md`.

Allowed edit paths: `10_Wiki/10_Self/`, `00_System/index.md`, `00_System/log.md`.
NEVER edit anything under `03_Reflection/`.
