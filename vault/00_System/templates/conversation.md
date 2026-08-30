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

> Immutable raw LLM conversation (the "ore"). Capture the exchange verbatim;
> do not paraphrase it away. Durable insight gets pulled into `10_Wiki/` via
> the Ingest workflow, which then sets `status: ingested` + `ingested_into:`.

# Question



# Answer


