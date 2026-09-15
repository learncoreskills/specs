---

description: "Task list template for feature implementation"
---

# Tasks: Baseline (Pre-School) Tracked Mastery Tier

**Input**: Design documents from `/specs/017-baseline-mastery-tracking/` (spec.md, plan.md,
research.md, data-model.md, contracts/baseline-plugin.contract.md,
contracts/question-presentation.contract.md, quickstart.md)

**Tests**: Included. Every `packages/exercises/*` package carries its own Vitest suite by existing
convention, and Constitution Principle VI (NON-NEGOTIABLE) requires question generation and answer
validation be deterministic and heavily unit-tested; `apps/web` carries its established Vitest +
React Testing Library convention (`009`/`010`/`011`/`012`/`016`).

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 practice baseline
skills, User Story 2 = P2 see baseline progress in existing reports, User Story 3 = P3 non-linear
parallel practice). All paths are relative to the `learncoreskills/app` repo (not this `specs`
repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Six new `packages/exercises/baseline-*` members, each following
`packages/exercises/mental-addition`'s existing internal layout (`src/{types,rng,generate,plugin,index}.ts`,
`tests/`). All other changes are edits to existing `apps/web/src` and `packages/core/*` files
already designed to be data-driven over `allCompetencies`/`exercises` arrays (plan.md Project
Structure). Tests are colocated as `*.test.ts(x)` next to source, the established convention.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Confirm a clean baseline before extending existing code.

- [X] T001 Run `npm test --workspaces --if-present` and `npm run typecheck --workspaces
  --if-present` from the `app` repo root to confirm a clean baseline before starting (no code
  change; a failing baseline must be resolved first, separately from this feature).

**Checkpoint**: Baseline green.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Widen the three existing types every user story depends on
(`Competency.targetGrade`, `ChildProfile.currentGrade`, `NormalizedQuestion`), and generalize the
practice-session UI to render a non-numeric `"choice"` question alongside the existing numeric
`"equation"` one (research.md #1, #3; data-model.md; contracts/question-presentation.contract.md).
Every one of the six new packages needs this in place before it can be wired up and practiced, and
User Story 2's grade-selector work needs the `targetGrade`/`currentGrade` widening — this phase
MUST complete first.

- [X] T002 Widen `targetGrade` in `packages/core/competency-model/src/types.ts` from
  `1 | 2 | 3 | 4 | 5` to `"P" | 1 | 2 | 3 | 4 | 5` (data-model.md "Widened types"). No other field
  on `Competency` changes; `gradeCount` keeps its existing `>= 1` meaning unchanged. Discovered
  during implementation (not called out in data-model.md): `packages/core/competency-model/src/validate.ts`'s
  `validateCompetencyModel` independently checks `targetGrade` is an integer 1-5 and would reject
  every baseline competency as `invalid-target-grade` — updated to accept `"P"`, plus a new test in
  `packages/core/competency-model/tests/validate.test.ts`.
- [X] T003 [P] Widen `currentGrade` in `packages/core/profiles/src/types.ts` from
  `1 | 2 | 3 | 4 | 5 | null` to `"P" | 1 | 2 | 3 | 4 | 5 | null` (data-model.md). Also widened
  `setChildGrade`'s `grade` parameter in `packages/core/profiles/src/profiles.ts` (its type was
  narrower than `ChildProfile.currentGrade`, unlike assumed in research/data-model — everything
  else there already stores whatever grade value it's given, unchanged).
- [X] T004 [P] Add `QuestionPresentation` (`{ kind: "equation"; equation: string } | { kind:
  "choice"; prompt: string; options: QuestionOption[] }`) and `QuestionOption` (`{ id: string;
  label: string }`) types to `apps/web/src/exercises.ts`; replace `NormalizedQuestion.equation:
  string` with `presentation: QuestionPresentation`, and widen `correctAnswer` from `number` to
  `number | string` (data-model.md). Update the four existing `ExerciseDefinition`s (addition,
  subtraction, multiplication, division) to emit `presentation: { kind: "equation", equation:
  \`${a} ${op} ${b}\` }` in place of the old `equation` field — behavior and rendered text MUST be
  byte-for-byte unchanged (contracts/question-presentation.contract.md rule 1).
- [X] T005 Update `apps/web/src/components/PracticeSession.tsx` to branch on
  `question.presentation.kind`: keep the existing numeric `<input type="number">` form for
  `"equation"` (submits `Number(answer)`, unchanged), and add a row of one button per
  `presentation.options` for `"choice"` (submits the tapped option's `id` as the answer). The
  incorrect-feedback banner MUST render the correct option's `label` for a `"choice"` question, not
  its raw `id` (contracts/question-presentation.contract.md rule 3). (depends on T004)
- [X] T006 Confirmed no test anywhere references `NormalizedQuestion.equation` directly (all 167
  existing `apps/web` tests pass unchanged after T004/T005 — they assert on rendered DOM text, not
  the internal field name), so no test edits were needed. Also discovered and fixed two consumers
  of the widened types not called out in data-model.md/plan.md: `packages/core/child-export/src/types.ts`'s
  `ChildExportProfile.currentGrade` and `ChildExportFileV2`/`V3`'s inline `currentGrade` type (plus
  `parse.ts`'s `isValidCurrentGrade` validator) needed the same `"P"` widening so export/import
  keeps working for a baseline-tier profile — added a regression test in
  `packages/core/child-export/src/parse.test.ts`. Treated as a value-domain widening of an existing
  field, not a "shape change" requiring a new schema version + migration (no field added/renamed/
  removed, old v1-v3 files remain valid as-is). Also widened
  `apps/web/src/radar/mathematicsRadar.ts`'s `computeMathematicsAreaProgress` `currentGrade`
  parameter and `apps/web/src/components/parent/GradeSelector.tsx`'s props/`GRADES` list to admit
  `"P"` (pulled forward from T024/T025/T026 — required for `apps/web` to typecheck at all once
  `Competency`/`ChildProfile` were widened; GradeSelector.tsx now renders a "P" button). Full
  workspace `npm run typecheck --workspaces --if-present` and `npm test --workspaces --if-present`
  are green.

**Checkpoint**: `Competency`/`ChildProfile` accept `"P"`; `PracticeSession` can render both question
kinds; all four existing exercises pass unchanged. Safe to start User Story 1.

---

## Phase 3: User Story 1 - Child practices a baseline skill and sees progress (Priority: P1) 🎯 MVP

**Goal**: A child can select any of six new baseline exercise modules, complete a session with
right/wrong feedback (numeric or tap-to-choose, per skill), and have a real, sustained-performance
mastery score computed and persisted per baseline competency — the same practice→feedback→mastery
loop as any existing Grade 1-5 exercise.

**Independent Test**: Select a single baseline module (e.g. Shape Recognition), complete a session,
and confirm a mastery percentage for its underlying competency is computed via the existing
`computeCompetencyMastery` and persists across sessions, without needing any other part of this
feature.

### Implementation for User Story 1

- [X] T007 [P] [US1] Implement `packages/exercises/baseline-counting-quantities`
  (`src/{types,rng,generate,plugin,index}.ts`, mirroring `mental-addition`'s file layout):
  `competencyIds: ["math.number-sense.baseline-counting", "math.number-sense.baseline-subitizing",
  "math.number-sense.baseline-digits", "math.comparing-ordering.baseline-groups"]`
  (data-model.md). `generateQuestion(grade, seed)` MUST accept only `grade === 1` and throw
  otherwise (contracts/baseline-plugin.contract.md rule 1). Four question shapes: counting-to-20
  and subitizing-to-5 use an `"equation"`-style answer (an emoji-object count, numeric
  `correctAnswer`, e.g. `"🍎🍎🍎🍎 = ?"`); comparing-two-groups and digit-recognition use a
  `"choice"`-style answer (2-4 options, research.md's presentation decision). `validateAnswer` is
  pure and total for both a `number` and a `string` option-id answer (contract rule 4).
- [X] T008 [P] [US1] Add `packages/exercises/baseline-counting-quantities/tests/*`: assert
  `generateQuestion(1, seed)` is deep-equal across repeated calls with the same seed and throws for
  `grade !== 1` (contract rule 1-2); assert each of the four question types validates correct and
  incorrect answers; assert `id` is prefixed `baseline-counting-quantities-` (contract rule 3).
  (depends on T007) — 19 tests, 100% coverage.
- [X] T009 [P] [US1] Implement `packages/exercises/baseline-concrete-addition-subtraction`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.addition.baseline-concrete"]`. Questions are `"equation"`-style with emoji objects (e.g.
  `"🍎🍎 + 🍎 = ?"` or `"🍎🍎🍎 - 🍎 = ?"`), numeric `correctAnswer`, `generateQuestion` accepting only
  `grade === 1`.
- [X] T010 [P] [US1] Add `packages/exercises/baseline-concrete-addition-subtraction/tests/*`,
  same determinism/throw/id-prefix assertions as T008. (depends on T009) — 16 tests, 100% coverage.
- [X] T011 [P] [US1] Implement `packages/exercises/baseline-direct-comparison`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.measurement.baseline-comparison"]`. Questions are `"choice"`-style (e.g. two depicted
  objects with lengths/weights, options `"longer"`/`"shorter"` or `"heavier"`/`"lighter"` or
  `"holds more"`/`"holds less"`), `generateQuestion` accepting only `grade === 1`.
- [X] T012 [P] [US1] Add `packages/exercises/baseline-direct-comparison/tests/*`, same
  determinism/throw/id-prefix assertions as T008. (depends on T011) — 16 tests, 100% coverage.
- [X] T013 [P] [US1] Implement `packages/exercises/baseline-calendar-time-basics`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.time.baseline-day-order", "math.time.baseline-days-of-week"]`. Both question types are
  `"choice"`-style (e.g. "which comes after breakfast?" / "which day comes after Monday?"),
  `generateQuestion` accepting only `grade === 1`.
- [X] T014 [P] [US1] Add `packages/exercises/baseline-calendar-time-basics/tests/*`, same
  determinism/throw/id-prefix assertions as T008, covering both question types. (depends on T013)
  — 17 tests, 100% coverage.
- [X] T015 [P] [US1] Implement `packages/exercises/baseline-shape-recognition`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.geometry.baseline-shapes"]`. `"choice"`-style questions naming/selecting circle, square,
  triangle, rectangle, `generateQuestion` accepting only `grade === 1`.
- [X] T016 [P] [US1] Add `packages/exercises/baseline-shape-recognition/tests/*`, same
  determinism/throw/id-prefix assertions as T008. (depends on T015) — 15 tests, 100% coverage.
- [X] T017 [P] [US1] Implement `packages/exercises/baseline-positional-language`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.geometry.baseline-position"]`. `"choice"`-style questions depicting a spatial relationship
  and offering on/under/behind/between/next-to as options, `generateQuestion` accepting only
  `grade === 1`.
- [X] T018 [P] [US1] Add `packages/exercises/baseline-positional-language/tests/*`, same
  determinism/throw/id-prefix assertions as T008. (depends on T017) — 16 tests, 100% coverage.
- [X] T019 [P] [US1] Add the ten baseline `Competency` records to `apps/web/src/curriculum.ts`
  exactly per data-model.md's table (id, `subjectId: "mathematics"`, `targetGrade: "P"`,
  `gradeCount: 1`, `prerequisiteIds: []`), add them all to `allCompetencies`, and update
  `mentalAdditionCompetency.prerequisiteIds` to `["math.addition.baseline-concrete"]` and
  `mentalSubtractionCompetency.prerequisiteIds` to `["math.addition.mental",
  "math.addition.baseline-concrete"]` (data-model.md's soft-prerequisite decision). Fixed one
  resulting test breakage: `apps/web/src/hooks/useMastery.test.ts` hardcoded
  `allCompetencies.length` as 4 — updated to 14 (4 mental + 10 baseline) with an updated comment.
- [X] T020 [US1] Add six new `ExerciseDefinition`s to `apps/web/src/exercises.ts` (one per new
  package), each wiring `createSession`/`createMasterySignal` to build the `presentation` shape
  T007-T018's questions require (equation vs. choice, per module) and referencing the matching
  competency from T019. (depends on T004, T007, T009, T011, T013, T015, T017, T019) — discovered
  and fixed a gap not in data-model.md: `ExerciseDefinition` only had a single `competency` field,
  but `baseline-counting-quantities` and `baseline-calendar-time-basics` each cover several
  competencies. Added `competencies: Competency[]` (always includes `competency`, the primary one
  used for `GradePicker`'s grade-tier lookup) and an optional `competencyLabels` map for a
  per-competency skill-table label on a multi-competency exercise; updated
  `apps/web/src/report/skillTable.ts`'s `skillLabelFor` to search `competencies` instead of the
  singular field. `apps/web/package.json` gained the six new workspace dependencies.
- [X] T021 [P] [US1] Register the six new plugins in `apps/web/src/registry.ts`'s
  `createRegistry(...)` call, alongside the existing four. (depends on T007, T009, T011, T013,
  T015, T017, T019)
- [X] T022 [US1] Update `apps/web/src/components/GradePicker.test.tsx` (or add a new test) to
  confirm the six new baseline checkboxes appear, and that checking one renders a single-option
  "Grade 1" select (research.md's accepted `gradeCount: 1` UX, no `GradePicker.tsx` code change
  expected). (depends on T020) — also fixed two now-ambiguous `getByLabelText` regex matchers in
  `GradePicker.test.tsx` and `App.test.tsx` (`/Addition/` and `/Subtraction/` now substring-match
  "Concrete Addition & Subtraction" too); switched to exact icon+label strings.
- [X] T023 [US1] Add `apps/web/src/components/PracticeSession.test.tsx` cases covering one
  `"choice"`-kind baseline question end to end (tap an option, correct/incorrect feedback shows the
  option's label) and one `"equation"`-kind baseline question end to end (concrete-addition-
  subtraction, numeric input, same as an existing exercise). (depends on T005, T020) — the
  choice-kind test handles both the correct and incorrect outcomes (session composition is seeded
  from `Date.now()`, not a fixed seed) and asserts the revealed answer is always a real option
  label, never a raw `option.id`; verified stable across 5 repeated runs.

**Checkpoint**: All six baseline modules are practicable, produce right/wrong feedback, and persist
mastery signals via the existing, unmodified mastery pipeline. User Story 1 is independently
shippable here.

**✅ Reached 2026-09-15.** Added one unplanned task beyond the original breakdown: a new
`apps/web/src/exercises.test.ts` (13 tests) directly exercising all six baseline
`ExerciseDefinition`s' `createSession`/`createMasterySignal` wiring — the two PracticeSession
integration tests (T023) only happened to exercise 2 of the 6 new exercises end-to-end, which had
left `exercises.ts`'s branch coverage at 65% (down from ~93% workspace-wide); it's back to 100% for
that file. Full workspace `typecheck` + `test` + `lint` all green: 6 new packages (all 100%
statement/branch/function/line coverage), `apps/web` at 97.58%/87.81%/98.66%/99.23%
(stmts/branches/funcs/lines), well above its 70% threshold.

---

## Phase 4: User Story 2 - Parent sees real baseline progress in existing reports (Priority: P2)

**Goal**: The existing grade-selection control (progression radar chart) offers "P" alongside
G1-G5; selecting it shows baseline-area mastery, with positional-language folded into the geometry
spoke; the advancement report table shows baseline rows once attempted.

**Independent Test**: Give a child profile baseline practice history (from User Story 1), then
confirm selecting "P" in the grade-selection control renders the mathematics radar using baseline
areas, and the skill mastery table shows the attempted baseline competencies' rows.

### Implementation for User Story 2

- [X] T024 [US2] Widen `apps/web/src/hooks/useChildGrade.ts`'s `currentGrade` and `setGrade` types
  from `1 | 2 | 3 | 4 | 5 | null` / `1 | 2 | 3 | 4 | 5` to `"P" | 1 | 2 | 3 | 4 | 5 | null` / `"P" |
  1 | 2 | 3 | 4 | 5`. (depends on T003) — done in T006 (pulled forward: required for `apps/web` to
  typecheck once T002/T003 landed).
- [X] T025 [US2] Widen `apps/web/src/components/parent/GradeSelector.tsx`'s `GRADES` list and
  props to include `"P"` alongside `1-5`, rendering a `"P"` button labeled `"P"` using the same
  radio-button pattern as the existing `G1`-`G5` buttons. (depends on T024) — done in T006 (pulled
  forward, same reason).
- [X] T026 [US2] Widen `computeMathematicsAreaProgress`'s `currentGrade` parameter type in
  `apps/web/src/radar/mathematicsRadar.ts` from `1 | 2 | 3 | 4 | 5` to `"P" | 1 | 2 | 3 | 4 | 5`; no
  change to the function body (research.md: the existing `c.targetGrade === currentGrade` filter
  and per-area averaging already work generically once `Competency.targetGrade` admits `"P"`).
  (depends on T002) — done in T006 (pulled forward, same reason).
- [X] T027 [P] [US2] Add/update tests: `apps/web/src/hooks/useChildGrade.test.ts`,
  `apps/web/src/components/parent/GradeSelector.test.tsx`, and
  `apps/web/src/radar/mathematicsRadar.test.ts` covering `currentGrade: "P"` — in particular that
  `math.geometry.baseline-position` and `math.geometry.baseline-shapes` both contribute to the
  same `"geometry"` area entry (spec Clarifications: positional-language folds into geometry, no
  new area). (depends on T024, T025, T026)
- [X] T028 [US2] Add a case to `apps/web/src/components/parent/AdvancementReport.test.tsx`:
  selecting "P" with no baseline practice history yet shows the radar's explicit no-data state
  (not a false 0%, spec FR-009); after some baseline mastery signals exist, the skill mastery table
  shows rows for the attempted baseline competencies labeled "P" (spec FR-010). **Correction to the
  "no code change expected" assumption**: this in fact required a real code change —
  `AdvancementReport.tsx` had no per-selected-grade "no data yet" distinction for *any* grade (only
  a global "no progress anywhere" gate); a child with progress elsewhere but zero baseline attempts
  would have seen every baseline radar area rendered as a false 0%. Added
  `shouldShowNoBaselineDataMessage` (gates only when the selected grade has applicable competencies
  AND none have been attempted — carefully scoped so it does NOT affect grades with zero applicable
  competencies at all, e.g. G2-G5 today, which correctly keep their existing "not yet applicable"
  per-area text unchanged). Verified via the full existing `AdvancementReport.test.tsx` suite
  (14 pre-existing tests unaffected) plus 2 new tests.

**Checkpoint**: A parent can view baseline mastery through the same radar chart and skill table
used for Grade 1-5, with no separate UI surface.

**✅ Reached 2026-09-15.** Full workspace `typecheck` + `test` (194 `apps/web` tests, up from 172)
+ `lint` all green.

---

## Phase 5: User Story 3 - Child works on baseline and Grade 1+ in parallel (Priority: P3)

**Goal**: Confirm the non-linear guarantee already implied by the data-driven design actually
holds for the new tier — no baseline-before-Grade-1 gate exists anywhere in the practice flow.

**Independent Test**: With a child profile that already has partial Grade 1 mastery, confirm every
baseline module is immediately selectable and practicable with no prerequisite-completion
requirement, and vice versa.

### Implementation for User Story 3

- [X] T029 [US3] Add an integration test (e.g. in `apps/web/src/components/GradePicker.test.tsx`
  or `App.test.tsx`) asserting that a profile with existing Grade 1 mastery signals can still check
  and start any baseline module with zero additional steps, and that a profile with existing
  baseline mastery can still check and start any Grade 1 module with zero additional steps (spec
  FR-006, SC-005). (depends on T020, T021) — added to `App.test.tsx`; completes a real Grade 1
  addition session, then a real baseline shape-recognition session, confirming both remain
  selectable/startable throughout. Verified stable across 2 repeated runs (real ~1200ms feedback
  delay, not mocked).
- [X] T030 [P] [US3] Add a unit test on `mentalAdditionCompetency`/`mentalSubtractionCompetency`
  (e.g. in `apps/web/src/curriculum.test.ts`) confirming their new
  `prerequisiteIds` entries exist as data only — no code path in `apps/web` or
  `packages/core/*` reads `prerequisiteIds` to block or gate a competency (competency-model's own
  contract: "a soft recommendation signal only — MUST NEVER be treated as a hard gate"). (depends
  on T019) — `apps/web` has no `@types/node`, so a source-text file scan wasn't viable; the data
  shape is asserted directly, and the actual behavioral guarantee (no gating occurs) is what T029
  proves end-to-end.

**Checkpoint**: Non-linear, parallel practice across baseline and Grade 1-5 is verified, not just
assumed.

**✅ Reached 2026-09-15.**

---

## Phase 6: Polish & Cross-Cutting Concerns

- [X] T031 [P] Update the top-of-file doc comment in `apps/web/src/skillsFrameworkSkills.ts`,
  which currently states the "P" reference text is "never a trackable competency/subject record:
  only mathematics corresponds to what the app actually tracks elsewhere" — correct this to reflect
  that mathematics' "P" tier is now backed by the ten real tracked competencies added in this
  feature (spec FR-011: the reference text and the tracked competency set must describe the same
  ten skills, not diverge). (depends on T019)
- [X] T032 Run `npm run typecheck --workspaces --if-present`, `npm run lint`, and `npm test
  --workspaces --if-present` from the `app` repo root as the final gate; all six new packages and
  every touched `apps/web`/`packages/core/*` file must pass with no regressions to the four
  existing exercises. — All green: typecheck clean across all 15 workspace packages; lint clean;
  tests: 6 new packages at 100% coverage each, `apps/web` at 197 passing tests (up from 167 at the
  start of this feature). (depends on all preceding tasks)

---

## Dependencies & Execution Order

- **Phase 1 (Setup)** → **Phase 2 (Foundational)**: strictly sequential, both block every user
  story.
- **Phase 3 (US1)**: depends only on Phase 2. Independently shippable MVP.
- **Phase 4 (US2)**: depends on Phase 2 (T002/T003 widenings) and on T019 (competency data) from
  US1 — cannot show baseline progress in reports before baseline competencies exist. In practice,
  build after US1.
- **Phase 5 (US3)**: depends on T019-T021 from US1 (needs baseline modules wired up to verify
  non-gating). In practice, build after US1.
- **Phase 6 (Polish)**: after all user stories.

```
Phase 1 → Phase 2 → Phase 3 (US1, MVP) → Phase 4 (US2) → Phase 6
                                       ↘ Phase 5 (US3) ↗
```

### Parallel execution examples

- Within Phase 3, T007, T009, T011, T013, T015, T017, T019 (six package implementations + the
  competency-data task) touch entirely disjoint files and can all run in parallel; each package's
  paired test task (T008, T010, T012, T014, T016, T018) can start as soon as its own implementation
  task lands.
- Within Phase 4, T027 (tests) can be written alongside T024-T026 once their type signatures are
  agreed, though it will only pass once all three land.
- T021 (registry wiring) can run in parallel with T020 (exercises.ts wiring) — different files,
  same upstream dependencies.

## Implementation Strategy

**MVP = Phase 1 + Phase 2 + Phase 3 (User Story 1)**: this alone delivers the core value (children
can practice all ten baseline skills with real mastery tracking) and is independently testable and
shippable per spec.md's own prioritization. Phases 4 and 5 add parent-facing visibility and a
non-linearity regression guard respectively, and can each be delivered as a follow-up increment
without touching Phase 3's files again.
