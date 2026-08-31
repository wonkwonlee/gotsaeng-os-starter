---
name: extract-reflection
description: >
  운영자가 03_Reflection/에 노트를 추가하거나 업데이트하고, 반복되는 패턴을 자기 지식
  위키로 뽑아내고 싶을 때 사용한다. 회고 노트를 읽기 전용으로만 읽고, 반복되는
  테마/의사결정 패턴/정체성 조각을 10_Wiki/10_Self/로 추출하며, 원본 텍스트를 절대
  다시 쓰거나 심리 분석하지 않는다.
---

> 참고용 번역본입니다. 실제로 Claude Code가 읽는 파일은 이 폴더의 `SKILL.md`(영어)이며, 이 파일은 로드되지 않습니다.

# 회고 패턴 추출

회고 노트는 vault에서 가장 보호받는 자료다.

호출되면:

1. `03_Reflection/`의 대상 노트를 **읽는다** — **읽기 전용, 절대 편집하지 않는다.**
2. **신중하게 추출한다.** 여러 노트에 걸쳐 *반복되는* 패턴을 찾는다: 반복 테마, 의사결정 패턴, 정체성 조각, 감정 사이클, 가치관. 근거를 인용하고, 사실과 해석을 분리한다.
3. **과도하게 심리 분석하지 않는다.** 불확실성을 유지한다 — 잠정적인 해석은 잠정적이라고 표시한다.
4. **합성 결과는 오직 `10_Wiki/10_Self/`에만 쓴다**:
   - `recurring-themes.md`
   - `decision-patterns.md`
   - `founder-identity.md`
   - `emotional-cycles.md`
   - `motivation-map.md`
   맞는 기존 페이지가 있으면 업데이트하고, 없으면 `templates/wiki.md`로 새로 만든다.
5. `[[wiki-links]]`로 **크로스링크**하고, 각 패턴이 어느 회고 노트에서 나왔는지 인용한다.
6. `00_System/log.md`에 항목을 **추가**한다.

편집 허용 경로: `10_Wiki/10_Self/`, `00_System/index.md`, `00_System/log.md`.
`03_Reflection/` 아래는 절대 편집하지 않는다.
