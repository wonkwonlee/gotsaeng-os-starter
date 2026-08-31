# 03. 워크플로우

> 🇺🇸 English version: [03-workflows.md](03-workflows.md)

전체 사용설명서는 vault 안에 들어 있다 —
**[`vault/00_System/workflows/usage-guide.md`](../vault/00_System/workflows/usage-guide.ko.md)**.
워크플로우별로 "언제 쓰나 / 어떻게 말하나 / AI가 하는 것 / 하지 않는 것"이 정리되어 있다.

이 문서는 그 위의 지도다.

---

## 8개 워크플로우, 3개 연산

원래 LLM Wiki 패턴은 연산이 셋뿐이다. 나머지는 그 변주다.

| 연산 | 워크플로우 | 스킬 |
|---|---|---|
| **Ingest** (넣기) | Ingest · Triage · Synthesize · Reflection Extraction | `ingest-source` `triage-inbox` `extract-reflection` |
| **Query** (묻기) | Answer a Query | — |
| **Lint** (정리) | Wiki Lint | `wiki-lint` |
| (운영) | Inspect · Project Update · Daily Rollup | `daily-rollup` `new-note` |

스킬은 `vault/.claude/skills/`에 마크다운 파일로 들어 있다. 자연어로 부르면 AI가 알아서 찾는다.
**절차를 바꾸고 싶으면 그 파일을 고치면 된다** — 그게 이 시스템에서 프로그래밍에 해당하는 행위다.

---

## 자주 쓰는 조합

```
📥 새 자료가 쌓였을 때
Inspect → Triage → Ingest → Synthesize

🗓 주간 루틴 (일요일 15분)
Daily Rollup → Triage → Project Update

🔭 월간 점검 (한 시간)
Wiki Lint (전체) → Reflection Extraction → Synthesize

❓ 결정이 필요할 때
Answer a Query → Synthesize (답을 페이지로 저장) → Project Update
```

---

## 프롬프트 카드 (복붙용)

```text
# 현황 파악
Vault inspect해줘. 편집하지 말고 상태만 리포트해줘.

# 캡처 정리
01_Capture triage해줘. 분류하고 wiki 추출 후보도 알려줘.

# 자료 통합
이거 ingest해줘: [링크/내용]
단순 요약 말고 기존 wiki 페이지에 통합하고, 모순이 있으면 표시해줘.

# 주제 합성
[주제] 관련 노트 전부 찾아서 synthesize해줘.
사실과 해석을 분리하고, 불확실한 건 Open Questions에 남겨줘. 저장 위치도 제안해줘.

# 회고 패턴 추출
03_Reflection에서 반복 패턴 추출해줘.
과잉 해석 없이, 3회 이상 반복된 것만. 원문은 건드리지 말고.

# 주간 롤업
이번 주 daily rollup 해줘. 실제 진전과 가짜 진척을 구분해줘.

# 위키 점검
10_Wiki lint해줘. 고아 노트, 중복, 모순, 낡은 주장 찾아줘. 편집 전에 계획 먼저.

# 지식 질의
내 vault 기준으로 [질문]. 답이 쓸모 있으면 위키 페이지로 저장해줘.
```

---

## 좋은 지시의 세 가지 특징

1. **범위를 준다** — "vault 정리해줘"(✗) vs "10_Wiki/30_Technical만 lint해줘"(○)
2. **편집 권한을 명시한다** — "리포트만 해줘" / "계획 먼저 보여줘" / "바로 적용해줘"
3. **판단 기준을 준다** — "3회 이상 반복된 것만" / "2024년 이후 자료만" / "확신 없으면 tentative로 표시"

---

## 워크플로우를 새로 만들려면

`vault/.claude/skills/` 안의 파일 하나를 복사해서 고치면 된다. 형식은 이게 전부다:

```markdown
---
name: my-workflow
description: >
  언제 이 스킬을 써야 하는지. AI가 이 문장을 보고 호출 여부를 판단하므로
  "~할 때 사용한다"로 구체적으로 쓴다.
---

# 워크플로우 이름

호출되면:

1. 무엇을 읽는가
2. 무엇을 판단하는가
3. 무엇을 쓰는가

Allowed edit paths: `...`
Never edit: `...`
```

**마지막 두 줄이 제일 중요하다.** 편집 가능 경로를 명시하지 않은 스킬은 사고를 친다.

다음 → **[04. 커스터마이즈](04-customize.ko.md)**
