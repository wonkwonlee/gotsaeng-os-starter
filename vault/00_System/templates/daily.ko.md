---
type: daily
status: active
domain: life
date: <% tp.date.now("YYYY-MM-DD") %>
created: <% tp.date.now("YYYY-MM-DDTHH:mm") %>
llm_access: read_only
privacy: private
tags:
  - daily
---

# <% tp.date.now("YYYY-MM-DD") %>

<< [[<% tp.date.now("YYYY-MM-DD", -1) %>]] | [[<% tp.date.now("YYYY-MM-DD", 1) %>]] >>

## 오늘의 일기

<!-- 그냥 편하게. 오늘 있었던 일, 느낀 것, 생각.
     이 폴더는 Human-Owned다 — AI가 절대 고쳐 쓰지 않는다. 문장이 엉망이어도 상관없다. -->



---

## 루틴 체크

- [ ] 
- [ ] 

## 몸

<!-- 운동, 컨디션, 수면. 예: 벤치 60kg 5x5 / 러닝 3km / 6시간 잤고 오후에 처짐 -->


## 가볍게 남기기 (쓰고 싶은 것만)

- 🎯 오늘 한 걸음:
- 💡 배운 것 / 떠오른 생각:
- 📌 캡처 / 내일 할 일:

<!-- 이 세 줄이 이 시스템의 연료다.
     주간 롤업(daily-rollup)과 반복 패턴 추출(extract-reflection)이 여기서 재료를 가져간다. -->
