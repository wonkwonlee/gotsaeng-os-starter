---
type: source
status: seed
domain:
subdomain:
source_type: llm-conversation
model:
date: <% tp.date.now("YYYY-MM-DD") %>
created: <% tp.date.now("YYYY-MM-DDTHH:mm") %>
llm_access: immutable
privacy: private
sources: []
ingested_into: []
tags:
  - source
  - conversation
---

# <% tp.file.title %>

> 변경 불가능한 원본 LLM 대화 기록("광석"). 대화를 있는 그대로 옮겨 적어라 — 절대 의역해서
> 흐리지 마라. 쓸모 있는 통찰은 Ingest 워크플로우를 통해 `10_Wiki/`로 편입되고, 이때
> `status: ingested` + `ingested_into:`가 채워진다.

# Question



# Answer


