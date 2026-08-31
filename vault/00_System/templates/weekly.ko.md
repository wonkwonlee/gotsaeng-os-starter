---
type: weekly
status: active
domain: life
week: <% tp.date.now("GGGG-[W]WW") %>
created: <% tp.date.now("YYYY-MM-DDTHH:mm") %>
llm_access: collaborative
privacy: private
tags:
  - weekly
  - review
---

# 주간 리뷰 - <% tp.date.now("GGGG-[W]WW") %>

## 1. 이번 주 스냅샷

- 에너지:
- 집중:
- 건강:
- 커리어:
- 기술:
- 프로젝트:
- 투자:
- 회고:

## 2. 성과

- 

## 3. 병목

- 

## 4. 가짜 진척 포착

- 

## 5. 커리어 / 창업자 복리

### 무엇이 레버리지를 키웠나?

- 

### 무엇이 더 명확해졌나?

- 

### 공개 산출물로 전환할 만한 것은?

- 

## 6. 기술적 진척

### 만든 것

- 

### 배운 것

- 

### 디버깅한 것

- 

### 다음 기술적 과제

- 

## 7. 프로젝트 현황

```dataview
TABLE status, domain, subdomain, file.mday AS updated
FROM "20_Projects"
WHERE type = "project" AND status != "archived"
SORT file.mday DESC
```

## 8. 열린 태스크

```tasks
not done
tags include #task
sort by due
sort by priority
```

## 9. 이번 주 데일리 노트

```dataview
TABLE date, status, file.mday AS updated
FROM "02_Daily/days"
WHERE type = "daily"
SORT file.name DESC
LIMIT 7
```

## 10. 이번 주 회고 노트

```dataview
TABLE date, subdomain, file.mday AS updated
FROM "03_Reflection"
WHERE type = "reflection"
SORT file.mday DESC
LIMIT 10
```

## 11. 다음 주 미션

- [ ] #task 
- [ ] #task 
- [ ] #task 

## 12. LLM 리뷰 프롬프트

주말에 이 프롬프트를 쓸 것:

```text
이 주간 리뷰, 링크된 데일리 노트, 최근 프로젝트 노트, 최근 회고 노트를 읽어라.

사람이 쓴 원본 노트는 다시 쓰지 마라.

다음 항목만 업데이트하라:
- 10_Wiki/
- 20_Projects/ 의 관련 프로젝트 요약 파일
- 00_System/log.md
- 필요하면 00_System/index.md

다음을 찾아라:
1. 진짜 진척
2. 가짜 진척
3. 반복되는 병목
4. 커리어 복리 기회
5. 기술 프로젝트 기회
6. 다음 주를 위한 최고 레버리지 미션 하나
```
