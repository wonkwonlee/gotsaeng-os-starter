# DB 스키마

Obsidian 버전의 YAML frontmatter를 Notion 데이터베이스 속성으로 옮긴 것.
**속성을 채우지 않으면 AI가 필터링을 못 하고, 그러면 이 시스템이 작동하지 않는다.**

---

## 🧠 Wiki (AI 소유)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | 페이지 제목 |
| Status | Select | `seed` · `active` · `review` · `evergreen` · `archived` |
| Domain | Select | `self` `career` `technical` `founder` `investing` `health` `synthesis` |
| Subdomain | Text | 자유 |
| Sources | Relation → Sources | 이 페이지를 만든 원본들 |
| Related | Relation → Wiki (self) | 관련 위키 페이지 (Obsidian의 `[[link]]` 대체) |
| Created | Created time | 자동 |
| Updated | Last edited time | 자동 |
| Privacy | Select | `private` · `internal` · `public_candidate` · `public` |
| Tags | Multi-select | 자유 |

**`Sources`와 `Related` 관계 속성이 이 시스템의 핵심이다.**
이게 없으면 출처 추적도, 고아 페이지 탐지도, 연쇄 정리도 불가능하다.

### 페이지 본문 구조 (권장)

```
> 한 줄 정의

## Summary
## Key Points
## Details
## Contradictions / Uncertainty     ← 모순과 불확실성을 여기 남긴다
## Open Questions
## Links
```

---

## 📚 Sources (불변)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | 자료 제목 |
| Type | Select | `paper` `article` `book` `video` `report` `conversation` |
| Author | Text | |
| URL | URL | |
| Status | Select | `seed` · `ingested` |
| Ingested into | Relation → Wiki | 어떤 위키 페이지로 흡수됐는지 |
| Date | Date | 발행일 |
| Domain | Select | Wiki와 동일 |

**규칙: AI는 이 DB의 페이지 본문을 절대 수정하지 않는다.** 속성(`Status`, `Ingested into`)만 갱신한다.

---

## 🗓 Daily (사람 소유)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | `[RAW] 2026-03-14` — **`[RAW]` 접두어가 보호 장치다** |
| Date | Date | |
| Energy | Select | `high` `mid` `low` |
| Sleep | Number | 시간 |

### 본문 구조

```
## 오늘의 일기
## 몸
## 가볍게 남기기
- 🎯 오늘 한 걸음:
- 💡 배운 것 / 떠오른 생각:
- 📌 캡처 / 내일 할 일:
```

마지막 세 줄이 주간 롤업과 패턴 추출의 연료다.

---

## 🪞 Reflection (사람 소유)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | `[RAW] ...` |
| Date | Date | |
| Subdomain | Text | |
| Extracted | Checkbox | AI가 패턴을 뽑아갔는지 |

---

## 🛠 Projects (협력)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | |
| Status | Select | `idea` `active` `paused` `shipped` `archived` |
| Domain | Select | |
| Next step | Text | 다음 한 걸음 — 비어 있으면 그 프로젝트는 멈춘 것이다 |
| Wiki | Relation → Wiki | |

---

## 📤 Output (AI 소유)

| 속성 | 타입 | 값 / 설명 |
|---|---|---|
| Name | Title | |
| Format | Select | `post` `writeup` `deck` `resume bullet` `interview story` |
| Status | Select | `draft` `review` `published` |
| Audience | Text | |
| Sources | Relation → Wiki | 어떤 위키 페이지에서 나왔는지 |
