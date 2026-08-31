---
name: new-note
description: >
  운영자가 올바른 YAML frontmatter를 갖춘 새 노트(wiki 페이지, source, project, output,
  reflection stub, daily)를 만들고 싶을 때 사용한다. 00_System/templates/에서 알맞은
  템플릿을 고르고, vault 스키마에 맞게 frontmatter를 채우며, 올바른 폴더에 저장한다.
---

> 참고용 번역본입니다. 실제로 Claude Code가 읽는 파일은 이 폴더의 `SKILL.md`(영어)이며, 이 파일은 로드되지 않습니다.

# 새 노트

올바른 구조를 갖춘 노트를 뼈대부터 만든다.

호출되면:

1. 운영자의 요청에서 **노트 종류를 파악**한다: `wiki`, `source`, `project`, `output`, `reflection`, `daily`, `weekly`, `monthly`.
2. `00_System/templates/`에서 **맞는 템플릿을 불러온다** (`wiki.md`, `source.md`, `project.md`, `output.md`, `reflection.md`, `daily.md`, `weekly.md`, `monthly.md`).
3. vault 스키마에 맞게 **frontmatter를 채운다**:
   - `type`, `status`, `domain`/`subdomain`, `created`/`updated`(오늘 날짜; 모르면 물어본다), `llm_access`, `privacy`, `tags`.
   - `wiki`/`output` 노트는 `sources: []`로 초기화한다(알려진 소스에서 만들어진 노트라면 그 소스의 경로를 채워넣는다).
   - `llm_access`를 올바르게 설정한다: wiki/output은 `owned`, reflection/daily는 `read_only`, project는 `collaborative`, source는 `immutable`.
4. 올바른 폴더에 **저장**한다(예: wiki → `10_Wiki/<subdomain>/`, source → `40_Research/`, project → `20_Projects/`, output → `80_Output/`).
5. 관련 기존 페이지와 `[[wiki-links]]`로 **크로스링크**한다.
6. **reflection** 노트는 frontmatter만 갖춘 빈 스텁만 만든다 — 회고 내용을 운영자 대신 작성하지 않는다.

wiki/output 페이지를 만들었다면 `00_System/index.md`를 업데이트하고 `00_System/log.md`에 기록한다.
