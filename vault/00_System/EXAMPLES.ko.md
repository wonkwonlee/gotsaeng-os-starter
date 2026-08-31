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

# 예시 노트 목록

> 🇺🇸 English version: [EXAMPLES.md](EXAMPLES.md)

스타터 킷에는 "잘 채워진 vault는 이렇게 생겼다"를 보여주기 위한 예시 노트가 들어 있다.
가상의 인물 기준으로 쓰였거나, 실제 vault에서 개인 정보를 걷어낸 것이다.

| 파일 | 무엇을 보여주나 |
|---|---|
| `10_Wiki/90_Synthesis/llm-wiki-operating-model.md` | **지우지 말 것.** 이 시스템의 설계 근거이자, 잘 쓰인 위키 페이지의 표본 |
| `10_Wiki/30_Technical/example-verified-vs-shipped.md` | 여러 프로젝트의 관찰이 하나의 위키 페이지로 합성된 모습 |
| `10_Wiki/10_Self/example-recurring-themes.md` | `extract-reflection`이 회고에서 뽑아낸 자기 지식 페이지 |
| `02_Daily/days/example-2026-03-14.md` | 일기는 이 정도로 대충 써도 된다 |
| `03_Reflection/raw-fragments/example-fragment.md` | 회고 노트의 결 (AI가 원문을 건드리지 않는 자료) |
| `40_Research/source-notes/example-source-note.md` | `ingest-source`에 들어가는 불변 원본 |

## 전부 지우기

첫 주를 예시와 함께 지낸 뒤, 자기 노트가 쌓이기 시작하면 한 번에 정리한다:

```bash
find . -name 'example-*.md' -delete
```

`llm-wiki-operating-model.md`는 `example-` 접두어가 없으므로 살아남는다 — 의도된 것이다.
