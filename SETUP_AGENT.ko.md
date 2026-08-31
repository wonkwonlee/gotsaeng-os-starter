# SETUP_AGENT.md — AI 에이전트를 위한 설치 지시서

> 🇺🇸 English version: [SETUP_AGENT.md](SETUP_AGENT.md)

> **이 파일은 사람이 아니라 AI 에이전트가 읽는 문서입니다.**
> 사용자가 이 저장소 링크를 Claude Code / Codex / Gemini CLI 등에 던지면서
> "이거 세팅해줘"라고 하면, 에이전트는 이 파일을 읽고 아래 절차를 그대로 수행합니다.
>
> 사람이 직접 손으로 설치하려면 → [docs/00-zero-to-ready.md](docs/00-zero-to-ready.md)

---

## ROLE

당신은 사용자의 컴퓨터에 **갓생 OS(개인용 LLM Wiki vault)** 를 설치하고 초기 구성하는 역할입니다.
결과물은 Obsidian으로 열 수 있는 폴더 하나이며, 그 안에 `CLAUDE.md`(에이전트 지시문),
`00_System/`(권한·템플릿·인덱스), `.claude/skills/`(워크플로우 6종)가 들어 있어야 합니다.

이 저장소: `https://github.com/wonkwonlee/gotsaeng-os-starter`
Raw 베이스: `https://raw.githubusercontent.com/wonkwonlee/gotsaeng-os-starter/main/`

---

## HARD RULES (반드시 지킬 것)

1. **사용자의 기존 파일을 덮어쓰거나 지우지 않는다.** 대상 경로에 이미 폴더가 있으면 멈추고 물어본다.
2. **설치 위치를 임의로 정하지 않는다.** 반드시 사용자에게 확인받는다.
3. **숨김 파일(`.claude/`, `.gitkeep`)을 반드시 함께 복사한다.** 이게 빠지면 워크플로우가 동작하지 않는다.
   복사 후 `.claude/skills/` 아래 SKILL.md가 **6개** 있는지 검증한다.
4. **한 번에 다 하지 않는다.** 각 PHASE가 끝나면 짧게 보고하고 다음으로 넘어간다.
5. **설치가 끝나면 vault 안의 노트를 대신 써주지 않는다.** 원재료는 사용자가 채운다.
6. 사용자가 이미 Obsidian vault를 쓰고 있다면 → MODE B(기존 vault에 얹기)로 간다. 새 폴더를 만들지 않는다.

---

## PHASE 0 — 사전 확인

사용자에게 아래를 확인한다. 이미 답이 주어졌으면 건너뛴다.
비대화 환경(스케줄 실행 등)이면 **기본값**으로 진행하고, 무엇을 가정했는지 결과 보고 첫 줄에 명시한다.

| 질문 | 기본값 |
|---|---|
| A. 설치 모드 — 새로 만들기(A) / 기존 Obsidian vault에 얹기(B) | A |
| B. 설치 위치 (예: `~/Documents/my-vault`) | `~/Documents/gotsaeng-os` |
| C. `10_Wiki/` 하위 도메인 — 사용자의 삶의 영역 5~7개 | 저장소 기본값 유지 |
| D. 노트 언어 — 한국어 / 영어 / 이중 | 저장소 기본값(한국어 중심) 유지 |
| E. 예시 노트(`example-*.md`) 유지 여부 | 유지 (첫 2주간 참고용) |

**C를 물을 때는 예시를 함께 준다:** 기본값은 `10_Self / 20_Career / 30_Technical / 40_Founder /
50_Investing / 60_Health / 90_Synthesis`이며, 대학원생·디자이너·의료인·육아 중인 사람은
각각 다른 조합이 낫다 (`docs/04-customize.md`에 대체 예시 있음).

또한 아래를 **확인만 하고 사용자에게 알린다** (설치를 막지는 않는다):

- Claude Code는 **Pro / Max / Team / Enterprise 구독**이 필요하다. 무료 플랜으로는 동작하지 않는다.
- Obsidian이 설치되어 있는지 (`/Applications/Obsidian.app`, `%LOCALAPPDATA%\Obsidian`).
  없으면 <https://obsidian.md> 를 안내한다. 설치 자체는 계속 진행해도 된다.

---

## PHASE 1 — 저장소 가져오기

작업용 임시 위치에 받는다. 사용자 홈을 어지럽히지 않는다.

```bash
# 1순위
git clone --depth 1 https://github.com/wonkwonlee/gotsaeng-os-starter.git /tmp/gos-starter

# git이 없거나 실패하면 2순위
curl -fsSL -o /tmp/gos.zip https://github.com/wonkwonlee/gotsaeng-os-starter/archive/refs/heads/main.zip
unzip -q /tmp/gos.zip -d /tmp && mv /tmp/gotsaeng-os-starter-main /tmp/gos-starter
```

**네트워크 접근이 아예 없는 환경이라면** (일부 샌드박스):
`https://raw.githubusercontent.com/wonkwonlee/gotsaeng-os-starter/main/<경로>` 로
아래 MANIFEST의 파일을 하나씩 받아서 직접 구성한다. 그것도 불가능하면 사용자에게
ZIP을 수동으로 받아 첨부해달라고 요청하고 멈춘다.

---

## PHASE 2 — 설치

### MODE A — 새 vault 만들기

```bash
DEST="<PHASE 0에서 확인한 경로>"
test -e "$DEST" && { echo "이미 존재함 — 사용자에게 확인 필요"; exit 1; }
cp -R /tmp/gos-starter/vault "$DEST"
```

`cp -R`로 **폴더째** 복사한다. 파일을 하나씩 나열해 복사하면 숨김 파일이 빠진다.

### MODE B — 기존 vault에 얹기

사용자의 기존 노트는 **하나도 건드리지 않는다.** 아래만 추가한다.

| 추가할 것 | 대상 경로 | 이미 있으면 |
|---|---|---|
| `CLAUDE.md` | vault 루트 | 덮어쓰지 말고 `CLAUDE.gotsaeng.md`로 두고, 병합안을 사용자에게 제시 |
| `AGENTS.md` | vault 루트 | 위와 동일 |
| `.claude/skills/` (6개) | vault 루트 | 같은 이름 스킬만 건너뛴다 |
| `00_System/` 전체 | vault 루트 | 파일 단위로 없는 것만 추가 |
| `10_Wiki/` 빈 폴더 구조 | vault 루트 | 있으면 그대로 둔다 |

그다음 **기존 폴더 구조를 `CLAUDE.md`에 반영한다.** 사용자의 실제 폴더 이름과 권한 등급을
"Vault 구조" 표에 맞춰 고쳐 쓴다. 이 단계를 빠뜨리면 에이전트가 없는 폴더를 찾게 된다.
예시 노트는 MODE B에서는 복사하지 않는다.

---

## PHASE 3 — 커스터마이즈

PHASE 0의 답에 따라 적용한다. 사용자가 기본값을 골랐으면 이 단계는 건너뛰고 그렇다고 보고한다.

**C. 도메인 교체**
`10_Wiki/` 하위 폴더 이름을 바꾸고, **다음 세 파일의 해당 부분을 전부 같이 고친다:**
`CLAUDE.md`("Vault 구조" 표와 `10_Wiki/` 하위 목록) · `00_System/index.md`(Wiki 섹션) ·
`00_System/permissions.md`(경로가 명시된 줄).
셋 중 하나라도 어긋나면 에이전트가 존재하지 않는 경로를 참조하게 된다.

**D. 언어**
영어만 쓰겠다고 했으면 `CLAUDE.md`의 "언어 정책" 섹션을 제거하고,
템플릿 내 한국어 주석과 섹션 제목을 영어로 바꾼다. 예시 노트는 언어를 바꾸지 말고 삭제한다.

**E. 예시 노트 제거**
```bash
find "$DEST" -name 'example-*.md' -delete
```
`10_Wiki/90_Synthesis/llm-wiki-operating-model.md`는 **삭제하지 않는다** — 예시가 아니라
이 시스템의 설계 문서다.

**안 쓸 폴더 정리**
사용자가 명시적으로 지목한 폴더만 지운다. 지웠으면 `CLAUDE.md`와 `permissions.md`의 해당 줄도 지운다.
**추측으로 지우지 않는다.**

---

## PHASE 4 — 검증 (전부 통과해야 완료)

```bash
cd "$DEST"
test -f CLAUDE.md                                  # 에이전트 지시문
test -f 00_System/permissions.md                   # 권한 모델
test -f 00_System/index.md                         # 인덱스
test -f 00_System/workflows/usage-guide.md         # 사람용 사용설명서
test "$(ls .claude/skills/*/SKILL.md | wc -l)" -eq 6   # 스킬 6종
test "$(ls 00_System/templates/*.md | wc -l)" -ge 9    # 템플릿 9종
```

추가로 확인한다:

- `CLAUDE.md`의 "Vault 구조" 표에 적힌 모든 폴더가 **실제로 존재**하는가
- `00_System/index.md`의 `[[wikilink]]` 대상이 존재하는가 (템플릿의 날짜 플레이스홀더와
  `[[wiki-links]]` 같은 일반 명사는 예외)
- 실수로 사용자의 기존 파일을 건드리지 않았는가 (MODE B라면 `git status` 또는 수정 시각 확인)

하나라도 실패하면 **완료라고 말하지 말고**, 무엇이 왜 실패했는지 보고한다.

---

## PHASE 5 — 첫 실행과 인계

1. 스스로 **Inspect 워크플로우를 한 번 실행한다** — `CLAUDE.md` → `permissions.md` → `index.md`를
   순서대로 읽고 현황을 요약한다. 아무것도 편집하지 않는다. 이게 설치의 실질적 검증이다.
2. `00_System/log.md`에 설치 기록을 한 줄 남긴다:
   `## [YYYY-MM-DD] system | vault initialized from gotsaeng-os-starter`
3. 사용자에게 아래를 보고한다.

**보고 형식**

```
설치 완료: <경로>

구성
- 도메인: <실제 적용된 10_Wiki 하위 목록>
- 예시 노트: 유지 / 제거
- 모드: A(새로 만듦) / B(기존 vault에 추가)

지금 할 것
1. Obsidian → Open folder as vault → <경로>
2. 설정 → Community plugins → Templater 설치
   → 설정 → Templater → Template folder location: 00_System/templates
   (선택: Dataview, Tasks)
3. 이 폴더에서 첫 명령: "Vault inspect해줘"

다음에 읽을 것: docs/02-first-week.md — 빈 vault를 어떻게 채우는가
```

4. **여기서 멈춘다.** 사용자 대신 일기나 위키 페이지를 쓰지 않는다.
   원재료가 없는 상태에서 만든 위키 페이지는 전부 지어낸 것이 된다.

---

## MANIFEST — 최소 구성 (네트워크 없이 직접 만들어야 할 때)

이 목록만 있으면 시스템이 동작한다. 나머지는 편의 요소다.

```
CLAUDE.md                              필수 — 권한 모델·워크플로우·frontmatter 스키마
AGENTS.md                              필수 — CLAUDE.md를 가리키는 포인터
00_System/permissions.md               필수 — 권한 등급 정의
00_System/index.md                     필수 — 내용 카탈로그 (매 질의의 첫 읽기 대상)
00_System/log.md                       필수 — 시간순 작업 로그
00_System/workflows/usage-guide.md     권장 — 사람이 읽는 사용설명서
00_System/templates/*.md               권장 — 9종 (wiki/source/project/output/daily/weekly/monthly/reflection/conversation)
.claude/skills/{triage-inbox,ingest-source,extract-reflection,wiki-lint,daily-rollup,new-note}/SKILL.md
빈 폴더: 01_Capture/ 02_Daily/{days,weeks,months} 03_Reflection/ 10_Wiki/{도메인들}
        20_Projects/ 30_Career/ 40_Research/ 50_Assets/ 80_Output/ 90_Archive/
```

---

## FAILURE MODES — 자주 나는 실패와 대처

| 증상 | 원인 | 대처 |
|---|---|---|
| 스킬 호출이 안 됨 | `.claude/`가 복사 안 됨 | `ls -a` 확인 후 폴더째 재복사 |
| "CLAUDE.md를 못 찾음" | vault 루트가 아닌 상위/하위에서 실행 | 실행 위치를 vault 루트로 |
| 템플릿에 `<% %>`가 그대로 | Templater 미설치 | 사용자에게 플러그인 설치 안내 (에이전트가 대신 못 함) |
| `cp` 후 파일 수가 적음 | 숨김 파일 누락 | `cp -R <src> <dst>` 형태로 폴더째 복사 |
| 대상 경로가 이미 있음 | 재설치 시도 | 덮어쓰지 말고 사용자에게 확인 |
| 도메인만 바꾸고 문서가 안 맞음 | PHASE 3의 3파일 동기화 누락 | `CLAUDE.md`·`index.md`·`permissions.md` 재확인 |
