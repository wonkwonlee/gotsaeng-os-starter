# 04. Customize — Reshape It Around Your Own Life

> 🇰🇷 한국어 버전: [04-customize.ko.md](04-customize.ko.md)

The folder names in this kit came from **one specific person's life**: career, tech, founding a
company, investing, health. Your life is shaped differently.

**If this vault looks identical to the original six months from now, something went wrong.**

---

## Order to make changes in

### Priority 1 — the sub-domains under `10_Wiki/` (in week one)

This is the most important change, and the most personal. The defaults:

```
10_Self  20_Career  30_Technical  40_Founder  50_Investing  60_Health  90_Synthesis
```

**Alternative sets**

| Person | Domains |
|---|---|
| Grad student | `10_Self` `20_Research` `30_Methods` `40_Teaching` `50_Writing` `90_Synthesis` |
| Designer | `10_Self` `20_Craft` `30_Clients` `40_Inspiration` `50_Business` `90_Synthesis` |
| Clinician | `10_Self` `20_Clinical` `30_Literature` `40_Teaching` `50_Admin` `90_Synthesis` |
| Parenting | `10_Self` `20_Kids` `30_Household` `40_Work` `50_Finance` `90_Synthesis` |

**Two rules:**
- Keep `10_Self` and `90_Synthesis`. Everyone needs self-knowledge and cross-domain synthesis.
- **Don't go past 5–7.** Once you hit ten domains, nothing accumulates in any of them.

After you change these, update the "Vault structure" table in `CLAUDE.md` and
`00_System/index.md` to match. Or just have the AI do it:

```
Change the 10_Wiki subfolders to [new list],
and update every relevant part of CLAUDE.md and index.md to match.
```

### Priority 2 — delete the folders you won't use (in month one)

Don't need `30_Career/`? Delete it. `20_Projects/` sitting unused? Delete it.
**An empty folder only produces guilt.**

Once you delete one, remove the corresponding row from `CLAUDE.md`'s table and from
`permissions.md`, too.

### Priority 3 — the behavioral rules in `CLAUDE.md` (ongoing, as you use it)

Every time the AI does something you don't like, add a line here. This is the actual learning
loop of this system.

Lines that come up often in practice:

```markdown
- Don't interpret the emotions in reflection notes — only report how often they recur.
- Keep wiki pages under 500 words. If it goes over, suggest splitting it.
- Don't end every answer with "should I save this to the wiki?" — only ask when it's genuinely
  worth it.
- Don't create more than 5 files at once. Show a plan first.
- Don't abbreviate my project names. Always use the full name.
```

### Priority 4 — language policy

By default, notes can be written in whatever language you actually think in — the wiki doesn't
need to be monolingual, and system scaffolding (`CLAUDE.md`, `permissions.md`, frontmatter, and
workflow names) stays in English regardless, for tooling reasons. If you want your prose to
default to a particular language (Korean, say) in specific folders, state that explicitly in
`CLAUDE.md`'s **Language** section — the agent follows whatever it finds there.

The same goes for any leftover Korean comments inside the templates — adjust them to whatever
language you settle on.

### Priority 5 — templates

The 9 files in `00_System/templates/`. `daily.md` especially should reflect **the actual shape of
your day.** No exercise? Cut the exercise field. Parenting? Add a kids field.

`weekly.md` and `monthly.md` are long. It's fine to start by deleting half of each —
a review with fields that never get filled in just stops getting used.

---

## Never delete these

| File | Why |
|---|---|
| `CLAUDE.md` | Without it, this is just a pile of folders |
| `00_System/permissions.md` | Without it, the AI will rewrite your diary |
| `00_System/index.md` | Without it, the AI has to scan the whole vault every time (slow and inaccurate) |
| `00_System/log.md` | Without it, you lose track of what got integrated when |

---

## Moving the human-owned / AI-owned boundary

The defaults are conservative — the AI can't touch your diary or reflections.

**To loosen it** (say, you want the AI to fix typos in your diary)
Move `02_Daily/` from Human-Owned to Collaborative in `permissions.md`.

**To tighten it** (say, you want a folder the AI can't even read)
Add the path to "Never touch" in `CLAUDE.md`. Some people pull financial records or notes about
family into `95_Private/` and mark that folder off-limits.

> Keep in mind: an AI agent's access restrictions are **a promise, not a sandbox.**
> Anything genuinely sensitive belongs in a different vault.

Next → **[05. Notion version](05-notion.md)**
