# Implementation Plan: Baseline (Pre-School) Tracked Mastery Tier

**Branch**: `017-baseline-mastery-tracking` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/017-baseline-mastery-tracking/spec.md`

## Summary

Add a real, trackable "P" (baseline, pre-school) tier below Grade 1 for mathematics: ten new
competencies grouped into six new exercise plugins (`counting-quantities`,
`concrete-addition-subtraction`, `direct-comparison`, `calendar-time-basics`, `shape-recognition`,
`positional-language`), each a single-flat-difficulty-level package following the same
`Plugin<TQuestion, TAnswer>` contract the four existing mental-arithmetic packages already
implement — no change to `@learncoreskills/plugin-engine` or `@learncoreskills/mastery-engine`
(Principle V). The only generalization needed at the app layer is `apps/web/src/exercises.ts` /
`PracticeSession.tsx`, which today hardcode a numeric-equation question shape; this plan adds a
second, `choice`-based presentation alongside the existing `equation` one so non-numeric baseline
answers (tap a shape, pick a group, pick a day) fit through the same session/mastery pipeline
unchanged. `Competency.targetGrade` widens from `1 | 2 | 3 | 4 | 5` to admit `"P"`, which is the one
change that threads through the child-profile grade, the `GradeSelector`, and the mathematics radar
so baseline becomes a selectable tier there exactly like G1-G5 (per spec Clarifications).

## Technical Context

**Language/Version**: TypeScript (workspace `tsconfig.base.json`, ES2022 target), React 19.

**Primary Dependencies**: No new dependency. Same hand-rolled, zero-UI-kit pattern as the rest of
`apps/web`; new question "shapes" are rendered with emoji/Unicode glyphs (e.g. 🍎, 🔺, 🌅), the same
lightweight visual approach the app already uses (button icons, radar charts), avoiding a new image
asset pipeline.

**Storage**: Browser `localStorage`, via the existing mastery-signal log (`storage/masterySignals.ts`)
and child-profile store (`@learncoreskills/profiles`). No schema change beyond widening
`ChildProfile.currentGrade`'s type to admit `"P"`.

**Testing**: Vitest (`packages/exercises/*`, `packages/core/*`), Vitest + `@testing-library/react`
(`apps/web`), matching every existing exercise package and component test.

**Target Platform**: Browser (responsive web/PWA) — same target as the rest of `apps/web`.

**Project Type**: Web application — npm workspaces monorepo. Six new `packages/exercises/*`
members (pure TypeScript, no React), following the exact internal structure of
`packages/exercises/mental-addition` (`src/types.ts`, `src/rng.ts`, `src/generate.ts`,
`src/plugin.ts`, `src/index.ts`, `tests/`). No new top-level package boundary.

**Performance Goals**: Question generation and session composition complete within a single React
render pass, same as existing exercises — no special performance work.

**Constraints**: Fully on-device, no network dependency (Constitution Principle IV) — new packages
are pure, deterministic, seeded generators exactly like the existing four.

**Scale/Scope**: Ten new competencies, six new plugins, one flat difficulty level each
(`gradeCount: 1`). Existing curriculum grows from 4 to 10 competencies in `allCompetencies`; every
consumer that already iterates that array generically (`useMastery`, the advancement report table,
`computeMathematicsAreaProgress`) requires no further change beyond the type widening below.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First**: Pass. Baseline ships as six practice-first plugins with
  immediate right/wrong feedback, no lesson/explanation gate — same practice→feedback loop as
  existing exercises.
- **II. Mastery Over Completion**: Pass. Reuses `computeCompetencyMastery`/`computeGradeMastery`
  unchanged; a single attempt cannot report high mastery (existing minimum-attempts + rolling-window
  rule applies identically to `gradeCount: 1` competencies — confirmed in research.md).
- **III. Progressive, Non-Linear Difficulty**: Pass, under the v1.7.0 amendment made for this
  feature. Baseline competencies expose exactly one difficulty level, which the amended principle
  now explicitly permits for a tier below Grade 1; non-linear parallel practice across baseline and
  Grade 1-5 is preserved (FR-006).
- **IV. Local-First Privacy**: Pass. No new storage mechanism, no network dependency, no new
  personal data collected.
- **V. Plugin Architecture for Exercises**: Pass. Each of the six modules is an independent plugin
  implementing the existing `Plugin<TQuestion, TAnswer>` contract; `plugin-engine` and
  `mastery-engine` are untouched. The `exercises.ts`/`PracticeSession.tsx` generalization (research.md
  #3) is app-level presentation wiring, not the core engine, and is additive (existing `equation`
  presentation is preserved byte-for-byte for the four current exercises).
- **VI. Determinism & Testability**: Pass. Every new package's `generateQuestion(grade, seed)` and
  `validateAnswer` must be pure/deterministic and unit-tested, identical discipline to
  `mental-addition`.
- **VII. Multilingual and Multi-Subject by Design**: Pass. New competencies carry `nameKey`/
  `descriptionKey` translation keys (unresolved by an i18n layer today, same as all existing
  competencies) rather than hardcoded display strings baked into the data model.
- **VIII. Free Core, Paid Convenience**: Pass. No monetization surface touched.
- **Product Constraints (mathematics-only scope)**: Pass. All ten new competencies are mathematics;
  no other subject gains tracked data.
- **Product Constraints (playful child-facing UI)**: Pass, under the v1.7.0 amendment ("the baseline
  tier through grade 5").

No violations to record in Complexity Tracking.

## Project Structure

### Documentation (this feature)

```text
specs/017-baseline-mastery-tracking/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root, in `../app`)

```text
packages/
├── core/
│   └── competency-model/src/types.ts       # Competency.targetGrade: 1|2|3|4|5 → "P"|1|2|3|4|5
└── exercises/
    ├── baseline-counting-quantities/       # new — counting to 20, subitizing to 5,
    │   ├── src/{types,rng,generate,plugin,index}.ts   #   comparing groups, recognising digits 0-9
    │   └── tests/
    ├── baseline-concrete-addition-subtraction/   # new — add/subtract with objects shown
    │   ├── src/{types,rng,generate,plugin,index}.ts
    │   └── tests/
    ├── baseline-direct-comparison/          # new — longer/shorter, heavier/lighter, more/less
    │   ├── src/{types,rng,generate,plugin,index}.ts
    │   └── tests/
    ├── baseline-calendar-time-basics/       # new — order of the day, days of the week
    │   ├── src/{types,rng,generate,plugin,index}.ts
    │   └── tests/
    ├── baseline-shape-recognition/          # new — circle, square, triangle, rectangle
    │   ├── src/{types,rng,generate,plugin,index}.ts
    │   └── tests/
    └── baseline-positional-language/        # new — on/under/behind/between/next to
        ├── src/{types,rng,generate,plugin,index}.ts
        └── tests/

apps/web/src/
├── curriculum.ts                    # +10 baseline Competency entries, +allCompetencies entries
├── exercises.ts                     # +6 ExerciseDefinitions; NormalizedQuestion gains `presentation`
├── registry.ts                      # +6 plugins registered
├── mixedSession.ts                  # unchanged (already generic over ExerciseDefinition)
├── components/
│   ├── GradePicker.tsx              # unchanged logic; gradeCount:1 renders a single-option select
│   ├── PracticeSession.tsx          # branches on question.presentation.kind ("equation" | "choice")
│   └── parent/
│       ├── GradeSelector.tsx        # +"P" option alongside G1-G5
│       └── AdvancementReport.tsx    # unchanged (already generic over allCompetencies/currentGrade)
├── hooks/useChildGrade.ts           # currentGrade type widens to include "P"
└── radar/mathematicsRadar.ts        # currentGrade param type widens to include "P"

packages/core/profiles/src/types.ts  # ChildProfile.currentGrade widens to include "P"
```

**Structure Decision**: Existing npm-workspaces monorepo layout, unchanged. Six new
`packages/exercises/*` members follow the established one-package-per-plugin convention exactly
(mirrors `packages/exercises/mental-addition`'s internal file layout). All other changes are
additive edits to existing `apps/web` files already designed to be data-driven over
`allCompetencies`/`exercises` arrays — no new app-level module or directory needed there beyond the
`presentation` field generalization in `exercises.ts`/`PracticeSession.tsx`.

## Complexity Tracking

*No Constitution Check violations — table omitted.*
