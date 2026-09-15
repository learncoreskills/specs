# Implementation Plan: Number Sense Mastery Tracking (Grades 1-5)

**Branch**: `020-number-sense-g1-g5` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/020-number-sense-g1-g5/spec.md`

## Summary

Add eight new, tracked mathematics competencies covering the framework's "number sense" area
(B1) for Grades 1-5, each with its own multi-level internal difficulty ramp (`gradeCount > 1`,
per Constitution Principle III) so they participate in the existing automatic per-topic grade
progression (spec 019) exactly like the four existing arithmetic competencies do. Each competency
ships as an independent `Plugin<TQuestion, TAnswer>` package under `packages/exercises/`,
following the exact structure of `packages/exercises/mental-addition`
(`src/{types,rng,generate,plugin,index}.ts`, `tests/`) — no change to `@learncoreskills/
plugin-engine` or `@learncoreskills/mastery-engine` (Principle V). No new `NormalizedQuestion`
presentation kind is needed: the existing `"equation"` kind (a free-form prompt string with a
numeric/typed answer, already used generically by the baseline counting exercise for non-equation
prompts) and `"choice"` kind (introduced in spec 017) between them cover every new question shape
(next-number prompts, odd/even, ordinal, prime/factor, square, and Roman-numeral questions).

## Technical Context

**Language/Version**: TypeScript (workspace `tsconfig.base.json`, ES2022 target), React 19.

**Primary Dependencies**: No new dependency. Same hand-rolled, zero-UI-kit pattern as the rest of
`apps/web`.

**Storage**: Browser `localStorage`, via the existing mastery-signal log
(`storage/masterySignals.ts`) and child-profile store (`@learncoreskills/profiles`). No schema
change — all eight new competencies use the existing `Competency` shape with `targetGrade` in
`1 | 4 | 5` (matching each skill's framework introduction grade) and `gradeCount > 1`.

**Testing**: Vitest (`packages/exercises/*`, `packages/core/*`), Vitest +
`@testing-library/react` (`apps/web`), matching every existing exercise package and component
test.

**Target Platform**: Browser (responsive web/PWA) — same target as the rest of `apps/web`.

**Project Type**: Web application — npm workspaces monorepo. Eight new `packages/exercises/*`
members (pure TypeScript, no React), following the exact internal structure of
`packages/exercises/mental-addition`. No new top-level package boundary.

**Performance Goals**: Question generation and session composition complete within a single React
render pass, same as existing exercises — no special performance work.

**Constraints**: Fully on-device, no network dependency (Constitution Principle IV) — new
packages are pure, deterministic, seeded generators exactly like the existing ones.

**Scale/Scope**: Eight new competencies, eight new plugins, each with its own multi-level
difficulty ramp (`gradeCount` ranging 4-5 depending on the competency — see data-model.md).
Existing curriculum grows from 14 to 22 competencies in `allCompetencies`; every consumer that
already iterates that array generically (`useMastery`, the advancement report table,
`computeMathematicsAreaProgress`, `deriveTopicGrade`) requires no further change.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Exercise-First, Not Lesson-First**: Pass. All eight competencies ship as practice-first
  plugins with immediate right/wrong feedback, no lesson/explanation gate.
- **II. Mastery Over Completion**: Pass. Reuses `computeCompetencyMastery`/`computeGradeMastery`/
  `deriveTopicGrade` unchanged; a single attempt cannot report high mastery.
- **III. Progressive, Non-Linear Difficulty**: Pass. Every one of the eight competencies is
  positioned within the Grade 1-5 scale and exposes multiple internal difficulty levels
  (`gradeCount` 4-5), satisfying the principle's requirement without needing the baseline-tier
  exemption. Non-linear parallel practice across all competencies is preserved by construction
  (spec 019's per-topic independence is untouched).
- **IV. Local-First Privacy**: Pass. No new storage mechanism, no network dependency, no new
  personal data collected.
- **V. Plugin Architecture for Exercises**: Pass. Each of the eight modules is an independent
  plugin implementing the existing `Plugin<TQuestion, TAnswer>` contract; `plugin-engine` and
  `mastery-engine` are untouched. No new `NormalizedQuestion.presentation` kind is required
  (research.md #1).
- **VI. Determinism & Testability**: Pass. Every new package's `generateQuestion(grade, seed)`
  and `validateAnswer` must be pure/deterministic and unit-tested, identical discipline to
  `mental-addition`.
- **VII. Multilingual and Multi-Subject by Design**: Pass. New competencies carry `nameKey`/
  `descriptionKey` translation keys rather than hardcoded display strings.
- **VIII. Free Core, Paid Convenience**: Pass. No monetization surface touched.
- **Product Constraints (mathematics-only scope)**: Pass. All eight new competencies are
  mathematics; no other subject gains tracked data.
- **Product Constraints (playful child-facing UI)**: Pass. No change to UI chrome beyond new
  question content rendered through the existing `equation`/`choice` presentations.

No violations to record in Complexity Tracking.

## Project Structure

### Documentation (this feature)

```text
specs/020-number-sense-g1-g5/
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
├── number-sense-counting-range/       # new — counts/reads/writes/orders numbers, range ramps
│   ├── src/{types,rng,generate,plugin,index}.ts   #   100→1,000→10,000→1,000,000 (G1-G4)
│   └── tests/
├── number-sense-skip-counting/        # new — counting in 2s, 5s, 10s (G1, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── number-sense-odd-even/             # new — odd/even identification (G1, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── number-sense-ordinals/             # new — ordinal numbers (G1, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── number-sense-negative-numbers/     # new — negative numbers on a number line (G4, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── number-sense-primes-factors/       # new — primes, factors, common multiples (G5, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
├── number-sense-squares/              # new — square numbers to 12x12 (G5, 5 levels)
│   ├── src/{types,rng,generate,plugin,index}.ts
│   └── tests/
└── number-sense-roman-numerals/       # new — Roman numerals to 1,000 (G5, 5 levels)
    ├── src/{types,rng,generate,plugin,index}.ts
    └── tests/

apps/web/src/
├── curriculum.ts                    # +8 Competency entries, +allCompetencies entries
├── exercises.ts                     # +8 ExerciseDefinitions, reusing "equation"/"choice" kinds
├── registry.ts                      # +8 plugins registered
└── (no component changes: GradePicker, PracticeSession, GradeSelector, AdvancementReport,
    mathematicsRadar are already generic over allCompetencies/gradeCount/targetGrade)
```

**Structure Decision**: Existing npm-workspaces monorepo layout, unchanged. Eight new
`packages/exercises/*` members follow the established one-package-per-plugin convention exactly
(mirrors `packages/exercises/mental-addition`'s internal file layout, including a multi-level
`gradeCount` ramp rather than baseline's flat `gradeCount: 1`). All other changes are additive
edits to existing `apps/web` files already designed to be data-driven over
`allCompetencies`/`exercises` arrays — no new app-level module, directory, or presentation kind
needed.

## Complexity Tracking

*No Constitution Check violations — table omitted.*
