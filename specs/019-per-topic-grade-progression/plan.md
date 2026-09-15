# Implementation Plan: Automatic Per-Topic Grade Progression

**Branch**: `019-per-topic-grade-progression` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/019-per-topic-grade-progression/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Retires manual per-topic grade selection in favor of a fully derived, stateless progression: each
topic's own "current grade" is computed on demand from the child's existing `MasterySignal` log
(which already records `grade` per answered question) plus the child's profile-level school grade
as a fallback starting point — **no new persisted field and no data migration is needed**, because
the value is a pure function of data that already exists. A new `deriveTopicGrade` in
`packages/core/mastery-engine` walks a topic's most-recently-answered grade, re-applies the
existing `computeGradeMastery` rolling window to it, and returns grade+1/grade-1/unchanged per the
spec's ≥90%/<50%/50–89% cutoffs, floored/ceilinged at 1/`gradeCount`. `GradePicker` calls this once
per checked topic at "Start session" time (so a topic's grade is fixed for that session, per spec
FR-007) and drops its per-operation `<select>` entirely. The four other touch points are additive
UI: (1) `ProfileManager` gains a school-grade control (reusing the existing `GradeSelector`,
relocated out of `components/parent/` since it's no longer parent-area-only); (2) the home screen's
single hardcoded `MasteryDisplay` becomes a list of one tag per practiced topic, each showing
name+grade+score; (3) `PracticeSession` gains a small per-question topic+grade indicator; (4)
`mixedSession.ts`/`PracticeSession`'s core session-composition and mastery-signal-recording logic
is **unchanged** — `PracticeSessionSelection` keeps its existing `{ exerciseKey, grade }` shape,
now populated by `GradePicker`'s derived lookup instead of manual choice.

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode, Node 20+ toolchain — unchanged, same as every
prior feature in this repo.

**Primary Dependencies**: No new dependencies. Touches, as workspace packages:
`@learncoreskills/mastery-engine` (003, new `deriveTopicGrade`), `@learncoreskills/profiles` (006,
existing `setChildGrade`/`ChildProfile.currentGrade` reused as-is), `@learncoreskills/competency-model`
(001, existing `gradeCount`/`targetGrade`), `@learncoreskills/plugin-engine` (004, existing
`MasterySignal.grade`), and `apps/web` (`GradePicker`, `ProfileManager`, `App.tsx`,
`MasteryDisplay`/new `TopicMasteryTags`, `PracticeSession`, `useChildGrade`,
`storage/masterySignals.ts`, `mixedSession.ts` unchanged but consumed). React 18, Vitest + React
Testing Library (existing).

**Storage**: Client-only, per-child `window.localStorage`, unchanged mechanism, **no new key and no
schema migration**:
- The child's school grade continues to live in `ChildProfile.currentGrade` (`@learncoreskills/profiles`,
  `learncoreskills.profiles` key) — read via the existing `useChildGrade` hook, now also written from
  `ProfileManager` in addition to `AdvancementReport`.
- Each topic's current grade is **not stored** — it is recomputed from `readMasterySignals(childId)`
  (existing `mastery-signals` key, unchanged shape) every time it's needed (session start, home-screen
  tag render), via the new pure `deriveTopicGrade`. This is a deliberate design choice over adding a
  mutable per-child-per-topic field: it cannot drift out of sync with the signal history that actually
  produced it, needs no migration, and matches this codebase's existing pattern of deriving all mastery
  figures from the signal log rather than caching them (`computeGradeMastery`/`computeCompetencyMastery`).
  The child-export file format (`@learncoreskills/child-export`, `CURRENT_SCHEMA_VERSION = 3`) is
  therefore **untouched** — nothing new needs to round-trip through export/import; a re-imported
  child's topic grades simply re-derive from the same `masterySignals` array already in the file.

**Testing**: Vitest (unit, all packages) + Vitest/React Testing Library (`apps/web` components).
Per ADR-0004: 95%+ line/branch coverage on the new `deriveTopicGrade` (`packages/core/mastery-engine`,
hard gate) covering every branch — never-attempted (school-grade floor, "P"→1, null-school-grade
floor), not-started-at-current-grade (<5 qualifying attempts, stays), strong (≥90%, moves up),
average (50–89%, stays), weak (<50%, moves down), and both floor/ceiling clamps; 70%+ on the touched
`apps/web` components (tracked, not hard-blocking) covering the picker's removed selector, the new
school-grade control, the new tag list (0/1/2+ practiced topics), and the in-session indicator across
a single-topic and a mixed session.

**Target Platform**: Browser, via the existing React app shell (ADR-0006/0007) — no change.

**Project Type**: web application — npm workspace packages + `apps/web`, inside the single
`learncoreskills/app` repo.

**Performance Goals**: N/A — `deriveTopicGrade` does the same order of work as the existing
`computeGradeMastery` it calls (a filter + slice over, at most, the most recent 50 signals per
topic), called once per checked topic per session-start or tag render, not per question.

**Constraints**: `deriveTopicGrade` MUST be a pure function of `(signals, competency, schoolGradeFloor)`
(Constitution Principle VI) — no `Date.now()`/randomness inside it. A topic's grade MUST NOT change
mid-session (spec FR-007): `GradePicker` calls `deriveTopicGrade` once, at "Start session" time, and
the resulting `PracticeSessionSelection[]` (unchanged shape) is what `PracticeSession` uses for the
whole session, exactly as today. School Grade (`ChildProfile.currentGrade`) and each topic's derived
grade MUST remain visibly distinct wherever both could appear (spec FR-010) — they already have
distinct types in code today (`"P" | 1-5 | null` profile field vs. a plain `1..gradeCount` number
returned by `deriveTopicGrade`); this plan does not rename `ChildProfile.currentGrade` (no field-name
collision exists to resolve, unlike 015's `Competency.level`/`MasterySignal.tier` situation), but UI
copy consistently labels it "School grade" wherever shown, distinct from each per-topic "Grade" tag.
FR-015 (baseline/single-level topics unaffected) is enforced by `deriveTopicGrade` short-circuiting
whenever `competency.gradeCount <= 1`.

**Scale/Scope**: One new pure function + two exported constants in `mastery-engine`; one relocated,
otherwise-unchanged component (`GradeSelector`); five modified `apps/web` files (`GradePicker`,
`ProfileManager`, `App.tsx`, `MasteryDisplay` → `TopicMasteryTags`, `PracticeSession`). No new
packages, no new persisted schema, no session-length/mixing-behavior change (spec Out of Scope
equivalent already covered by `specs/015-mixed-operations-grade-rename/spec.md`, which this feature
does not revisit).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | Practice is never gated on a school grade being set (FR-005's null-school-grade floor); no lesson/explanation step added | PASS |
| II. Mastery Over Completion | Mastery formula (003) untouched; `deriveTopicGrade` reuses `computeGradeMastery`'s existing minimum-attempts and threshold rules rather than inventing a looser one | PASS |
| III. Progressive, Non-Linear Difficulty | Every graduated competency still exposes its own 1..gradeCount scale; topics adapt independently and non-linearly (one can be at grade 5 while another is at grade 1, spec SC-004); a baseline (below-Grade-1) topic keeps its single level, unaffected (FR-015) | PASS |
| IV. Local-First Privacy | All storage/computation stays on-device; no new persisted field, no network call; `deriveTopicGrade` reads only the existing local signal log | PASS |
| V. Plugin Architecture for Exercises | No plugin contract change — `generateQuestion(grade, seed)`/`validateAnswer` unchanged; grade resolution moves from a human choice to a computed one entirely in `apps/web`/`mastery-engine`, outside the plugin contract | PASS |
| VI. Determinism & Testability | `deriveTopicGrade` is pure and seed-free (same signals+competency+schoolGradeFloor always yields the same grade); heavily unit-tested per ADR-0004's 95% gate | PASS |
| VII. Multilingual, Multi-Subject by Design | New UI copy ("School grade", per-topic tag text, in-session indicator text) is plain display text following this app's existing pre-i18n convention — no new hardcoded string baked into an identifier | PASS |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface touched | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/019-per-topic-grade-progression/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `learncoreskills/app`)

```text
packages/core/mastery-engine/src/
  grade-mastery.ts                     # export MASTERY_THRESHOLD (was module-private)
  topic-grade.ts                       # NEW: deriveTopicGrade + export WEAK_THRESHOLD
  index.ts                             # + export deriveTopicGrade, MASTERY_THRESHOLD, WEAK_THRESHOLD

apps/web/src/
  components/
    GradeSelector.tsx                  # MOVED from components/parent/GradeSelector.tsx (now used
                                        # by both ProfileManager and AdvancementReport)
    GradePicker.tsx                    # remove per-operation <select>; derive each checked topic's
                                        # grade via deriveTopicGrade at "Start session" time
    ProfileManager.tsx                 # + school-grade control (GradeSelector) for the active child
    MasteryDisplay.tsx -> TopicMasteryTags.tsx  # single hardcoded display -> one tag per practiced
                                        # topic (name + grade + score), reusing a per-tag sub-render
    PracticeSession.tsx                # + per-question topic name + grade indicator
    parent/AdvancementReport.tsx       # import path update only (GradeSelector moved)
  App.tsx                              # renders TopicMasteryTags instead of single MasteryDisplay;
                                        # passes childId to GradePicker
  mixedSession.ts                      # UNCHANGED — PracticeSessionSelection shape untouched
  storage/masterySignals.ts            # UNCHANGED — already stores grade per signal
  hooks/useChildGrade.ts               # UNCHANGED — already reads/writes ChildProfile.currentGrade
```

**Structure Decision**: No new packages. `deriveTopicGrade` lives beside `computeGradeMastery` in
`packages/core/mastery-engine` (the package that already owns the grade/mastery rolling-window
convention it reuses), not in `apps/web`, so it stays covered by the 95% core-package gate and
reusable by any future consumer (e.g. a daily-practice rewrite). `GradeSelector.tsx` is relocated
from `components/parent/` to `components/` because this feature makes it genuinely dual-purpose
(main-screen `ProfileManager` and Parent Area `AdvancementReport` both render it against the same
`useChildGrade` hook) — leaving it under `parent/` would now misdescribe it. `MasteryDisplay.tsx` is
renamed to `TopicMasteryTags.tsx` and changes shape from "one mastery percentage for a hardcoded
exercise" to "one tag per practiced topic"; no other component consumes the old `MasteryDisplay`
export, so this is a clean rename rather than a parallel addition. `mixedSession.ts`'s
`composeMixedSession` and `PracticeSession.tsx`'s mastery-signal-recording logic are deliberately
left untouched: `PracticeSessionSelection` already has exactly the shape (`{ exerciseKey, grade }`)
this feature needs, so the only change is *who computes* the `grade` field — `GradePicker`, via
`deriveTopicGrade`, instead of a parent/child manually picking it.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

Design confirms the pre-design gate table: `deriveTopicGrade` stays a pure function reusing
`computeGradeMastery`'s existing thresholds/window rather than a parallel formula; no new persisted
field or migration was introduced anywhere (`data-model.md` describes only existing entities plus
one new pure derivation, not a new stored entity); School Grade and each topic's derived grade
remain distinct types read from distinct sources (`ChildProfile.currentGrade` vs. `deriveTopicGrade`'s
return value) and are never merged into one label. Still PASS across the board; no complexity to
justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
