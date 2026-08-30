---
type: dashboard
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - dashboard
---

# Home

> 이 vault의 착륙 지점. Obsidian 설정에서 시작 노트로 지정해두면 편하다.

## 지금 무엇을 할까

| 상황 | 이렇게 말한다 |
|---|---|
| 오랜만에 열었다 | `Vault inspect해줘.` |
| 캡처가 쌓였다 | `01_Capture triage해줘.` |
| 자료를 넣고 싶다 | `이거 ingest해줘: [내용/링크]` |
| 주말이다 | `이번 주 daily rollup 해줘.` |
| 한 달에 한 번 | `10_Wiki lint해줘. 편집 전에 계획 먼저.` |

전체 사용법: [[00_System/workflows/usage-guide]]

## 최근 위키 페이지

<!-- Dataview 플러그인을 설치하면 아래 블록이 자동으로 채워진다. 안 쓸 거면 지워도 된다. -->

```dataview
TABLE status, domain, file.mday AS updated
FROM "10_Wiki"
WHERE type = "wiki"
SORT file.mday DESC
LIMIT 15
```

## 씨앗 상태로 방치된 페이지

```dataview
TABLE domain, file.mday AS updated
FROM "10_Wiki"
WHERE type = "wiki" AND status = "seed"
SORT file.mday ASC
LIMIT 10
```

## 진행 중인 프로젝트

```dataview
TABLE status, domain, file.mday AS updated
FROM "20_Projects"
WHERE type = "project" AND status != "archived"
SORT file.mday DESC
```

## 열린 태스크

```tasks
not done
tags include #task
sort by priority
```
