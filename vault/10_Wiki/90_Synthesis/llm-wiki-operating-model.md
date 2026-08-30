---
type: wiki
status: active
domain: system
subdomain: methodology
aliases:
  - LLM Wiki 운영 모델
created: 1970-01-01
updated: 1970-01-01
llm_access: owned
privacy: internal
sources:
  - "CLAUDE.md"
  - "00_System/workflows/usage-guide.md"
tags:
  - wiki
  - synthesis
  - methodology
  - llm-wiki
---

# LLM Wiki 운영 모델 — 이 시스템이 왜 이렇게 생겼나

> 이 페이지는 **예시이자 문서**다. 지우지 말고 읽어라. 그리고 이게 "잘 쓰인 위키 페이지"의
> 생김새이기도 하다 — 요약이 아니라 합성이고, 출처가 붙어 있고, 열린 질문이 남아 있다.

## 핵심 명제

이건 **RAG가 아니다.**

RAG는 질문할 때마다 원본 청크에서 지식을 다시 끌어내고, 아무것도 축적하지 않는다.
매번 처음부터 시작한다.

LLM Wiki 패턴은 대신 **지식을 한 번 컴파일해서 계속 최신 상태로 유지한다.**
자료가 들어오면 에이전트가 그것을 읽고 지속되는 마크다운 위키에 *통합*한다 —
개념 페이지를 갱신하고, 합성을 수정하고, 모순을 표시한다.

위키는 **복리로 쌓이는 자산**이다. 당신이 질문을 던지기 *전에* 이미 상호참조와 모순이 정리되어 있다.

> 기본 원칙 ([[CLAUDE]]와 동일): **요약만 하지 말고, 통합하라.**

멘탈 모델: **Obsidian은 IDE · LLM은 프로그래머 · 위키는 코드베이스.**
확장하면: *원본 노트는 광석 · 위키 페이지는 합금 · 프로젝트는 기계 · 아웃풋은 세상에 나가는 것.*

## 세 개의 층

| 층 | 이 vault에서의 위치 |
|---|---|
| **원본 소스** (불변, 진실의 출처) | `40_Research/`, `50_Assets/`, `01_Capture/`, `02_Daily/`, `03_Reflection/` |
| **위키** (LLM 소유 합성) | `10_Wiki/` (+ 공개 아티팩트는 `80_Output/`) |
| **스키마** (LLM을 규율하는 설정) | [[CLAUDE]] + [[00_System/permissions\|permissions.md]] |

세 번째 층이 핵심이다. 스키마 파일이 LLM을 **일반 챗봇이 아니라 규율 있는 위키 관리자**로 만든다.
운영자와 LLM이 이 파일을 함께 진화시킨다.

## 세 가지 연산 → 여덟 개의 워크플로우

패턴 자체는 세 연산만 정의한다: Ingest / Query / Lint. 이 시스템은 그걸 8개의 이름 붙은
워크플로우로 펼쳐놓고, 사람이 읽는 [[00_System/workflows/usage-guide|사용설명서]]에 정리한다.

| 패턴의 연산 | 이 시스템의 워크플로우 |
|---|---|
| **Ingest** | Ingest, Triage, Synthesize, Reflection Extraction |
| **Query** | Answer a Query (→ 좋은 답은 페이지로 되돌려 저장) |
| **Lint** | Wiki Lint |
| (운영) | Inspect, Project Update |

가장 중요한 함의: **좋은 질의 응답은 위키에 페이지로 다시 저장된다.**
그래야 탐색도 ingest한 자료처럼 복리로 쌓인다.

## Index와 Log — 두 개의 항해 파일

- **[[00_System/index|index.md]]** — *내용 중심* 카탈로그. 모든 페이지를 링크와 한 줄 요약으로.
  모든 질의에서 가장 먼저 읽는다. 임베딩 기반 검색 없이도 수백 페이지까지 버틴다.
- **[[00_System/log|log.md]]** — *시간순*, append-only 기록. 접두어를 고정하면 grep이 된다:
  `grep "^## \[" log.md | tail -5`

## 역할 분담

사람은 소스를 고르고, 분석을 지시하고, 좋은 질문을 하고, 그게 무슨 의미인지 **결정한다.**
LLM은 **나머지 전부** — 상호참조, 요약, 수십 페이지에 걸친 일관성 유지 같은,
사람이 위키를 결국 포기하게 만드는 그 관리 비용을 맡는다.

유지 비용이 0에 가까워지므로, 위키가 실제로 유지된다.

계보: Vannevar Bush의 **Memex** (1945). Bush가 풀지 못한 부분이 바로 *누가 유지보수를 하느냐*였다.
LLM이 그 자리를 채운다.

## 왜 폴더를 숫자로 시작하나

`00_` `01_` `10_` … 접두어는 두 가지를 한다:

1. 사이드바에서 **원본 → 합성 → 산출물** 순서로 정렬된다. 데이터 흐름이 눈에 보인다.
2. 에이전트가 경로만 보고 권한 등급을 짐작할 수 있다 (`03_`은 사람 소유, `10_`은 LLM 소유).

## Open Questions

- [ ] 페이지가 100개를 넘으면 `index.md`만으로 충분한가? 그 시점에 로컬 검색 도구(BM25 + 벡터)를 붙일지 결정.
- [ ] 오래된 주장을 어떻게 폐기(supersede)할 것인가 — 지금은 `status` + `updated` 필드가 거친 대용품이다.
- [ ] `10_Wiki/00_Dashboard/`에 Dataview 기반 자동 대시보드를 어디까지 만들지.

## Links

- [[CLAUDE]] · [[00_System/permissions]] · [[00_System/workflows/usage-guide]]
