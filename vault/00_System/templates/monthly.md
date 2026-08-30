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

# Monthly Review - <% tp.date.now("YYYY-MM") %>

## 1. Monthly Snapshot

- Energy:
- Health:
- Career:
- Technical:
- Projects:
- Investing:
- Life admin:
- Reflection:
- Relationships / Network:
- Overall Direction:

## 2. Major Wins

- 

## 3. Major Bottlenecks

- 

## 4. What Actually Compounded?

### Career capital

- 

### Technical capability

- 

### Founder readiness

- 

### Health / stamina

- 

### Financial resilience

- 

## 5. What Was Fake Progress?

- 

## 6. Projects Review

```dataview
TABLE status, domain, subdomain, file.mday AS updated
FROM "20_Projects"
WHERE type = "project" AND status != "archived"
SORT file.mday DESC
```

## 7. Career / Portfolio Review

### Resume-worthy progress

- 

### LinkedIn-worthy updates

- 

### GitHub / public artifact candidates

- 

### Interview story candidates

- 

## 8. Technical Review

### Built

- 

### Learned

- 

### Debugged

- 

### Weak areas exposed

- 

### Next month's technical edge

- 

## 9. Investing / Financial Review

### Contributions

- 

### Allocation thoughts

- 

### Risk notes

- 

### Decisions to revisit

- 

## 10. Health / Stamina Review

### Training

- 

### Food

- 

### Sleep

- 

### Energy pattern

- 

### Recovery / injury notes

- 

## 11. Reflection / Identity Review

### Repeated themes

- 

### Decision patterns

- 

### Emotional cycles

- 

### Founder identity signal

- 

## 12. Weekly Reviews This Month

```dataview
TABLE week, status, file.mday AS updated
FROM "02_Daily/weeks"
WHERE type = "weekly"
SORT file.name DESC
LIMIT 6
```

## 13. Open Tasks

```tasks
not done
tags include #task
sort by due
sort by priority
```

## 14. Next Month Missions

- [ ] #task 
- [ ] #task 
- [ ] #task 

## 15. Monthly LLM Review Prompt

Use this prompt at the end of the month:

```text
Read this monthly review, this month's weekly reviews, active project notes, recent reflection notes, and career notes.

Do not rewrite human-owned original notes.

Update only:
- 10_Wiki/
- 20_Projects/ relevant project summary files
- 30_Career/ relevant strategy files
- 00_System/log.md
- 00_System/index.md if needed

Produce:
1. A concise monthly synthesis
2. Real progress vs fake progress
3. Repeated bottlenecks
4. Career/founder positioning update
5. Technical capability update
6. Projects to continue, pause, or kill
7. Three missions for next month
```
