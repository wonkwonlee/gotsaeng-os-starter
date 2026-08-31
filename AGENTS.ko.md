# AGENTS.md

> 🇺🇸 English version: [AGENTS.md](AGENTS.md)

이 저장소는 **갓생 OS 스타터 킷** — Obsidian 기반 개인 LLM Wiki vault 템플릿입니다.

## 에이전트가 여기서 하는 일

사용자가 이 저장소를 가리키며 "세팅해줘"라고 하면,
**[`SETUP_AGENT.md`](SETUP_AGENT.md)** 를 읽고 그 절차를 그대로 수행하세요.
설치 위치·도메인·언어를 먼저 확인하고, 사용자의 기존 파일은 절대 덮어쓰지 않습니다.

## 이 저장소 자체를 수정할 때

- `vault/CLAUDE.md`는 **설치될 vault의 지시문**입니다. 이 저장소의 지시문이 아닙니다. 혼동하지 마세요.
- `vault/` 안의 폴더 구조를 바꾸면 `vault/CLAUDE.md`, `vault/00_System/index.md`,
  `vault/00_System/permissions.md`, `SETUP_AGENT.md`의 MANIFEST를 **함께** 고쳐야 합니다.
- `docs/`의 문서들은 번호 순서로 이어지며 서로 링크합니다. 파일을 추가/삭제하면 `README.md`(영어, 기본)와
  `README.ko.md`(한국어)의 문서 표를 **둘 다** 갱신하고, 각 문서 하단의 "다음 →" 링크도 같이 갱신하세요.
- `README.md`가 기본(영어)이고 `README.ko.md`가 한국어판입니다. 서로 상단/하단에 언어 전환 링크가
  있습니다 — 한쪽만 고치고 다른 쪽을 잊지 마세요. `docs/`와 `notion/`, vault 내부 문서는 아직 한국어만
  있으며, 영어 README에는 이 사실을 `*(Korean)*`으로 표시해뒀습니다.
- 예시 노트는 `example-` 접두어를 씁니다. 이 규칙이 일괄 삭제 스크립트의 기준입니다.
  `vault/10_Wiki/90_Synthesis/llm-wiki-operating-model.md`만 예외이며 의도된 것입니다.
- 개인 식별 정보를 절대 넣지 마세요. 예시는 가상 인물이거나 익명화된 것이어야 합니다.
