---
type: system
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - system
  - permissions
---
# Permission Model

> 🇺🇸 English version: [permissions.md](permissions.md)

> 이 파일이 시스템의 심장이다. AI가 무엇을 만질 수 있고 무엇을 만질 수 없는지를 정한다.
> **가장 중요한 규칙: 사람이 쓴 날것의 글은 AI가 다시 쓰지 않는다.**

## LLM-Owned

에이전트가 자유롭게 생성·편집·리팩터·연결해도 되는 곳:

- `10_Wiki/`
- `80_Output/`
- `00_System/index.md`
- `00_System/log.md`

## Human-Owned

에이전트는 읽고 요약할 수 있지만, **원문을 다시 쓰면 안 되는 곳**:

- `02_Daily/`
- `03_Reflection/`
- `01_Capture/fleeting-thoughts/`

## Project-Collaborative

에이전트가 설계 문서, 태스크 파일, 아키텍처 노트, 프로젝트 위키 페이지를 편집해도 되는 곳:

- `20_Projects/`
- `30_Career/` (단, 없는 성과를 지어내지 않는다)

삭제하면 안 되는 것:

- `raw-notes/`
- `experiments/`
- 의사결정 로그 (decision logs)

## Immutable Sources

읽기만 가능, 수정 불가:

- `40_Research/source-notes/`
- `40_Research/conversations/` — 원본 LLM 대화 로그(="광석"). 위키로 ingest만 하고 절대 고쳐 쓰지 않는다
- `50_Assets/`
- 원본 PDF, 스크린샷, 익스포트 파일

## Never Touch

명시적 지시가 없으면 건드리지 않는다:

- `.obsidian/`
- `.git/`

## 운영 원칙

사람이 쓴 노트는 날것의 인지 재료다. 원래 표현을 보존하라.
고쳐 쓰는 대신 `10_Wiki/`에 합성을 만들어라.
