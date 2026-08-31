# 05. Notion 버전

> 🇺🇸 English version: [05-notion.md](05-notion.md)

**된다. 다만 다르다.** 무엇이 되고 무엇이 안 되는지 먼저 정직하게 정리한다.

---

## Notion으로도 되는 이유

Claude에 **Notion 커넥터**를 연결하면 Claude가 당신의 Notion 워크스페이스를
직접 검색하고, 페이지를 읽고, 새 페이지를 만들고, 기존 페이지를 수정할 수 있다.
(claude.ai → 설정 → 커넥터에서 Notion 연결)

즉 "AI가 내 위키를 유지보수한다"는 이 시스템의 핵심은 Notion에서도 성립한다.

## 그럼에도 Obsidian이 더 나은 이유

| | Obsidian + Claude Code | Notion + Notion 커넥터 |
|---|---|---|
| AI의 파일 접근 | 로컬 파일 직접 읽기/쓰기 | API 경유 (느리고 호출 수 제한) |
| 한 번에 훑는 범위 | 폴더 전체를 한 번에 grep | 검색 API로 몇 페이지씩 |
| 워크플로우(스킬) | 저장소 안 파일 → 버전 관리·공유 가능 | Claude 계정 안 프로젝트/프롬프트로 관리 |
| 권한 모델 | 폴더 경로로 명확히 강제 | 페이지 단위 — 지시문에 의존 |
| 링크 그래프 | `[[wikilink]]` + 그래프 뷰 | 백링크는 되지만 그래프 뷰 없음 |
| 데이터 소유 | 내 디스크의 `.md` 파일 | Notion 서버 (익스포트는 가능) |
| 오프라인 | 완전 동작 | 제한적 |
| 비용 | Obsidian 무료 + Claude 구독 | Notion 요금제 + Claude 구독 |
| 모바일 캡처 | 되지만 투박함 | **훨씬 낫다** |
| 협업/공유 | 약함 | **강함** |

**한 줄 요약:** Notion은 *캡처와 공유*가 강하고, Obsidian은 *AI가 대량으로 정리하는 일*이 강하다.
이 시스템의 가치는 후자에 몰려 있다.

## 그래서 어떻게 권할까

- **혼자 쓰고, 깊게 쌓고 싶다** → Obsidian
- **이미 Notion에 모든 게 있다** → Notion으로 시작. 옮기는 비용이 시작 안 하는 것보다 크다
- **팀/가족과 공유해야 한다** → Notion
- **터미널이 무섭다** → Notion, 또는 Obsidian + Claude 데스크톱 앱 ([01번 문서](01-setup-obsidian.ko.md) 길 B)

> 마크다운은 어디로든 나갈 수 있다. Obsidian → Notion 이사는 쉽고, 반대는 지저분하다.
> 애매하면 Obsidian으로 시작하는 쪽이 선택지를 더 오래 남긴다.

---

## Notion 버전 세팅

**[`notion/`](../notion/) 폴더**에 필요한 것이 들어 있다.

1. **[`notion/notion-import/`](../notion/notion-import/)** 의 마크다운 파일들을
   Notion에서 **Import → Markdown**으로 가져온다. 페이지 구조가 만들어진다.
2. **운영 지시문 페이지**(`00-operating-instructions`)를 워크스페이스 최상단에 둔다.
   이게 Obsidian 버전의 `CLAUDE.md`에 해당한다.
3. Claude에 Notion 커넥터를 연결한다.
4. 매 대화의 시작을 이렇게 연다:

   ```
   Notion의 "갓생 OS / 운영 지시문" 페이지를 먼저 읽고, 거기 규칙대로 작업해줘.
   ```

   Claude Projects(또는 프로젝트 지침)를 쓴다면 이 문장을 프로젝트 지침에 박아두면
   매번 칠 필요가 없다 — Obsidian 버전에서 `CLAUDE.md`가 자동으로 읽히는 것과 비슷해진다.

5. 워크플로우 프롬프트는 **[`notion/prompt-pack.md`](../notion/prompt-pack.md)** 에서 복사해 쓴다.

## Notion 버전에서 특히 신경 쓸 것

**데이터베이스 속성 = frontmatter.** Obsidian의 YAML 필드를 Notion DB 속성으로 옮겨두면
AI가 상태·도메인·출처로 필터링할 수 있다. 이걸 안 하면 그냥 페이지 더미가 된다.
스키마는 `notion/notion-import/03-database-schema.md`에 있다.

**"원본은 고치지 않는다"를 지시문으로만 강제한다.** Notion에는 폴더 권한 같은 게 없으므로,
일기와 회고 DB에는 페이지 제목 앞에 `[RAW]`를 붙이고 지시문에
"`[RAW]`로 시작하는 페이지는 절대 수정하지 않는다"를 넣는 식의 관례가 필요하다.
느슨하지만, 없는 것보다 훨씬 낫다.

**한 번에 시키는 양을 줄인다.** API 경유라서 "위키 전체 lint" 같은 작업은 잘 안 된다.
"이 데이터베이스의 seed 상태 페이지만 점검해줘"처럼 범위를 좁혀야 한다.

다음 → **[06. FAQ](06-faq.ko.md)**
