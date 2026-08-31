---
type: system
status: active
domain: system
llm_access: read_only
privacy: private
tags:
  - system
  - workflow
  - guide
---
# LLM Wiki — 워크플로우 사용설명서

> 🇺🇸 English version: [usage-guide.md](usage-guide.md)

> **대상:** vault 운영자 본인
> **목적:** Claude Code(또는 다른 CLI 에이전트)와 함께 vault를 운영할 때, 어떤 상황에서 어떤 워크플로우를 쓰면 되는지 빠르게 참고하는 가이드
> **권한:** Human-Owned — Claude가 이 파일을 수정하거나 재작성하지 않는다

---

## 한 줄 요약

| 상황                    | 워크플로우                     | 한 줄 설명              | Skills             |
| --------------------- | ------------------------- | ------------------- | ------------------ |
| Vault 오랜만에 열었을 때      | **Inspect**               | 현황 파악, 편집 없음        |                    |
| 메모/클립이 inbox에 쌓였을 때   | **Triage**                | 분류 + wiki로 추출       | triage-inbox       |
| 새 논문/아티클/자료 넣을 때      | **Ingest**                | 통합 (단순 요약 아님)       | ingest-source      |
| 흩어진 노트를 하나로 묶을 때      | **Synthesize**            | 전략/지식 페이지 생성        |                    |
| 회고에서 나 자신의 패턴 뽑을 때    | **Reflection Extraction** | 원본 건드리지 않고 추출       | extract-reflection |
| 프로젝트 진행 상황 업데이트       | **Project Update**        | tasks/decisions 최신화 |                    |
| Vault 품질 점검 (주간/월간)   | **Wiki Lint**             | 고아노트·중복·모순 탐색       | wiki-lint          |
| Vault 기반으로 질문에 답 구할 때 | **Answer a Query**        | 내 지식으로 합성 답변        |                    |

---

## 워크플로우 상세 사용법

---

### 1. Inspect — "지금 vault 상태가 어때?"

**언제 쓰나**
- 오랜만에 vault를 다시 열었을 때
- 큰 작업 시작 전 현황 파악이 필요할 때
- Claude에게 "어디서부터 시작해야 해?" 묻고 싶을 때

**어떻게 말하면 되나**
```
Vault inspect해줘. 지금 상태 리포트해줘.
```
```
작업 시작 전에 inspect 먼저 해줘.
```

**Claude가 하는 것**
- `CLAUDE.md` → `permissions.md` → `index.md` 순서로 읽음
- 관련 폴더 구조 파악
- 결과를 리포트로 정리

**Claude가 하지 않는 것**
- 아무것도 편집하지 않음 — 100% 읽기/보고만

**팁**
> Inspect는 항상 첫 번째 단계. 뭔가 이상하다 싶을 때도 Inspect부터.

---

### 2. Triage — "inbox 정리해줘"

**언제 쓰나**
- `01_Capture/inbox.md`에 메모, 링크, 클립이 쌓였을 때
- 며칠치 fleeting notes를 정리하고 싶을 때

**어떻게 말하면 되나**
```
01_Capture inbox triage해줘.
```
```
이번 주 capture된 것들 triage해줘.
```

**Claude가 하는 것**
- 각 항목을 카테고리로 분류:
  `daily_action` / `project_idea` / `reflection` / `career` / `technical` / `investing` / `health` / `archive`
- wiki로 올릴 만한 인사이트 추출 제안
- `00_System/log.md` 업데이트

**Claude가 하지 않는 것**
- 원본 노트 삭제 ❌
- 원본 텍스트 재작성 ❌

**팁**
> Triage 후 Claude가 "이거 wiki에 올릴게요?" 하면, 동의하면 바로 Ingest로 이어진다.

---

### 3. Ingest — "이 자료를 vault에 통합해줘"

**언제 쓰나**
- 논문, 아티클, 책, 유튜브 요약, 강의 노트 등 새 외부 소스를 vault에 넣을 때
- "이거 읽었는데 vault에 녹여줘" 할 때

**어떻게 말하면 되나**
```
이 논문 ingest해줘. [내용/파일 첨부]
```
```
아래 아티클 vault에 통합해줘. 단순 요약 말고 기존 wiki랑 연결해줘.
[내용]
```

**Claude가 하는 것**
- 소스를 불변으로 취급 (원본 수정 없음)
- 기존 wiki 페이지 업데이트 또는 새 페이지 생성
- `[[wiki-links]]` 추가로 관련 개념 연결
- `index.md` + `log.md` 업데이트
- "이걸로 만들 수 있는 아웃풋 또는 프로젝트" 한 개 제안

**단순 요약과의 차이**

| 요약 | Ingest |
|---|---|
| "이 논문은 X를 주장한다" | "이 논문의 X 주장이 기존 `[[ai-safety]]` 페이지의 Y와 충돌한다 → 업데이트" |
| 새 파일 하나 생성 | 기존 wiki 여러 페이지에 녹아들어감 |
| 한 번 읽고 끝 | vault에 영구 축적됨 |

**팁**
> 소스가 길면 "핵심 섹션만 먼저 ingest하고 나머지는 source-notes에 보관해줘"라고 해도 됨.

---

### 4. Synthesize — "흩어진 노트들을 하나의 전략 페이지로 만들어줘"

**언제 쓰나**
- 비슷한 주제의 노트가 여러 곳에 쌓였을 때
- "이 주제에 대해 내가 아는 걸 하나로 정리하고 싶다"할 때
- 결정을 내리기 전에 관련 지식을 집약할 때

**어떻게 말하면 되나**
```
이직 준비 관련 노트들 synthesize해서 job-search-strategy.md 만들어줘.
```
```
인프라 자동화 관련 노트 다 모아서 10_Wiki/30_Technical/ 아래에 합성 페이지 만들어줘.
```

**Claude가 하는 것**
- 관련 노트들을 증거로 읽음
- 사실(fact)과 해석(interpretation)을 명확히 분리
- 불확실한 부분은 명시 (`TODO`, `Open Questions` 섹션)
- 관련 페이지끼리 `[[wiki-links]]`로 연결
- `90_Synthesis/` 또는 지정 경로에 저장

**Claude가 하지 않는 것**
- 사실을 발명하거나 과장 ❌
- 원본 노트 수정 ❌

**팁**
> 페이지 이름과 저장 위치를 미리 제안해줘도 되고, Claude에게 맡겨도 됨.
> 예: "어디에 저장하면 좋을지도 제안해줘"

---

### 5. Reflection Extraction — "내 회고에서 패턴 뽑아줘"

**언제 쓰나**
- `03_Reflection/`에 에세이, 일기, 회고가 쌓였을 때
- "내가 반복적으로 하는 생각이나 패턴이 뭔지 보고 싶다"할 때
- 분기별 자기 점검을 할 때

**어떻게 말하면 되나**
```
03_Reflection 읽고, 반복 패턴 추출해서 recurring-themes.md 업데이트해줘.
```
```
최근 회고에서 내 의사결정 패턴 추출해줘. decision-patterns.md에 추가해줘.
```

**Claude가 저장하는 위치**
- `10_Wiki/10_Self/recurring-themes.md`
- `10_Wiki/10_Self/decision-patterns.md`
- `10_Wiki/10_Self/founder-identity.md`
- `10_Wiki/10_Self/emotional-cycles.md`
- `10_Wiki/10_Self/motivation-map.md`

**Claude가 절대 하지 않는 것**
- `03_Reflection/` 원본 편집 ❌
- 과도한 심리 해석 ❌ (보이는 패턴만 조심스럽게 추출)

**팁**
> "과도하게 해석하지 말고, 반복적으로 나오는 단어/테마/상황만 뽑아줘"라고 하면 더 절제된 결과가 나옴.

---

### 6. Project Update — "프로젝트 현황 업데이트해줘"

**언제 쓰나**
- `20_Projects/` 안의 프로젝트 진행 상황을 정리할 때
- 작업 후 tasks, decisions, architecture 문서를 최신화할 때
- 다음 할 일을 정리하고 싶을 때

**어떻게 말하면 되나**
```
[프로젝트명] 프로젝트 업데이트해줘. tasks.md랑 decisions.md 최신화하고 다음 할 일 정리해줘.
```
```
[프로젝트명] 현황 리포트해줘. 오픈 이슈랑 리스크도 같이.
```

**Claude가 편집하는 파일들**
- `project-brief.md`
- `architecture.md`
- `tasks.md`
- `decisions.md`
- `README.md`
- `wiki/`, `output/` (프로젝트 하위)

**Claude가 하지 않는 것**
- `raw-notes/`, `experiments/` 폴더 삭제 ❌
- 의사결정 로그(decision log) 삭제 ❌

**Claude가 리포트하는 것**
- 현재 상태 요약
- 다음 태스크 목록
- 미결 질문 (Open Questions)
- 리스크
- 변경된 파일 목록

---

### 7. Wiki Lint — "Vault 품질 점검해줘"

**언제 쓰나**
- 주간 또는 월간 정기 점검 시
- "vault가 너무 복잡해진 것 같다"할 때
- 오래된 내용을 정리하고 싶을 때

**어떻게 말하면 되나**
```
10_Wiki 전체 lint해줘. 고아 노트, 중복, 오래된 내용 찾아서 리포트해줘.
```
```
이번 달 wiki lint 해줘. 편집은 계획 먼저 보여줘.
```

**Claude가 찾는 것들**
- **고아 노트**: 아무데도 링크 안 된 페이지
- **중복**: 내용이 겹치는 페이지들
- **모순**: 서로 충돌하는 주장
- **오래된 클레임**: 오래됐거나 시효가 지난 내용
- **누락된 메타데이터**: frontmatter 불완전한 페이지
- **독립 페이지 후보**: 다른 페이지에 묻혀 있는 중요 개념
- **프로젝트/아웃풋 후보**: 발전시킬 만한 노트

**중요: 반드시 계획 먼저**
> Claude는 편집 전에 반드시 변경 계획을 먼저 제안한다.
> 승인 후에만 실제 편집 진행.

**팁**
> "편집은 하지 말고 리포트만 해줘"라고 하면 안전하게 탐색만 할 수 있음.

---

### 8. Answer a Query — "내 vault 기준으로 이거 설명해줘"

**언제 쓰나**
- Vault에 축적된 내 지식을 바탕으로 답변을 원할 때
- 결정을 내리기 전 내 vault의 관련 내용을 종합해서 보고 싶을 때
- "내가 이 주제에 대해 어떻게 생각하고 있었지?"를 확인할 때

**어떻게 말하면 되나**
```
내 vault 기준으로, 지금 A안이랑 B안 중 어떤 쪽이 나한테 더 맞아?
```
```
내가 지금까지 investing에 대해 vault에 정리한 거 종합해서 설명해줘.
```

**Claude가 하는 것**
1. `index.md` 먼저 읽기
2. 관련 wiki 페이지 검색
3. 합성해서 답변
4. 답변이 가치 있으면 → 새 wiki 페이지로 저장 제안

**팁**
> "답변을 wiki 페이지로 저장해줘"라고 하면 바로 Synthesize로 이어짐.
> 질문 자체가 좋은 wiki 페이지 제목이 되기도 함.

---

## 워크플로우 조합 패턴

실제로 자주 쓰게 되는 흐름:

**📥 새 자료 처리 흐름**
```
Inspect → Triage (inbox 정리) → Ingest (좋은 소스) → Synthesize (관련 노트 합치기)
```

**🗓 주간 루틴**
```
Inspect → Triage → Project Update → Wiki Lint (간략히)
```

**🔭 월간 점검**
```
Inspect → Wiki Lint (전체) → Reflection Extraction → Synthesize (분기 전략 페이지)
```

**❓ 결정이 필요할 때**
```
Answer a Query → Synthesize (결과를 페이지로 저장) → Project Update (결정 반영)
```

---

## 자주 쓰는 프롬프트 모음

```
# 빠른 시작
Vault inspect해줘.

# 정기 triage
01_Capture inbox triage해줘. 분류 후 wiki 추출 후보도 알려줘.

# 자료 통합
이 내용 ingest해줘 → [내용]

# 주제 합성
[주제] 관련 노트 synthesize해서 wiki 페이지 만들어줘. 저장 위치도 제안해줘.

# 회고 패턴 추출
03_Reflection에서 반복 패턴 조심스럽게 추출해줘. 과잉 해석 없이.

# 프로젝트 업데이트
[프로젝트명] project update해줘. 다음 할 일이랑 오픈 이슈 정리해줘.

# Vault 정리
10_Wiki lint해줘. 편집 전에 계획 먼저 보여줘.

# 지식 질의
내 vault 기준으로 [질문]. 답이 좋으면 wiki에 저장해줘.
```

---

## 권한 빠른 참조

| 폴더 | Claude 권한 | 의미 |
|---|---|---|
| `10_Wiki/` | **소유** | 자유롭게 생성·편집·리팩토링 |
| `80_Output/` | **소유** | 공개 아티팩트 관리 |
| `00_System/index.md`, `log.md` | **소유** | 인덱스·로그 유지 |
| `20_Projects/` | **협력** | 설계·태스크 편집 가능, 실험 로그 삭제 불가 |
| `30_Career/` | **협력** | 성취 발명 금지 |
| `02_Daily/`, `03_Reflection/` | **읽기 전용** | 요약만, 재작성 절대 불가 |
| `01_Capture/fleeting-thoughts/` | **읽기 전용** | 분류·추출만 |
| `40_Research/`, `50_Assets/` | **불변** | 건드리지 않음 |
| `.obsidian/`, `.git/` | **접근 금지** | 절대 편집 없음 |

---

*이 문서는 운영자가 직접 유지한다. AI는 이 파일을 수정하지 않는다.*
*자기 상황에 맞게 예시 문장과 폴더 이름을 고쳐 쓰는 것이 정상이다.*
