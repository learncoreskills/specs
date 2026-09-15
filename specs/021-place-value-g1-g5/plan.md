# Implementation Plan: Place Value Mastery Tracking (Grades 1-5)

**Branch**: `021-place-value-g1-g5` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/021-place-value-g1-g5/spec.md`

## Summary

Add four new, tracked mathematics competencies covering the framework's "place value" area (B2)
for Grades 1-5, each with its own multi-level internal difficulty ramp (`gradeCount > 1`, per
Constitution Principle III) so they participate in the existing automatic per-topic grade
progression (spec 019), exactly like spec 020's number-sense competencies. Each competency ships
as an independent `Plugin<TQuestion, TAnswer>` package under `packages/exercises/`, following the
established `packages/exercises/mental-addition` / `packages/exercises/number-sense-*` structure.
No new `NormalizedQuestion` presentation kind is needed: `place-value-understanding` and
`rounding-numbers` use the `"choice"` kind exclusively (avoiding the natural-language-prompt/
`"= ?"` mismatch spec 020 had to work around at the wiring layer for some of its modules);
`add-subtract-powers-of-ten` and `multiply-divide-by-powers-of-ten` use the `"equation"` kind
exclusively, since their questions are genuine bare arithmetic expressions (e.g. `"437 + 100"`)
that read naturally with the UI's fixed `"{equation} = ?"` rendering.

## Technical Context

**Language/Version**: TypeScript (workspace `tsconfig.base.json`, ES2022 target), React 19.

**Primary Dependencies**: No new dependency.

**Storage**: Browser `localStorage`, via the existing mastery-signal log and child-profile store.
No schema change — all four new competencies use the existing `Competency` shape with
`targetGrade` in `1 | 3 | 4 | 5` (matching each skill's framework introduction grade) and
`gradeCount > 1`.

**Testing**: Vitest (`packages/exercises/*`, `packages/core/*`), Vitest +
`@testing-library/react` (`apps/web`), matching every existing exercise package and component
test.

**Target Platform**: Browser (responsive web/PWA) — same target as the rest of `apps/web`.

**Project Type**: Web application — npm workspaces monorepo. Four new `packages/exercises/*`
members (pure TypeScript, no React), following the exact internal structure of
`packages/exercises/number-sense-odd-even` (choice-only) and
`packages/exercises/mental-addition` (equation-only). No new top-level package boundary.

**Performance Goals**: Question generation and session composition complete within a single React
render pass — no special performance work.

**Constraints**: Fully on-device, no network dependency (Constitution Principle IV) — new
packages are pure, deterministic, seeded generators exactly like the existing ones.

**Scale/Scope**: Four new competencies, four new plugins, each with a 5-level difficulty ramp.
Existing curriculum grows from 22 to 26 competencies in `allCompetencies`; every consumer that
already iterates that array generically (`useMastery`, the advancement report table,
`computeMathematicsAreaProgress`, `deriveTopicGrade`) requires no further change.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First**: Pass. All four competencies ship as practice-first
  plugins with immediate right/wrong feedback, no lesson/explanation gate.
- **II. Mastery Over Completion**: Pass. Reuses `computeCompetencyMastery`/`computeGradeMastery`/
  `deriveTopicGrade` unchanged; a single attempt cannot report high mastery.
- **III. Progressive, Non-Linear Difficulty**: Pass. Every one of the four competencies is
  positioned within the Grade 1-5 scale and exposes multiple internal difficulty levels
  (`gradeCount: 5` each), satisfying the principle's requirement without needing the
  baseline-tier exemption.
- **IV. Local-First Privacy**: Pass. No new storage mechanism, no network dependency, no new
  personal data collected.
- **V. Plugin Architecture for Exercises**: Pass. Each of the four modules is an independent
  plugin implementing the existing `Plugin<TQuestion, TAnswer>` contract; `plugin-engine` and
  `mastery-engine` are untouched. No new `NormalizedQuestion.presentation` kind is required.
- **VI. Determinism & Testability**: Pass. Every new package's `generateQuestion(grade, seed)`
  and `validateAnswer` must be pure/deterministic and unit-tested, identical discipline to
  existing packages.
- **VII. Multilingual and Multi-Subject by Design**: Pass. New competencies carry `nameKey`/
  `descriptionKey` translation keys rather than hardcoded display strings.
- **VIII. Free Core, Paid Convenience**: Pass. No monetization surface touched.
- **Product Constraints (mathematics-only scope)**: Pass. All four new competencies are
  mathematics; no other subject gains tracked data.
- **Product Constraints (playful child-facing UI)**: Pass. No change to UI chrome beyond new
  question content rendered through the existing `equation`/`choice` presentations.

No violations to record in Complexity Tracking.

## Project Structure

### Documentation (this feature)

```text
specs/021-place-value-g1-g5/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root, in `../app`)

```text
packages/exercises/
├── place-value-understanding/          # new — digit value & composing/decomposing (G1-G5, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── place-value-powers-of-ten/          # new — instant +/- 1/10/100/1000 (G3, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── place-value-rounding/               # new — round whole numbers & decimals (G4, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
└── place-value-multiply-divide-ten/    # new — x/÷ 10, 100, 1000 (G5, 5 levels)
    ├── src/{types,rng,generate,plugin,index}.ts
    └── tests/

apps/web/src/
├── curriculum.ts                    # +4 Competency entries, +allCompetencies entries
├── exercises.ts                     # +4 ExerciseDefinitions, reusing "equation"/"choice" kinds
├── registry.ts                      # +4 plugins registered
└── (no component changes: GradePicker, PracticeSession, GradeSelector, AdvancementReport,
    mathematicsRadar are already generic over allCompetencies/gradeCount/targetGrade)
```

**Structure Decision**: Existing npm-workspaces monorepo layout, unchanged. Four new
`packages/exercises/*` members follow the established one-package-per-plugin convention. All
other changes are additive edits to existing `apps/web` files already designed to be data-driven
over `allCompetencies`/`exercises` arrays — no new app-level module, directory, or presentation
kind needed.

## Complexity Tracking

*No Constitution Check violations — table omitted.*
