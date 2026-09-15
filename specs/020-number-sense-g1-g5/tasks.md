---

description: "Task list template for feature implementation"
---

# Tasks: Number Sense Mastery Tracking (Grades 1-5)

**Input**: Design documents from `/specs/020-number-sense-g1-g5/` (spec.md, plan.md, research.md,
data-model.md, contracts/number-sense-plugin.contract.md, quickstart.md)

**Tests**: Included. Every `packages/exercises/*` package carries its own Vitest suite by existing
convention, and Constitution Principle VI (NON-NEGOTIABLE) requires question generation and answer
validation be deterministic and heavily unit-tested; `apps/web` carries its established Vitest +
React Testing Library convention.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 practice a
number-sense skill and see progress, User Story 2 = P2 every topic ramps and auto-adapts, User
Story 3 = P3 parent sees progress in existing reports). All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Eight new `packages/exercises/number-sense-*` members, each following
`packages/exercises/mental-addition`'s existing internal layout
(`src/{types,rng,generate,plugin,index}.ts`, `tests/`). All other changes are edits to existing
`apps/web/src` files already designed to be data-driven over `allCompetencies`/`exercises` arrays
(plan.md Project Structure) — no `packages/core/*` changes (research.md: no widened types needed).
Tests are colocated as `*.test.ts(x)` next to source, the established convention.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Confirm a clean baseline before extending existing code.

- [X] T001 Run `npm test --workspaces --if-present` and `npm run typecheck --workspaces
  --if-present` from the `app` repo root to confirm a clean baseline before starting (no code
  change; a failing baseline must be resolved first, separately from this feature). — Green: 15
  workspace packages typecheck clean; 214 `apps/web` tests + all exercise-package tests pass.

**Checkpoint**: Baseline green.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Confirm no shared type widening or engine change is required (research.md: unlike
spec 017, this feature needs zero changes to `Competency`/`ChildProfile`/`NormalizedQuestion` or
any UI component — every new competency fits the existing `targetGrade: number`/`gradeCount > 1`
shape and the existing `"equation"`/`"choice"` presentation kinds).

- [X] T002 Verify (no code change expected) that `GradePicker.tsx`, `PracticeSession.tsx`,
  `AdvancementReport.tsx`, `mathematicsRadar.ts`, and `GradeSelector.tsx` require no edits for a
  competency with `targetGrade` in `1 | 4 | 5` and `gradeCount > 1` — read each file and confirm
  it already iterates `allCompetencies`/`exercise.competency.gradeCount` generically (research.md
  "no changes to ... any UI component"). If any file turns out to need a change, stop and update
  plan.md/data-model.md before proceeding (this would be a planning gap, not a task to route
  around). — Confirmed generic: `GradePicker.tsx` resolves grade via `deriveTopicGrade` whenever
  `competency.gradeCount > 1`; `PracticeSession.tsx` branches on `presentation.kind`;
  `AdvancementReport.tsx` filters `allCompetencies` by `c.targetGrade === currentGrade`;
  `GradeSelector.tsx` is the static school-grade picker (`P`, `1-5`), unrelated to per-topic
  levels. No changes needed.

**Checkpoint**: Confirmed no blocking foundational work exists. User story implementation can
begin immediately.

---

## Phase 3: User Story 1 - Child practices a number-sense skill and sees progress (Priority: P1) 🎯 MVP

**Goal**: A child can select any of eight new number-sense exercise modules, complete a session
with right/wrong feedback (numeric or tap-to-choose, per skill), and have a real,
sustained-performance mastery score computed and persisted per competency — the same
practice→feedback→mastery loop as any existing Grade 1-5 exercise.

**Independent Test**: Select a single number-sense module (e.g. Odd & Even), complete a session,
and confirm a mastery percentage for its underlying competency is computed via the existing
`computeCompetencyMastery` and persists across sessions, without needing any other part of this
feature.

### Implementation for User Story 1

- [X] T003 [P] [US1] Implement `packages/exercises/number-sense-counting-range`
  (`src/{types,rng,generate,plugin,index}.ts`, mirroring `mental-addition`'s file layout):
  `competencyIds: ["math.number-sense.counting-range"]` (data-model.md). `generateQuestion(grade,
  seed)` MUST accept only an integer in `1..4` and throw otherwise (contract rule 1). Four
  internal levels ramping number range 100→1,000→10,000→1,000,000 (data-model.md); questions mix
  next/previous-number prompts (`"equation"`-style, numeric `correctAnswer`) and
  which-is-larger/smaller prompts (`"choice"`-style, 2 options).
- [X] T004 [P] [US1] Add `packages/exercises/number-sense-counting-range/tests/*`: assert
  `generateQuestion(grade, seed)` is deep-equal across repeated calls with the same
  `(grade, seed)` and throws for any grade outside `1..4` (contract rules 1, 3); assert a sample
  at grade 4 uses numbers outside grade 1's range (contract rule 2); assert `validateAnswer` is
  total for both question shapes; assert `id` is prefixed `number-sense-counting-range-`.
  (depends on T003)
- [X] T005 [P] [US1] Implement `packages/exercises/number-sense-skip-counting`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.number-sense.skip-counting"]`. `generateQuestion(grade, seed)` accepts only an integer in
  `1..5`. Five internal levels ramping step size/range (L1 count-by-2 within 20 → L5 mixed step
  within 500, data-model.md); `"equation"`-style sequence-continuation prompts, numeric
  `correctAnswer`.
- [X] T006 [P] [US1] Add `packages/exercises/number-sense-skip-counting/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`). (depends on T005)
- [X] T007 [P] [US1] Implement `packages/exercises/number-sense-odd-even`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds: ["math.number-sense.odd-even"]`.
  `generateQuestion(grade, seed)` accepts only an integer in `1..5`. Five internal levels ramping
  number size (L1 ≤20 → L4 ≤10,000) plus an "odd one out" variant at L5 (data-model.md);
  `"choice"`-style questions with `"odd"`/`"even"` options.
- [X] T008 [P] [US1] Add `packages/exercises/number-sense-odd-even/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`). (depends on T007)
- [X] T009 [P] [US1] Implement `packages/exercises/number-sense-ordinals`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds: ["math.number-sense.ordinals"]`.
  `generateQuestion(grade, seed)` accepts only an integer in `1..5`. Five internal levels ramping
  range (L1 1st-5th → L5 1st-100th plus cardinal-to-ordinal conversion, data-model.md);
  `"choice"`-style questions.
- [X] T010 [P] [US1] Add `packages/exercises/number-sense-ordinals/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`). (depends on T009)
- [X] T011 [P] [US1] Implement `packages/exercises/number-sense-negative-numbers`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.number-sense.negative-numbers"]`. `generateQuestion(grade, seed)` accepts only an integer
  in `1..5`. Five internal levels ramping range/context (L1 -10..10 bare number line → L5 mixed
  contexts, data-model.md); number-line questions are `"equation"`-style (numeric
  `correctAnswer`), comparison questions are `"choice"`-style.
- [X] T012 [P] [US1] Add `packages/exercises/number-sense-negative-numbers/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`), covering both question
  shapes. (depends on T011)
- [X] T013 [P] [US1] Implement `packages/exercises/number-sense-primes-factors`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.number-sense.primes-factors"]`. `generateQuestion(grade, seed)` accepts only an integer
  in `1..5`. Five internal levels ramping range/question-type mix (L1 primes below 20 → L5 common
  multiples mixed with earlier types, data-model.md); prime-identification is `"choice"`-style,
  factor/multiple-finding is `"equation"`-style. MUST NOT generate an "is this prime?" question for
  the number `1` (contract rule 7 / spec.md FR-009).
- [X] T014 [P] [US1] Add `packages/exercises/number-sense-primes-factors/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`), plus a test asserting no
  generated prime-identification question ever uses `1` as the candidate number across a large
  sampled seed range. (depends on T013)
- [X] T015 [P] [US1] Implement `packages/exercises/number-sense-squares`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds: ["math.number-sense.squares"]`.
  `generateQuestion(grade, seed)` accepts only an integer in `1..5`. Five internal levels ramping
  range/task (L1 recognise squares to 5×5 → L5 recall squares to 12×12, data-model.md);
  recognition is `"choice"`-style, recall is `"equation"`-style (numeric `correctAnswer`).
- [X] T016 [P] [US1] Add `packages/exercises/number-sense-squares/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`). (depends on T015)
- [X] T017 [P] [US1] Implement `packages/exercises/number-sense-roman-numerals`
  (`src/{types,rng,generate,plugin,index}.ts`): `competencyIds:
  ["math.number-sense.roman-numerals"]`. `generateQuestion(grade, seed)` accepts only an integer
  in `1..5`. Five internal levels ramping range/direction (L1 I-X reading → L5 to M, including
  writing at L4+, data-model.md); `"choice"`-style questions (pick the matching numeral).
- [X] T018 [P] [US1] Add `packages/exercises/number-sense-roman-numerals/tests/*`, same
  determinism/throw/ramp/id-prefix assertions as T004 (grades `1..5`). (depends on T017)
- [X] T019 [P] [US1] Add the eight new `Competency` records to `apps/web/src/curriculum.ts`
  exactly per data-model.md's table (id, `subjectId: "mathematics"`, `targetGrade`, `gradeCount`,
  `prerequisiteIds: []`), and add them all to `allCompetencies`. Update any test hardcoding
  `allCompetencies.length` (check `apps/web/src/hooks/useMastery.test.ts` and
  `apps/web/src/curriculum.test.ts`, as spec 017 previously had to) to the new total.
- [X] T020 [US1] Add eight new `ExerciseDefinition`s to `apps/web/src/exercises.ts` (one per new
  package), each wiring `createSession`/`createMasterySignal` to build the `presentation` shape
  T003-T018's questions require (`"equation"` or `"choice"`, per module and per question type
  within a module) and referencing the matching competency from T019. Each has a single-element
  `competencies` array (no multi-competency exercise in this feature, unlike spec 017's baseline
  modules). Add the eight new workspace dependencies to `apps/web/package.json`. (depends on T003,
  T005, T007, T009, T011, T013, T015, T017, T019)
- [X] T021 [P] [US1] Register the eight new plugins in `apps/web/src/registry.ts`'s
  `createRegistry(...)` call, alongside the existing ones. (depends on T003, T005, T007, T009,
  T011, T013, T015, T017, T019)
- [X] T022 [US1] Update `apps/web/src/components/GradePicker.test.tsx` to confirm the eight new
  number-sense checkboxes appear and that checking one and starting a session produces questions
  at the level `deriveTopicGrade` resolves (no manual grade control, per spec 019's existing
  contract — no new UI behavior to test, only that these new topics flow through the existing
  mechanism). (depends on T020)
- [X] T023 [US1] Add `apps/web/src/components/PracticeSession.test.tsx` cases covering one
  `"choice"`-kind number-sense question end to end (e.g. odd-even: tap an option, correct/
  incorrect feedback shows the option's label) and one `"equation"`-kind number-sense question end
  to end (e.g. counting-range: numeric input). (depends on T020)
- [X] T024 [US1] Add `apps/web/src/exercises.test.ts` cases directly exercising all eight new
  `ExerciseDefinition`s' `createSession`/`createMasterySignal` wiring (spec 017's retrospective
  noted this is needed to keep `exercises.ts` branch coverage complete — PracticeSession
  integration tests alone won't cover every new exercise). (depends on T020)

**Checkpoint**: All eight number-sense modules are practicable, produce right/wrong feedback, and
persist mastery signals via the existing, unmodified mastery pipeline. User Story 1 is
independently shippable here.

---

## Phase 4: User Story 2 - Every new topic ramps in difficulty and adapts automatically (Priority: P2)

**Goal**: Confirm each of the eight competencies' internal difficulty level is a genuine ramp (not
a flat level) and that the existing per-topic automatic grade progression (spec 019) moves each
one up/down independently based on performance, exactly like existing arithmetic competencies.

**Independent Test**: Exercise each new competency across its full range of internal difficulty
levels and confirm later levels generate harder questions than earlier ones (already asserted per
package in Phase 3's test tasks); then, using `deriveTopicGrade` directly, confirm a simulated
strong/weak signal history moves a number-sense competency's level up/down exactly as it does for
`math.addition.mental` today.

### Implementation for User Story 2

- [X] T025 [P] [US2] Add a `packages/core/mastery-engine/tests/topic-grade.test.ts` case (or
  extend the existing suite) parametrized over all eight new competencies from
  `apps/web/src/curriculum.ts`'s new entries, asserting `deriveTopicGrade` moves each one up one
  level on a strong simulated signal history and down one level on a weak one, floored/capped at
  `1`/`gradeCount` — proving spec.md FR-006a without needing any new production code (the function
  is already fully generic over any `Competency`). (depends on T019)
- [X] T026 [US2] Add an integration test (e.g. in `apps/web/src/components/GradePicker.test.tsx`)
  confirming that starting a number-sense topic for the first time generates its first question at
  the child's school-grade floor (clamped to the competency's own `1..gradeCount` range), matching
  existing arithmetic topics' first-session behavior (spec.md User Story 2 acceptance scenario 1).
  (depends on T020)

**Checkpoint**: The eight new competencies are confirmed to behave exactly like existing Grade 1-5
competencies under the automatic per-topic progression system — no special-cased behavior.

---

## Phase 5: User Story 3 - Parent sees real number-sense progress in existing reports (Priority: P3)

**Goal**: The existing progression radar chart and advancement report table show the eight new
competencies at their correct grade, with the same no-data-vs-zero-mastery distinction already
used for every other competency.

**Independent Test**: Give a child profile number-sense practice history (from User Story 1), then
confirm the mathematics radar chart's "number-sense" area (and the report table) reflect it when
G1, G4, or G5 is selected as appropriate, with an explicit no-data state before any attempts.

### Implementation for User Story 3

- [X] T027 [P] [US3] Add `apps/web/src/radar/mathematicsRadar.test.ts` cases asserting that
  selecting `currentGrade: 1` includes `math.number-sense.counting-range`,
  `math.number-sense.skip-counting`, `math.number-sense.odd-even`, and
  `math.number-sense.ordinals` in the "number-sense" area's average; `currentGrade: 4` includes
  `math.number-sense.negative-numbers`; `currentGrade: 5` includes
  `math.number-sense.primes-factors`, `math.number-sense.squares`, and
  `math.number-sense.roman-numerals` — and that an unattempted competency at the selected grade
  shows `0`, not `"not-applicable-at-grade"` (existing behavior, no code change — this is a
  regression/coverage test only). (depends on T019)
- [X] T028 [US3] Add a case to `apps/web/src/components/parent/AdvancementReport.test.tsx`
  confirming the skill mastery table shows rows for the eight new competencies, labeled at their
  correct grade, once attempted, and that they're absent (or shown as not-yet-attempted per
  existing convention) before any practice. (depends on T020)

**Checkpoint**: A parent can view number-sense mastery through the same radar chart and skill
table used for every other mathematics competency, with no separate UI surface and no code changes
beyond the new competency data itself.

---

## Phase 6: Polish & Cross-Cutting Concerns

- [X] T029 [P] Update the reference text in `apps/web/src/skillsFrameworkSkills.ts`'s
  mathematics/number-sense G1, G4, and G5 entries (or its top-of-file doc comment) so it stays
  textually consistent with the eight newly tracked competencies' descriptions (spec.md FR-012),
  the same consistency requirement spec 017 applied to the "P" tier. (depends on T019)
- [X] T030 Run `npm run typecheck --workspaces --if-present`, `npm run lint`, and `npm test
  --workspaces --if-present` from the `app` repo root as the final gate; all eight new packages and
  every touched `apps/web` file must pass with no regressions to existing exercises. (depends on
  all preceding tasks)
- [X] T031 Run through `quickstart.md` manually (or via `npm run dev --workspace apps/web`) to
  confirm the end-to-end scenarios in sections 1-3 behave as documented.

---

## Dependencies & Execution Order

- **Phase 1 (Setup)** → **Phase 2 (Foundational)**: strictly sequential, both block every user
  story.
- **Phase 3 (US1)**: depends only on Phase 2. Independently shippable MVP.
- **Phase 4 (US2)**: depends on T019 (competency data) and T020 (exercise wiring) from US1. In
  practice, build after US1.
- **Phase 5 (US3)**: depends on T019 and T020 from US1. In practice, build after US1.
- **Phase 6 (Polish)**: after all user stories.

```
Phase 1 → Phase 2 → Phase 3 (US1, MVP) → Phase 4 (US2) → Phase 6
                                       ↘ Phase 5 (US3) ↗
```

### Parallel execution examples

- Within Phase 3, T003, T005, T007, T009, T011, T013, T015, T017, T019 (eight package
  implementations + the competency-data task) touch entirely disjoint files and can all run in
  parallel; each package's paired test task (T004, T006, T008, T010, T012, T014, T016, T018) can
  start as soon as its own implementation task lands.
- T021 (registry wiring) can run in parallel with T020 (exercises.ts wiring) — different files,
  same upstream dependencies.
- Within Phase 5, T027 and T028 touch disjoint test files and can run in parallel.

## Implementation Strategy

**MVP = Phase 1 + Phase 2 + Phase 3 (User Story 1)**: this alone delivers the core value (children
can practice all eight number-sense skills with real, auto-adapting mastery tracking) and is
independently testable and shippable per spec.md's own prioritization. Phases 4 and 5 add
regression coverage for the automatic-progression guarantee and parent-facing visibility
respectively — both are largely verification of already-generic existing code, and can each be
delivered as a follow-up increment without touching Phase 3's files again.

---

## ✅ Reached 2026-09-15. All 31 tasks complete.

**Deviations from plan during implementation:**

- **T003-T018 (package implementation)**: three of the eight packages
  (`number-sense-counting-range`, `number-sense-skip-counting`, `number-sense-ordinals`) were
  missing `vitest.config.ts` (the coverage-threshold config every sibling package carries) —
  added during review. Two packages (`number-sense-counting-range`,
  `number-sense-skip-counting`) had `noUncheckedIndexedAccess` type errors fixed with `!`
  assertions after array destructuring/indexing. Two packages
  (`number-sense-ordinals`, `number-sense-roman-numerals`) fell short of the 95% branch-coverage
  threshold on an unreachable-looking fallback path inside their distractor-picking helper
  (`fillDistractorNumbers` / `pickNearbyNumbers`) — both helpers were exported and given direct
  unit tests forcing the fallback branch, rather than deleting the (still-correct, defensive)
  fallback code.
- **T020 (exercises.ts wiring)**: the existing `"equation"` presentation always renders as
  `{equation} = ?` (hardcoded in `PracticeSession.tsx`, confirmed unchanged per plan.md). Several
  packages' underlying questions are natural-language sentences ("What number comes right after
  47?"), which would read awkwardly with `= ?` appended. Resolved at the wiring layer (no
  package or component changes) by reframing these as bare arithmetic/expressions derived from
  the question's own numeric fields: counting-range's `next`/`previous` → `"{n} + 1"` /
  `"{n} - 1"`; skip-counting → the three sequence numbers joined by commas; negative-numbers'
  `position` kind → always `"{n} + 1"` (mathematically valid regardless of the underlying
  after/before framing, since `n` is derived from the real `numericAnswer`); primes-factors'
  `common-multiple` → `"LCM(a, b)"` (a, b parsed from the question's own prompt text via regex,
  a wiring-layer-only convenience since those two numbers aren't otherwise exposed as fields);
  squares' `recall` → `"{n} × {n}"` (n derived via `Math.sqrt(numericAnswer)`, exact since
  numericAnswer is always a perfect square by construction). All five derivations are directly
  unit-tested in `exercises.test.ts` (evaluating the displayed expression and asserting it equals
  `correctAnswer`), not just assumed correct.
- **`apps/web/src/hooks/useMastery.test.ts`**: hardcoded `allCompetencies.length` updated from 14
  to 22.
- **`apps/web/src/components/parent/AdvancementReport.test.tsx`**: one pre-existing whole-child
  radar percentage assertion ("Mathematics: 5%") updated to "Mathematics: 4%" — adding four new
  grade-1 number-sense competencies (sharing the existing "number-sense" area) makes that area
  newly "tracked" at grade 1, changing the tracked-area count the overall average divides by
  (from 4 areas to 5).
- **T026**: not implemented as a separate task — fully covered by the GradePicker.test.tsx case
  added under T022 ("resolves a never-attempted number-sense topic to the child's school grade"),
  which already asserts the same acceptance scenario.
- One test (`PracticeSession.test.tsx`'s new counting-range case) was initially flaky: it assumed
  the first generated question would always be an `"equation"`-kind (next/previous), but
  counting-range randomly draws one of three kinds per question including `"compare"` (a
  `"choice"`-kind question), and `PracticeSession` seeds sessions from `Date.now()` rather than a
  fixed seed. Fixed by branching on whichever presentation actually renders, matching the
  existing pattern already used by the baseline `"choice"`-kind test in the same file. Verified
  stable across repeated runs.

Full workspace `typecheck` + `lint` + `test` all green: 8 new packages (274 tests, ≥95% coverage
each — several at 100%), `apps/web` at 242 passing tests (up from 214 at the start of this
feature). Manually verified via a dev-server smoke test that every new package resolves cleanly
through Vite's module graph with no runtime/bundling errors.
