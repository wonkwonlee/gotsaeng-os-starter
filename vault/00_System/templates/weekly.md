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

# Weekly Review - <% tp.date.now("GGGG-[W]WW") %>

## 1. Weekly Snapshot

- Energy:
- Focus:
- Health:
- Career:
- Technical:
- Projects:
- Investing:
- Reflection:

## 2. Wins

- 

## 3. Bottlenecks

- 

## 4. Fake Progress Detected

- 

## 5. Career / Founder Compounding

### What increased my leverage?

- 

### What became clearer?

- 

### What should be converted into a public artifact?

- 

## 6. Technical Progress

### Built

- 

### Learned

- 

### Debugged

- 

### Next technical edge

- 

## 7. Project Status

```dataview
TABLE status, domain, subdomain, file.mday AS updated
FROM "20_Projects"
WHERE type = "project" AND status != "archived"
SORT file.mday DESC
```

## 8. Open Tasks

```tasks
not done
tags include #task
sort by due
sort by priority
```

## 9. Daily Notes This Week

```dataview
TABLE date, status, file.mday AS updated
FROM "02_Daily/days"
WHERE type = "daily"
SORT file.name DESC
LIMIT 7
```

## 10. Reflection Notes This Week

```dataview
TABLE date, subdomain, file.mday AS updated
FROM "03_Reflection"
WHERE type = "reflection"
SORT file.mday DESC
LIMIT 10
```

## 11. Next Week Missions

- [ ] #task 
- [ ] #task 
- [ ] #task 

## 12. LLM Review Prompt

Use this prompt at the end of the week:

```text
Read this weekly review, the linked daily notes, recent project notes, and recent reflection notes.

Do not rewrite human-owned original notes.

Update only:
- 10_Wiki/
- 20_Projects/ relevant project summary files
- 00_System/log.md
- 00_System/index.md if needed

Find:
1. Real progress
2. Fake progress
3. Repeated bottlenecks
4. Career compounding opportunities
5. Technical project opportunities
6. One highest-leverage mission for next week
```
