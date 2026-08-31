🇺🇸 [English](README.md) · 🇰🇷 한국어 (현재 문서)

# 갓생 OS — 스타터 킷

**개인용 세컨드 브레인을 "AI가 유지보수하는 위키"로 운영하는 템플릿.**
Obsidian 폴더 하나 + 지시문 파일 두 개 + 스킬 여섯 개가 전부다.

> 이건 앱이 아니다. 설치할 것도, 로그인할 것도, 구독할 것도 없다.
> **당신 컴퓨터의 마크다운 파일**과, 그 파일을 규칙에 따라 관리하는 AI 에이전트가 있을 뿐이다.

---

## 이게 뭐가 다른데?

대부분의 "AI + 노트" 조합은 **RAG**다. 질문할 때마다 원본에서 답을 다시 끌어내고,
아무것도 남기지 않는다. 6개월을 써도 첫날과 같은 상태다.

이 시스템은 **지식을 한 번 컴파일해서 계속 최신으로 유지한다.**
자료가 들어오면 AI가 읽고 기존 위키 페이지에 *통합*한다 — 개념을 갱신하고, 페이지를 연결하고,
모순되는 주장을 표시한다. 질문을 던지기 *전에* 정리가 끝나 있다.

> **기본 원칙: 요약만 하지 말고, 통합하라.**

```
원본 노트(광석) → 위키 페이지(합금) → 프로젝트(기계) → 아웃풋(세상에 나가는 것)
   01_ 02_ 03_ 40_        10_                20_                  80_
```

개인 위키가 죽는 이유는 정보가 부족해서가 아니라 **유지보수 비용** 때문이다.
사람은 소스를 고르고, 질문하고, 의미를 결정한다. AI는 그 나머지 — 상호참조, 요약, 수십 페이지의
일관성 — 를 전부 맡는다. 유지 비용이 0에 가까워지면, 위키가 실제로 유지된다.

---

## 시작하기 — 세 갈래

### ⚡ 갈래 1. AI에게 시키기 (제일 쉬움)

Claude Code, Claude 데스크톱 앱, Codex, Gemini CLI 등 **파일을 다룰 수 있는 AI**에게
아래를 그대로 복사해 붙여넣으세요.

```
https://github.com/wonkwonlee/gotsaeng-os-starter 의 SETUP_AGENT.ko.md 를 읽고,
그 절차대로 내 컴퓨터에 갓생 OS를 세팅해줘.
설치 위치랑 내 삶의 도메인은 나한테 먼저 물어봐줘.
```

AI가 저장소를 받아오고, 설치 위치와 도메인을 물어보고, 폴더를 만들고, 검증까지 한 뒤
"이제 Obsidian에서 이 폴더를 여세요"까지 안내합니다.

지시서는 [`SETUP_AGENT.ko.md`](SETUP_AGENT.ko.md)에 있습니다 (영어 기본판은 [`SETUP_AGENT.md`](SETUP_AGENT.md)) — 사람이 읽으라고 쓴 문서가 아니라
**에이전트가 따라 하도록 쓴 절차서**입니다. 무엇을 묻고, 무엇을 덮어쓰지 않고,
무엇을 검증하는지가 명시되어 있습니다.

> 이미 Obsidian을 쓰고 있어도 됩니다. AI가 기존 vault에 얹는 모드(MODE B)로 처리합니다 —
> 당신의 기존 노트는 건드리지 않습니다.

### 🐣 갈래 2. 아무것도 안 깔려 있음

터미널을 열어본 적 없고, git이 뭔지 모른다면
→ **[docs/00. 아무것도 없는 상태에서 시작하기](docs/00-zero-to-ready.ko.md)**

명령어를 한 줄도 치지 않습니다. Obsidian + Claude 데스크톱 앱만 설치하면 됩니다.
필요한 것과 비용부터 정리되어 있습니다.

### 🛠 갈래 3. 터미널을 씀

```bash
git clone https://github.com/wonkwonlee/gotsaeng-os-starter.git
cp -R gotsaeng-os-starter/vault ~/Documents/my-vault
cd ~/Documents/my-vault && claude
```

Obsidian에서 **Open folder as vault** → 그 폴더 선택.
플러그인·동기화·문제 해결은 → **[docs/01. 설치](docs/01-setup-obsidian.ko.md)**

---

## 첫 명령

어느 갈래로 왔든, 첫 명령은 이거 하나입니다.

```
Vault inspect해줘. 지금 상태 리포트해줘.
```

AI가 `CLAUDE.md` → `permissions.md` → `index.md`를 읽고 현황을 보고합니다.
**아무것도 편집하지 않습니다.** 여기서부터 시작입니다.

---

## 안에 뭐가 들어 있나

```
vault/
├── CLAUDE.md              ← AI 지시문. 이 시스템의 심장 (권한·워크플로우·frontmatter 스키마)
├── AGENTS.md              ← Codex/Gemini CLI 등을 위한 포인터
├── .claude/skills/        ← 워크플로우 6종 (triage / ingest / extract / lint / rollup / new-note)
├── 00_System/             ← index, log, permissions, 템플릿 9종, 사용설명서
├── 01_Capture/            ← 빠른 캡처 (inbox, 스치는 생각, 웹클립)
├── 02_Daily/              ← 일간·주간·월간 로그          [사람 소유]
├── 03_Reflection/         ← 회고·에세이·정체성            [사람 소유]
├── 10_Wiki/               ← AI 합성 레이어 — 지속되는 지식 [AI 소유]
├── 20_Projects/           ← 프로젝트 작업 공간            [협력]
├── 30_Career/             ← 이력서, 지원, 면접 준비        [협력]
├── 40_Research/           ← 논문·아티클 원본, LLM 대화 로그 [불변]
├── 50_Assets/  80_Output/  90_Archive/
└── (example-*.md 예시 노트 몇 개 — 다 읽었으면 지우면 된다)
```

**핵심은 폴더가 아니라 권한 모델이다.**

| 등급 | 폴더 | AI가 할 수 있는 것 |
|---|---|---|
| **AI 소유** | `10_Wiki/` `80_Output/` | 자유롭게 생성·편집·연결 |
| **사람 소유** | `02_Daily/` `03_Reflection/` | 읽고 요약만. **원문 재작성 금지** |
| **협력** | `20_Projects/` `30_Career/` | 설계·태스크 문서 편집. 실험 로그 삭제 금지 |
| **불변** | `40_Research/` `50_Assets/` | 읽기만 |

이 한 장의 표가 시스템 전체를 지탱한다. 날것의 사고는 보존하고, 그 위에 구조화된 합성을 쌓는다.

---

## 여섯 개의 워크플로우

`.claude/skills/`에 스킬로 들어 있어서, 자연어로 부르면 알아서 절차를 따른다.

| 워크플로우 | 언제 | 이렇게 말한다 |
|---|---|---|
| **Triage** | 캡처가 쌓였을 때 | `01_Capture triage해줘` |
| **Ingest** | 논문·아티클을 넣을 때 | `이거 ingest해줘: [링크]` |
| **Reflection Extraction** | 회고에서 내 패턴을 뽑을 때 | `03_Reflection에서 반복 패턴 추출해줘` |
| **Daily Rollup** | 주말/월말 | `이번 주 rollup 해줘` |
| **Wiki Lint** | 월 1회 점검 | `10_Wiki lint해줘. 계획 먼저 보여줘` |
| **New Note** | 새 노트 만들 때 | `기술 위키 페이지 하나 만들어줘: [주제]` |

전체 사용설명서: **[vault/00_System/workflows/usage-guide.ko.md](vault/00_System/workflows/usage-guide.ko.md)**

---

## 문서

| 문서 | 내용 |
|---|---|
| [00. 완전 처음부터](docs/00-zero-to-ready.ko.md) | 개발 환경이 아무것도 없는 사람용. 계정·구독·앱 설치부터 |
| [01. 설치](docs/01-setup-obsidian.ko.md) | Obsidian + Claude Code 설치, 플러그인, 동기화 |
| [02. 첫 2주](docs/02-first-week.ko.md) | 빈 vault 앞에서 뭘 해야 하는지 (가장 많이 막히는 지점) |
| [03. 워크플로우](docs/03-workflows.ko.md) | 6개 워크플로우를 실제로 어떻게 쓰는가 |
| [04. 커스터마이즈](docs/04-customize.ko.md) | 자기 삶의 도메인으로 바꾸기 |
| [05. Notion 버전](docs/05-notion.ko.md) | Notion으로 쓰고 싶은 사람을 위한 버전과 그 한계 |
| [06. FAQ](docs/06-faq.ko.md) | 왜 Obsidian인가, 프라이버시, 비용, 흔한 오해 |
| [SETUP_AGENT.ko.md](SETUP_AGENT.ko.md) | **AI 에이전트용 설치 절차서** — 사람이 읽을 필요는 없습니다 (영어 기본판: [SETUP_AGENT.md](SETUP_AGENT.md)) |

---

## Notion으로 쓰고 싶다면

**된다. 다만 절반이다.** [notion/](notion/) 폴더에 구조와 프롬프트 팩이 들어 있다.

핵심 차이: Obsidian 버전은 AI가 **파일을 직접 읽고 고친다.** Notion 버전은 AI가 당신의 페이지를
볼 수 없으므로, 당신이 복붙으로 자료를 넣고 결과를 다시 붙여넣어야 한다.
자동 유지보수 — 이 시스템의 가장 큰 가치 — 가 빠진다.

솔직한 권고: **Obsidian으로 시작하라.** 마크다운 파일이라 언제든 Notion으로 옮길 수 있지만,
반대 방향은 어렵다. 자세한 비교는 [docs/05-notion.ko.md](docs/05-notion.ko.md).

---

## 라이선스

MIT. 마음대로 쓰고, 고치고, 자기 걸로 만들어라.
어차피 6개월 쓰고 나면 원본과 전혀 다른 모양이 되어 있을 것이다 — 그게 정상이다.

---

🇺🇸 Prefer English? → **[README.md](README.md)**
