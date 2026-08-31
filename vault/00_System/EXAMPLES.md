---
type: system
status: active
domain: system
llm_access: owned
privacy: internal
tags:
  - system
  - example
---

# Example Notes

> 🇰🇷 한국어 버전: [EXAMPLES.ko.md](EXAMPLES.ko.md)

The starter kit ships with example notes to show what "a well-populated vault" actually
looks like. They're either written for a fictional person or have had personal details
stripped from a real vault.

| File | What it shows |
|---|---|
| `10_Wiki/90_Synthesis/llm-wiki-operating-model.md` | **Don't delete this one.** The design rationale behind the whole system, and a model of a well-written wiki page |
| `10_Wiki/30_Technical/example-verified-vs-shipped.md` | Observations from several projects synthesized into one wiki page |
| `10_Wiki/10_Self/example-recurring-themes.md` | A self-knowledge page `extract-reflection` pulled out of reflections |
| `02_Daily/days/example-2026-03-14.md` | How rough a daily note is allowed to be |
| `03_Reflection/raw-fragments/example-fragment.md` | The texture of a reflection note (material the AI never touches) |
| `40_Research/source-notes/example-source-note.md` | An immutable source, the kind that feeds `ingest-source` |

## Delete them all

Once you've lived with the examples for a week and your own notes start piling up, clear them out in one shot:

```bash
find . -name 'example-*.md' -delete
```

`llm-wiki-operating-model.md` has no `example-` prefix, so it survives — that's intentional.
