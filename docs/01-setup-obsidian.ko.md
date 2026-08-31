# 01. 설치 — Obsidian + AI 에이전트

> 🇺🇸 English version: [01-setup-obsidian.md](01-setup-obsidian.md)

목표: **30분 안에** 자기 컴퓨터에서 `Vault inspect해줘`가 동작하게 만드는 것.

> **두 가지 지름길이 있습니다.**
> - 개발 환경이 아무것도 없다 (터미널·git을 써본 적 없다) → **[00. 아무것도 없는 상태에서 시작하기](00-zero-to-ready.ko.md)**
> - AI에게 통째로 시키고 싶다 → 저장소 루트의 [`SETUP_AGENT.md`](../SETUP_AGENT.ko.md).
>   Claude Code나 Codex에 "이 저장소의 SETUP_AGENT.md 읽고 세팅해줘"라고 하면 됩니다.
>
> 이 문서는 **터미널을 쓰는 사람이 직접 설치하는** 경로입니다.

---

## 1단계. Obsidian 설치 (5분)

[obsidian.md](https://obsidian.md)에서 받아 설치한다. 무료다.

Obsidian은 **폴더 하나를 vault로 연다.** 데이터베이스도 서버도 없다.
그냥 당신 디스크의 마크다운 파일들이고, 그게 이 시스템의 전제다.

## 2단계. 스타터 킷 받아서 vault 만들기 (5분)

```bash
git clone https://github.com/wonkwonlee/gotsaeng-os-starter.git
cp -R gotsaeng-os-starter/vault ~/Documents/my-vault
```

git이 없으면 GitHub 페이지에서 **Code → Download ZIP**으로 받아 압축을 풀고,
그 안의 `vault` 폴더를 원하는 위치로 복사하면 된다. 폴더 이름은 마음대로 바꿔도 된다.

Obsidian을 열고 → **Open folder as vault** → 방금 만든 폴더 선택.

> ⚠️ `vault` 폴더 안에는 `.claude/`처럼 점으로 시작하는 숨김 폴더가 있다. 여기에 워크플로우가 들어 있다.
> **폴더 아이콘 자체를 복사**하면(`cp -R` 또는 Finder에서 폴더 드래그) 전부 따라온다.
> 폴더를 열고 안의 항목을 `Cmd+A`로 선택해 복사하면 숨김 파일이 빠진다 — 이 경우만 조심하면 된다.
> 복사 후 `ls -a`로 `.claude`가 있는지 확인하면 확실하다.

## 3단계. AI 에이전트 붙이기 (10분)

세 가지 길이 있다. 터미널이 익숙한 정도에 따라 고르면 된다.

### 길 A — Claude Code (터미널, 가장 강력)

Claude **Pro / Max / Team / Enterprise** 구독이 필요하다. 무료 플랜에는 포함되지 않는다.

**macOS / Linux / WSL**

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

**Windows PowerShell**

```powershell
irm https://claude.ai/install.ps1 | iex
```

**Homebrew를 쓴다면**

```bash
brew install --cask claude-code
```

설치 확인:

```bash
claude --version   # 2.x.x (Claude Code) 같은 게 나오면 성공
```

그리고 vault 폴더에서 실행:

```bash
cd ~/Documents/my-vault
claude
```

처음 실행하면 브라우저가 열리며 로그인을 요청한다.
잘 안 되면 `claude doctor`가 무엇이 문제인지 알려준다.

최신 설치 안내: <https://code.claude.com/docs/en/setup>

### 길 B — Claude 데스크톱 앱 (터미널 없이)

터미널이 부담스러우면 [Claude 데스크톱 앱](https://claude.ai/download)을 설치하고,
앱에서 **vault 폴더를 연결(Add folder)** 하면 된다.
데스크톱 앱에는 Claude Code가 **이미 들어 있다** — Node.js도, CLI 설치도 필요 없다.
CLI와 같은 엔진이고 설정을 공유하므로 `CLAUDE.md`도, `.claude/skills/`의 워크플로우도 그대로 동작한다.

**지인에게 권하기 가장 쉬운 길이다.** 명령어를 한 줄도 치지 않아도 된다.
자세한 단계는 → [00. 아무것도 없는 상태에서 시작하기](00-zero-to-ready.ko.md) 6단계.

> Windows에서 로컬 폴더 세션을 쓰려면 [Git for Windows](https://git-scm.com/downloads/win)가 설치돼 있어야 한다.
> Mac은 대부분 이미 들어 있다.

### 길 C — 다른 에이전트 (Codex, Gemini CLI, Cursor 등)

`AGENTS.md`가 `CLAUDE.md`를 가리키도록 되어 있다. 대부분의 CLI 에이전트가 이 파일을 읽는다.
스킬(`.claude/skills/`)은 Claude Code 전용 형식이지만, 내용 자체가 절차 문서라
"이 파일 읽고 그대로 해줘"라고 하면 다른 에이전트에서도 대체로 작동한다.

## 4단계. 첫 명령 (1분)

```
Vault inspect해줘. 지금 상태 리포트해줘.
```

AI가 `CLAUDE.md` → `permissions.md` → `index.md`를 읽고 현황을 보고한다.
**아무것도 편집하지 않는다.** 여기서 뭔가 이상하면 3단계로 돌아간다.

---

## 선택 — Obsidian 플러그인

없어도 전부 동작한다. 하지만 있으면 편하다.

| 플러그인 | 왜 | 필수? |
|---|---|---|
| **Templater** | 템플릿의 `<% tp.date.now() %>`가 실제 날짜로 치환된다 | 사실상 필수 |
| **Dataview** | 대시보드와 주간 리뷰의 자동 표가 채워진다 | 권장 |
| **Tasks** | `#task` 태그가 한 곳에 모인다 | 권장 |
| **Calendar** | 일간 노트를 달력에서 클릭 | 취향 |
| **Web Clipper** (브라우저 확장) | 웹 아티클을 `01_Capture/web-clips/`로 바로 저장 | 권장 |

설치: Obsidian 설정 → Community plugins → Browse.

**Templater 설정:** Template folder location을 `00_System/templates`로 지정한다.

---

## 선택 — 동기화

`CLAUDE.md`는 기본적으로 **Obsidian Sync**를 가정한다 (유료, 월 몇 달러, 버전 히스토리 포함).

무료로 하려면:

- **iCloud / Dropbox / Google Drive** 안에 vault 폴더를 두면 된다. 충돌 파일이 가끔 생긴다.
- **Git** — 개발자라면 가장 안전하다. 대신 `CLAUDE.md`의 "변경 안전성" 섹션을
  "이 vault는 git으로 관리한다"로 고쳐 써야 AI가 커밋을 만들어준다.
  `50_Assets/`에 큰 PDF가 쌓이면 저장소가 무거워진다는 점은 감안할 것.

**주의:** 어떤 방식이든 개인 일기와 회고가 들어가는 폴더다.
공개 저장소에 올리지 않도록 조심할 것.

---

## 잘 안 될 때

| 증상 | 확인할 것 |
|---|---|
| `claude: command not found` | 터미널을 새로 열어본다. 그래도 안 되면 `claude doctor` |
| AI가 CLAUDE.md를 안 읽는 것 같다 | vault **루트**에서 `claude`를 실행했는지 확인 |
| 스킬이 호출되지 않는다 | `.claude/skills/` 폴더가 복사됐는지 확인 (`ls -a`) |
| 템플릿에 `<% %>`가 그대로 보인다 | Templater 플러그인 미설치 |
| Dataview 표가 비어 있다 | Dataview 플러그인 미설치, 또는 해당 폴더에 노트가 아직 없음 |

다음 → **[02. 첫 2주](02-first-week.ko.md)**
