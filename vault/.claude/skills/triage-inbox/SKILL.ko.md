---
name: triage-inbox
description: >
  운영자가 01_Capture 항목(fleeting-thoughts, inbox, web-clips)을 처리하고 싶을 때 사용한다.
  각 항목을 분류하고, 지속적인 가치가 있는 통찰을 wiki/프로젝트 페이지로 추출하며,
  액션을 라우팅한다 — 원본 캡처 텍스트를 삭제하거나 다시 쓰지 않는다.
---

> 참고용 번역본입니다. 실제로 Claude Code가 읽는 파일은 이 폴더의 `SKILL.md`(영어)이며, 이 파일은 로드되지 않습니다.

# Capture Inbox 정리(Triage)

**캡처 파이프라인:** `web-clip / fleeting note → triage → ingest`. 웹 아티클은
Obsidian Web Clipper 브라우저 확장(운영자가 직접 실행하는 수동 단축키 단계)을 통해
`01_Capture/web-clips/`에 저장된다. Triage는 이를 분류·라우팅하고, 소스로 쓸 만한 것은
**ingest-source**로 넘긴다(`40_Research/`에 저장 후 `10_Wiki/`에 통합).

호출되면 `01_Capture/inbox/`를 처리한다(요청 시 `fleeting-thoughts/`, `web-clips/`도):

1. 원본 캡처 항목을 **절대 삭제하거나 다시 쓰지 않는다.** 사람이 소유한 날것의 자료다.
2. 각 항목을 다음 중 하나로 **분류**한다: `daily_action`, `project_idea`, `reflection`, `career`, `technical`, `investing`, `health`, `archive`.
3. **지속적인 가치가 있는 통찰**을 알맞은 곳으로 추출한다:
   - `technical` / `investing` 등 → `10_Wiki/`에 통합
   - `project_idea` → `20_Projects/_Project_Backlog.md`에 추가(없으면 생성)
   - `daily_action` → `02_Daily/TODO.md`에 올릴 후보로 제시(제안만, 추가는 운영자가)
   - `reflection` → `03_Reflection/`에 속한다고 표시만 함(회고 자체는 직접 작성하지 않는다)
4. 무엇을 triage했는지 `00_System/log.md`에 **업데이트**한다.
5. 표로 **리포트**한다: 항목 → 분류 → 실행/제안한 액션.

편집 허용 경로: `10_Wiki/`, `20_Projects/_Project_Backlog.md`, `00_System/index.md`, `00_System/log.md`.
운영자가 명시적으로 비우라고 하지 않는 한 원본 inbox 항목은 그대로 둔다.
