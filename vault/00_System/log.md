---
type: log
status: active
domain: system
llm_access: owned
privacy: private
tags:
  - log
---

# Work Log

> **시간순, append-only.** 에이전트가 ingest / triage / lint / synthesize를 할 때마다 여기 한 줄 남긴다.
> 접두어 형식을 고정해두면 grep이 쉬워진다: `grep "^## \[" log.md | tail -10`

형식:

```
## [YYYY-MM-DD] <type> | <title>
- 무엇을 했는지 한두 줄
- 변경/생성된 파일
```

`<type>`: `ingest` · `triage` · `lint` · `synthesize` · `rollup` · `query` · `project`

---

## [1970-01-01] system | vault initialized

- gotsaeng-os-starter 템플릿에서 vault 생성
- 여기서부터 당신의 기록이 시작된다. 위 줄은 지워도 된다.
