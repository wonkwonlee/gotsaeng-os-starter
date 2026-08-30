---
type: source
status: seed
domain: technical
subdomain: knowledge-management
date: 1970-01-01
created: 1970-01-01T00:00
llm_access: immutable
privacy: internal
tags:
  - source
  - example
---

# (예시) 아티클: 개인 지식 관리 시스템은 왜 실패하는가

> **예시 노트.** `ingest-source` 워크플로우에 들어가는 "원본"이 어떤 모습인지 보여준다.
> 이 폴더는 **Immutable** — AI가 읽기만 하고 절대 수정하지 않는다. 지워도 된다.

## Source Metadata

- **Author / Origin:** (가상의 아티클)
- **URL / Location:** —
- **Date published:** —
- **Type:** article

## Raw Notes / Highlights

> 불변. 인용과 핵심 구절을 그대로 옮긴다. 원문을 요약으로 뭉개지 않는다.

- "대부분의 개인 위키는 정보가 부족해서가 아니라 **유지보수 비용** 때문에 죽는다."
- 저자 주장: 노트를 만드는 비용은 낮고, 노트 사이의 연결을 최신으로 유지하는 비용이 높다.
- 6개월 넘게 살아남은 시스템의 공통점: (1) 캡처가 마찰이 없고 (2) 정리 작업이 정기적으로 예약되어 있음.

## Extracted Entities & Claims

- **Claim:** 유지보수 비용 > 생성 비용 → 이 지점을 자동화하면 시스템이 살아남는다.
- **Entity:** "정리 작업의 정기 예약" ≈ 이 vault의 `wiki-lint` 워크플로우

## Contradictions / Open Questions

- 저자는 태그보다 폴더가 낫다고 주장하는데, 이 vault는 둘 다 쓴다. 실제로 충돌하는지 관찰 필요.

## Integration Targets (which wiki pages this feeds)

- [[10_Wiki/90_Synthesis/llm-wiki-operating-model]] — "역할 분담" 섹션의 근거를 보강

## Suggested Artifacts

- 6개월 뒤 "이 시스템이 살아남았는가" 회고 글
