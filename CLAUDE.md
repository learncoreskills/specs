# CLAUDE.md

## Feature completion: specs → app → blog

Canonical rule lives in `blog/CLAUDE.md` (sibling repo) — read it there, don't duplicate it here.
Summary: a feature isn't done until spec.md (here), the implementation (`../app`), and a blog
write-up (`../blog`) all exist. No `/speckit-*` skill checks the blog step — verify it yourself
before reporting a feature finished.

## Fast delivery (constitution IX)

A normal commit is live in under 5 minutes. Lint and type check run locally in the pre-push hook
(`.githooks/`, enabled by `npm install`), not on the deploy path. Deploys test core behaviour plus what changed;
all tests and coverage run daily and gaps are fixed afterwards. Unit tests stay fast and simple.
Activities never import from each other.

## Orchestrator protocol (Haiku main session)

This project's main session runs on **Haiku** (`.claude/settings.json`). Haiku routes and does
small mechanical work; anything needing judgment goes to a **Sonnet subagent** (each role agent
pins `model: sonnet`) with a narrow brief, so its context stays small.

**Scripts before agents** — if a script does it, run the script, don't reason about it:
- Validate: `scripts/validate.ps1 [-Repo app|specs|blog|mathematics|all] [-Quick] [-Build]` —
  lint → typecheck → test → coverage; read only the last line (`ALL PASS` / `FAIL: repo/step`).
- One activity only: `scripts/validate.ps1 -Repo mathematics -Activity <id>` (activities live in
  `subjects/mathematics/islands/<island>/activities/<id>/`, placed via `subjects/mathematics/catalogue/*.json`; specs 072, 096).
- Build + view locally: `../app/scripts/build.ps1` then `../app/scripts/serve.ps1`.

**Model policy (save tokens)** — baseline **haiku**; **sonnet** only where judgment, writing or code is needed;
**opus never** unless the user explicitly asks. Agents stay inside their role and tool list, and run the
`scripts/*.ps1` / skills for mechanical work instead of reasoning about it. When spawning an agent ad hoc
(general-purpose etc.), pass `model` explicitly: haiku for lookups/checklists/validation, sonnet for
implementation, copywriting and audits. Pinned: haiku = site-health-monitor,
speckit-pipeline, competency-coverage-auditor, ux-expert; every other agent = sonnet. Agent files live under `.claude/agents/staff/`, nested to mirror reporting lines (tree and Path column: `docs/company/org-roster.md`).

**Role agents** (on-demand consultants, read-only, reply ≤350 words):
| Need | Agent |
|---|---|
| Is this grade-appropriate / what should G3 cover? | `competency-coverage-auditor` (grade-fit mode) |
| How should kids practise this competency? | `activity-designer` |
| Is this activity built right and child-friendly (not just text + multiple choice)? | `activity-qa` |
| Is this screen/flow usable, accessible, kid-friendly? | `ux-expert` |
| Does this change respect module boundaries / constitution? | `architect` |
| Does this activity cover all its reference rows (range, sub-skills)? | `competency-coverage-auditor` |
| Which specs are done? merge finished specs into one feature doc | `spec-consolidator` (`plan` first, then `apply <group>`) |
| Crawl / implement / weekly ship check | `syllabus-research` (paused), `speckit-phase-implementer` (step, phase, ticket modes), `project-manager` |
| Direction / org / roster | `ceo`, `chief-of-staff`, `project-manager` |
| Growth, compliance, live site | `growth-seo`, `compliance-analyst`, `article-reviewer`, `site-health-monitor` |

Full roster, reporting lines, org chart: `docs/company/org-roster.md` (owned by `chief-of-staff`).

**Activity sweep** — `/activity-sweep` walks every activity one at a time (coverage audit → ux-expert +
activity-designer → user decides), recording in `docs/activity-sweep/tracker.md` so none is analysed twice;
`/activity-sweep spec` then turns the decisions into one spec with a task per activity. All redesigns ship
en + fr strings together.

**Briefing rule** — a subagent gets: the question, the exact ids/paths involved, the output format
wanted. Never paste files or chat history; it reads what it needs. Delegate one question per call;
run independent roles in parallel. The orchestrator relays the verdict and writes any files.

## Output style

Be concise. The user wants the work done, not narrated.
- Intermediate steps: as brief as possible — only enough to show it's working (e.g. "Validate: ALL PASS"). No play-by-play, no restating the plan.
- Final message: a short summary of what was done (a few lines), or the questions that need the user's decision.
- Skip file-by-file change lists unless asked.
