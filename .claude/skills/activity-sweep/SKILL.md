---
name: "activity-sweep"
description: "Systematic, resumable sweep of every activity: coverage vs MATH-COMPETENCY-REFERENCE (competency-coverage-auditor), then kid-friendliness (ux-expert + activity-designer), then a per-activity decision with the user, tracked so nothing is analysed twice. `spec` mode turns the decisions into one spec with a task per activity."
argument-hint: "Optional: 'next' (default), a pluginId, a grade (p, g1..g5), 'status', or 'spec'"
user-invocable: true
disable-model-invocation: false
---

You orchestrate; the agents judge; **the user decides**. Subagents cannot talk to each other or spawn
others, so you relay between them. Never edit app/subject code here — this skill only analyses, records
decisions, and (in `spec` mode) writes a spec.

Tracker: `docs/activity-sweep/tracker.md` (one row per activity; the dedup memory — never re-analyse a
row that exists). Queue: `scripts/activity-sweep.ps1`.

## The bar every activity is judged against

Goal: move from "a few lines of text and buttons" to a child-first scene like **Count in Order**
(specs/049-activity-engine, specs/domain/preschool/spec.md (section 5.12, Touch Once)): the child *does* the skill (tap, drag, hop, build)
rather than reading and picking a text option. Concretely:

- **Doing, not reading** — the action matches the competency (touch to count, drag to order, place on a
  number line). Text is short, supports a pre-reader (PK/K/G1), never carries the task alone.
- **Visual scene** from the engine's scene vocabulary (reuse existing scene types first; a new scene type
  is a framework change and must serve several activities — say which).
- **Feedback that teaches** — per-misconception wrong-answer feedback, kind tone, celebration on success,
  no dead ends; motion disabled under `prefers-reduced-motion`, with the plain-text fallback kept.
- **Targets ≥44px**, one primary action per screen, contrast AA, screen-reader label.
- **Full range + ladder** — every level of the competency's range reachable, 3–5 difficulty levels,
  enough seeded variants (no `Math.random()`) that a child doesn't see repeats.
- **Localisation: every user-facing string exists in English AND French** (prompts, feedback, labels,
  aria text, scene captions) as translation keys; no text baked into images; allow ~30% longer French.

## Modes

### `next` / pluginId / grade (default: `next`)
Loop **one activity at a time**; stop after the user's decision on it, then ask whether to continue.

1. **Pick** — pluginId given → use it; else `scripts/activity-sweep.ps1 -Next 1 [-Grade <g>]`. If the
   queue is empty, say the sweep is complete and offer `spec` mode. Add the row to the tracker with
   decision `analysing` immediately (so a crash doesn't repeat work).
2. **Coverage (round 0)** — spawn `competency-coverage-auditor` with: "pluginId = `<id>`, source `<line>`".
3. **Round 1 (parallel, one message)** — spawn `ux-expert`, `activity-designer` in audit mode, and
   `activity-qa` (project-manager/activity-qa.md). Brief each with: pluginId, source line, the auditor's
   verdict verbatim, the *bar* above (summarised), and "also answer: does a scene-based redesign fit, and
   which existing scene/template? every string needs en + fr". Ask for their normal verdict format. The QA
   brief also asks for its `PASS` / `IMPROVE` / `REBUILD` verdict.
4. **Round 2 (cross-check)** — only if verdicts differ or something is contested (including QA `PASS` vs
   designer `REDESIGN`): spawn both again, each given the other's verdict, asking agree/contest/add. Skip
   when they agree.
5. **Present to the user** (≤200 words): activity, real range vs competency rows (by ID), coverage
   verdict, UX/design verdict (`KEEP`/`TWEAK`/`REDESIGN`), QA verdict (`PASS`/`IMPROVE`/`REBUILD`) with its
   rating (`flat`/`ok`/`delightful`), top improvements, any disagreement, and any proposed `NEW`
   activities for uncovered rows. If QA is not `PASS`, relay its `ask-designer` to `activity-designer`
   and its `ask-dev` to the developer (`speckit-phase-implementer`) only after the user decides, so the
   design brief reflects the decision. Subagents cannot spawn each other; you relay.
6. **Decide** — use `AskUserQuestion`: *Keep as is* / *Tweak* / *Redesign* (recommended option first,
   from the agents' consensus) — and, if the auditor proposed new or extended activities, a second
   multi-select question for which to add. Record the user's free-text notes.
7. **Record** in the tracker: row with refs, coverage verdict, UX verdict, decision, notes (one line).
   Each accepted `NEW` becomes its own row with pluginId `NEW:<slug>`, decision `ADD`, grade, target
   ref IDs, and a one-line brief. Keep the agents' design brief in
   `docs/activity-sweep/briefs/<pluginId>.md` for decisions TWEAK/REDESIGN/ADD (≤60 lines: objective,
   scene/template, difficulty ladder, misconceptions → feedback, en+fr string list outline) so the spec
   step needs no re-analysis.
8. Ask: "Next activity?" Never batch several activities into one decision.

### `status`
Run `scripts/activity-sweep.ps1 -Status` and report counts per decision plus queue remaining.

### `spec`
Only when the user asks (or the queue is empty). Turn decided rows into **one** spec-kit feature.

1. `scripts/activity-sweep.ps1 -Spec` lists decided rows without a spec task. Ask the user which batch
   (by grade, or all) if more than ~15 rows.
2. Read each row's brief in `docs/activity-sweep/briefs/`. Do not re-run the agents.
3. Call `speckit-specify` with a description that lists, **per activity, one task-sized work item**
   containing: pluginId + ref IDs, current state (what the child sees/does now), target experience
   (scene/template, interaction, ladder, ≥4 variants/level), misconception feedback, the **en + fr string
   list**, reduced-motion fallback, acceptance checks. Group by shared scene type so a new scene type
   becomes its own foundational task that the activities depend on.
4. Run `speckit-plan` then `speckit-tasks`; make sure `tasks.md` has **one task per activity** (plus
   foundational scene-type tasks first), each stating repos touched (`app` for scene/engine,
   `subjects/mathematics` for banks and strings) and an explicit "en + fr strings added and covered by
   tests" line. Skip `speckit-clarify` unless the user wants it (decisions were already made
   interactively).
5. Write the spec path back into each row's `spec` column. Remind the user the feature is not done until
   app + blog write-up exist (see CLAUDE.md).

## Constraints
- **Standalone plugin**: every activity must run and validate on its own (no sibling imports, own logic and banks, only the shared scoring interface and scene components). Review a non-standalone activity as REBUILD.
- Dedup is the tracker: check it before every analysis; `analysing` rows from a dead run may be resumed.
- One activity per decision; the user's call wins over the agents' consensus.
- Do not paste whole files into agent briefs — ids and paths only (project briefing rule).
