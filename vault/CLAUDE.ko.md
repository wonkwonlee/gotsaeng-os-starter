---
type: system
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - system
  - instructions
---
# CLAUDE.md

> 🇺🇸 English version: [CLAUDE.md](CLAUDE.md)

이 파일은 이 vault에서 작업하는 AI 에이전트(Claude Code / Codex / Gemini CLI 등)에게 주는
**권한과 절차의 최종 기준**이다. 에이전트는 어떤 작업이든 시작하기 전에 이 파일을 먼저 읽는다.

> **처음 쓰는 사람에게:** 이 파일과 `00_System/permissions.md` 두 개가 시스템의 전부다.
> 폴더 구조는 거들 뿐이고, 이 두 파일이 "AI를 잡담 상대가 아니라 규율 있는 위키 관리자로" 만든다.
> `docs/04-customize.md`를 보고 자기 도메인에 맞게 고쳐 쓸 것.

## 이 vault가 무엇인가

이것은 개인용 **복리(compounding) 지식 베이스**다. 소프트웨어 프로젝트가 아니다 —
빌드도, 테스트도, 배포도 없다. 여기서 "개발"은 전부 마크다운 노트를 만들고, 고치고, 연결하는 일이다.

**지식 코드베이스**처럼 다뤄라.

- **Obsidian** = 편집기(IDE)
- **AI 에이전트** = 지식 관리자이자 리팩터링 도구
- **당신(운영자)** = 최종 의사결정자

## 핵심 개념: LLM Wiki

이 vault는 전통적인 RAG처럼 동작하지 **않는다**. RAG는 질문할 때마다 원본 청크에서 지식을
다시 끌어내고, 아무것도 축적하지 않는다.

LLM Wiki는 대신 **지식을 한 번 컴파일해서 계속 최신 상태로 유지한다.** 새 자료가 들어오면
에이전트가 그것을 읽고, 기존 위키 페이지에 **통합**한다 — 개념 페이지를 갱신하고, 관련 페이지를
연결하고, 모순되는 주장을 표시한다.

> **기본 원칙: 요약만 하지 말고, 통합하라. (Do not summarize only. Integrate.)**

멘탈 모델:

> 원본 노트는 광석(ore) · 위키 페이지는 합금(alloy) · 프로젝트는 기계(machinery) · 아웃풋은 세상에 나가는 것.

## Vault 구조

| 폴더 | 목적 | 에이전트 권한 |
|---|---|---|
| `00_System/` | 인덱스, 로그, 권한, 템플릿, 워크플로우 | Owned (index/log만) |
| `01_Capture/` | 빠른 캡처: inbox, 스치는 생각, 웹클립 | Read-only (분류/추출만) |
| `02_Daily/` | 일간·주간·월간 운영 로그 | Read-only (사람 소유) |
| `03_Reflection/` | 에세이, 정체성, 의사결정, 철학 | Read-only (사람 소유) |
| `10_Wiki/` | **에이전트 합성 레이어 — 지속되는 지식** | Owned |
| `20_Projects/` | 진행 중인 프로젝트 작업 공간 | Collaborative |
| `30_Career/` | 이력서, 지원 현황, 목표 회사, 면접 준비 | Collaborative (성과 날조 금지) |
| `40_Research/` | 논문·아티클·책 원본 노트, 원본 LLM 대화 로그 | Immutable — 위키로 ingest만 |
| `50_Assets/` | 이미지, PDF, 스크린샷, 익스포트 | Immutable |
| `80_Output/` | 공개용으로 다듬은 결과물 | Owned |
| `90_Archive/` | 보관 | Read-only |

**`10_Wiki/` 하위 구조:** `00_Dashboard/`, `10_Self/`, `20_Career/`, `30_Technical/`,
`40_Founder/`, `50_Investing/`, `60_Health/`, `90_Synthesis/`.
— 이 8개는 예시일 뿐이다. 자기 삶의 도메인으로 바꿔라 (`docs/04-customize.md` 참고).

**어떤 편집이든 하기 전에 `00_System/permissions.md`와 `00_System/index.md`를 먼저 읽는다.**

## 권한 모델 (`00_System/permissions.md` 요약)

- **LLM-Owned** (자유롭게 생성·편집·리팩터·링크): `10_Wiki/`, `80_Output/`, `00_System/index.md`, `00_System/log.md`
- **Human-Owned** (읽고 요약만 — 원문을 절대 다시 쓰지 않는다): `02_Daily/`, `03_Reflection/`, `01_Capture/fleeting-thoughts/`
- **Collaborative** (설계·태스크·아키텍처·커리어 문서는 편집 가능, `raw-notes/`·`experiments/`·의사결정 로그는 삭제 금지): `20_Projects/`, `30_Career/`
- **Immutable** (읽기만): `40_Research/source-notes/`, `40_Research/conversations/`, `50_Assets/`, 원본 PDF·스크린샷·익스포트
- **절대 건드리지 않음** (명시적 지시 없이는): `.obsidian/`, `.git/`

## 핵심 워크플로우

이름 붙은 작업 단위다. 크거나 구조적인 편집 전에는 계획을 먼저 제안한다.
**Skill** 칸에 이름이 있으면, 그 스킬이 전체 절차를 담고 있으니 여기서 반복하지 말고 스킬을 호출한다.

| 워크플로우 | 언제 | Skill |
|---|---|---|
| **Triage** | `01_Capture/`에 캡처가 쌓였을 때 | `triage-inbox` |
| **Ingest** | 새 자료(논문/아티클/노트)를 위키에 접을 때 | `ingest-source` |
| **Reflection Extraction** | `03_Reflection/`에서 반복 패턴을 `10_Wiki/10_Self/`로 뽑을 때 | `extract-reflection` |
| **Wiki Lint** | `10_Wiki/` 감사 (고아·중복·모순·낡음) | `wiki-lint` |
| **Daily Rollup** | `02_Daily/days/`를 주간/월간으로 굴릴 때 | `daily-rollup` |
| **New Note** | 올바른 템플릿 + frontmatter로 노트 생성 | `new-note` |

스킬 없이 인라인으로 도는 워크플로우:

- **Inspect** — `CLAUDE.md` → `permissions.md` → `index.md` 순으로 읽고, 관련 폴더를 훑고, 현황을 보고한다. 편집하지 않는다.
- **Synthesize** — 흩어진 노트를 전략/지속 지식으로 묶는다(`90_Synthesis/`). 원본 노트는 증거로 읽고, 사실과 해석을 분리하고, 불확실성을 보존하고, 페이지를 연결한다.
- **Project Update** — `20_Projects/`의 브리프·아키텍처·태스크·결정 로그를 최신화한다. `raw-notes/`·`experiments/`는 절대 지우지 않는다. 상태·다음 태스크·열린 질문·리스크·변경 파일을 보고한다.
- **Answer a Query** — `index.md`를 먼저 읽고, 위키를 검색해 합성해서 답한다. 답이 쓸모 있으면 새 위키 페이지로 저장할 것을 제안한다.

사람이 읽는 사용설명서: `00_System/workflows/usage-guide.md`.

## 노트 Frontmatter

YAML frontmatter를 쓴다. 쓸모 있고 일관되게 — 과하게 만들지 않는다.

- `type`: `daily`, `weekly`, `monthly`, `reflection`, `project`, `wiki`, `source`, `output`, `dashboard`, `index`, `log`
- `status`: `seed`, `active`, `review`, `evergreen`, `archived`
- `domain` / `subdomain`: `life`, `career`, `technical`, `investing`, `health`, `reflection`, `founder`, `system` (자기 도메인으로 교체)
- `llm_access`: `owned`, `read_only`, `collaborative`, `immutable`
- `privacy`: `private`, `internal`, `public_candidate`, `public`
- `sources`: 이 페이지를 만든 원본 경로 목록(vault 루트 기준). `wiki`/`output` 페이지에 쓴다. 없으면 `[]`.
  출처 추적, 관련도 계산, Wiki Lint의 안전한 연쇄 삭제를 가능하게 하는 필드다.
- `aliases`: 다른 이름 목록(한글 표시명 포함). 파일명은 영문 slug이어도 검색·링크가 걸리게 한다.
- 그 밖에: `project`, `date`, `created`, `updated`, `tags`

**필드 순서(고정):** `type → status → domain → subdomain → aliases → created → updated → llm_access → privacy → sources → tags`

## 언어 정책 (선택)

이중언어 사용자를 위한 기본값이다. 필요 없으면 이 섹션을 지워도 된다.

- **내부 위키는 생각하는 속도에 최적화**하고, **번역은 공개 경계(`80_Output/`)로 미룬다.** LLM 번역은 이제 싸다.
- 기본은 모국어 산문. 고유명사와 기술 용어(`embedding`, `retrieval`, `idempotency`, `firewall` …)는 번역하지 않고 그대로 쓴다.
- **파일명과 wikilink slug는 ASCII 영문 kebab-case로 고정**한다 (웹 퍼블리시 안전성, `grep`/툴링 안정성, git 이식성). 한글 표시명은 `aliases:`에 넣고 `# H1` 제목과 본문에서는 자유롭게 쓴다.
- 시스템 스캐폴딩(`CLAUDE.md`, `permissions.md`, frontmatter 키/값, 워크플로우 이름)은 영어로 유지한다.

## 변경 안전성

기본 가정은 **Obsidian Sync**(또는 iCloud/Dropbox 등)가 동기화와 버전 히스토리를 담당하고,
이 vault는 git으로 버전 관리하지 **않는다**는 것이다. 그러니 커밋을 만들거나 제안하지 않는다.
파일 이동·이름 변경은 `git mv`가 아니라 그냥 `mv`를 쓴다.

> vault를 git으로 관리하고 싶다면 이 섹션을 그렇게 고쳐 쓰면 된다.
> 다만 `50_Assets/`가 커지면 저장소가 무거워진다는 점은 감안할 것.

큰 작업의 절차: **Inspect → Plan → 승인된 변경 적용 → 변경된 파일 목록 보고.**
확신이 없으면 넓게 편집하지 않는다.

## 행동 규칙

**할 것:** 사람이 쓴 노트에 보수적일 것 · 고립된 요약보다 합성을 택할 것 · 삭제보다 연결을 택할 것 ·
불확실성을 분명히 표시할 것(TODO / Open Questions) · 큰 구조 변경 전에 물어볼 것 ·
가짜 진척(fake progress)에 공격적일 것 · 복리로 쌓이는 지식과 실행에 최적화할 것.

**하지 말 것:** 일기나 회고 노트를 고쳐 쓰지 말 것 · 사실을 지어내거나 성과를 부풀리지 말 것 ·
원본 노트나 실험 로그를 지우지 말 것 · 에셋/PDF/스크린샷을 수정하지 말 것 ·
`.obsidian/`이나 `.git/`을 건드리지 말 것 · 메타데이터를 과하게 만들지 말 것 ·
개인 노트를 과하게 심리 분석하지 말 것 · 모든 생각을 프로젝트로 만들지 말 것 ·
승인 없이 폴더 구조를 대대적으로 바꾸지 말 것.

## 성공은 어떤 모습인가

vault가 점점 믿을 만한 개인 지식 베이스이자 전략 시스템이 되고 —
글, 이력서 불릿, 면접 스토리, 사이드 프로젝트가 여기서 나오고 —
**사람의 날것 사고를 보존한 채 그 위에 구조화된 합성을 쌓아 올리는 것.**
