---
type: monthly
status: active
domain: life
month: <% tp.date.now("YYYY-MM") %>
created: <% tp.date.now("YYYY-MM-DDTHH:mm") %>
llm_access: collaborative
privacy: private
tags:
  - monthly
  - review
---

# 월간 리뷰 - <% tp.date.now("YYYY-MM") %>

## 1. 이번 달 스냅샷

- 에너지:
- 건강:
- 커리어:
- 기술:
- 프로젝트:
- 투자:
- 생활 관리:
- 회고:
- 관계 / 네트워크:
- 전체 방향:

## 2. 이번 달 주요 성과

- 

## 3. 이번 달 주요 병목

- 

## 4. 실제로 복리로 쌓인 것은?

### 커리어 자본

- 

### 기술 역량

- 

### 창업자로서의 준비도

- 

### 건강 / 체력

- 

### 재정적 여유

- 

## 5. 무엇이 가짜 진척이었나?

- 

## 6. 프로젝트 리뷰

```dataview
TABLE status, domain, subdomain, file.mday AS updated
FROM "20_Projects"
WHERE type = "project" AND status != "archived"
SORT file.mday DESC
```

## 7. 커리어 / 포트폴리오 리뷰

### 이력서에 쓸 만한 진척

- 

### 링크드인에 올릴 만한 업데이트

- 

### GitHub / 공개 산출물 후보

- 

### 인터뷰 스토리 후보

- 

## 8. 기술 리뷰

### 만든 것

- 

### 배운 것

- 

### 디버깅한 것

- 

### 드러난 약점

- 

### 다음 달 기술적 과제

- 

## 9. 투자 / 재정 리뷰

### 납입

- 

### 자산 배분 생각

- 

### 리스크 메모

- 

### 다시 검토할 결정

- 

## 10. 건강 / 체력 리뷰

### 트레이닝

- 

### 식단

- 

### 수면

- 

### 에너지 패턴

- 

### 회복 / 부상 메모

- 

## 11. 회고 / 정체성 리뷰

### 반복되는 주제

- 

### 의사결정 패턴

- 

### 감정 사이클

- 

### 창업자 정체성 신호

- 

## 12. 이번 달 주간 리뷰

```dataview
TABLE week, status, file.mday AS updated
FROM "02_Daily/weeks"
WHERE type = "weekly"
SORT file.name DESC
LIMIT 6
```

## 13. 열린 태스크

```tasks
not done
tags include #task
sort by due
sort by priority
```

## 14. 다음 달 미션

- [ ] #task 
- [ ] #task 
- [ ] #task 

## 15. 월간 LLM 리뷰 프롬프트

월말에 이 프롬프트를 쓸 것:

```text
이번 달 월간 리뷰, 이번 달 주간 리뷰들, 진행 중인 프로젝트 노트, 최근 회고 노트, 커리어 노트를 읽어라.

사람이 쓴 원본 노트는 다시 쓰지 마라.

다음 항목만 업데이트하라:
- 10_Wiki/
- 20_Projects/ 의 관련 프로젝트 요약 파일
- 30_Career/ 의 관련 전략 파일
- 00_System/log.md
- 필요하면 00_System/index.md

다음을 만들어라:
1. 간결한 월간 종합
2. 진짜 진척 vs 가짜 진척
3. 반복되는 병목
4. 커리어/창업자 포지셔닝 업데이트
5. 기술 역량 업데이트
6. 계속할지, 보류할지, 접을지 판단할 프로젝트 목록
7. 다음 달을 위한 미션 세 가지
```
