---

description: "Task list template for feature implementation"
---

# Tasks: Mental Addition Exercise (First Exercise Plugin)

**Input**: Design documents from `/specs/002-mental-addition-exercise/` (spec.md, plan.md,
research.md, data-model.md, contracts/mental-addition.api.md, quickstart.md)

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/exercises/*` package, and Constitution Principle VI (Determinism & Testability,
NON-NEGOTIABLE) requires question generation and answer validation to be heavily unit-tested —
this is a project-wide standard, not an ad hoc choice for this feature.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2)
so each can be implemented and tested independently. All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)

## Path Conventions

Single npm workspace package, per plan.md's Project Structure:
`packages/exercises/mental-addition/{src,tests}` inside the `learncoreskills/app` repo, depending
on the already-implemented `packages/core/plugin-engine` (spec 004).

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [x] T001 Create `packages/exercises/mental-addition/package.json` (name
  `@learncoreskills/mental-addition`, `private: true`, one runtime dependency —
  `@learncoreskills/plugin-engine` via npm workspaces' `"*"` version range — plus `vitest` +
  `@vitest/coverage-v8` as devDependencies, `test`/`coverage` npm scripts) and
  `packages/exercises/mental-addition/tsconfig.json` extending the workspace root's strict TS
  config (`strict: true`, no implicit `any`, per ADR-0001/0004). No change to the root
  `package.json` `workspaces` array is needed — `packages/exercises/*` already matches this path.
- [x] T002 [P] Add a `vitest.config.ts` in `packages/exercises/mental-addition/` with a coverage
  threshold of 95% lines/branches (`coverage.thresholds.lines = 95`, `branches = 95`), per
  ADR-0004's hard gate

**Checkpoint**: `npm test --workspace packages/exercises/mental-addition` runs (with zero tests)
and `npm run coverage --workspace packages/exercises/mental-addition` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared PRNG and type definitions both user stories build on.

**⚠️ CRITICAL**: Both user stories generate questions through the same deterministic RNG and
`AdditionQuestion`/`AdditionSession` shapes — these must exist first.

- [x] T003 Implement a local seeded PRNG in `packages/exercises/mental-addition/src/rng.ts`:
  `createRng(seed: number): () => number` (mulberry32, returns a function yielding deterministic
  floats in `[0, 1)` on each call) and `randInt(rng: () => number, min: number, max: number):
  number` (inclusive integer in `[min, max]`), per research.md #2 — local to this package, not
  imported from `plugin-engine`
- [x] T004 [P] Define `AdditionQuestion` (extends `Question` from `@learncoreskills/plugin-engine`
  — `id: string`, `tier: 1 | 2 | 3 | 4 | 5`, `operandA: number`, `operandB: number`, `correctSum:
  number`) and `AdditionSession` (`tier: 1 | 2 | 3 | 4 | 5`, `questions: AdditionQuestion[]`)
  interfaces in `packages/exercises/mental-addition/src/types.ts`, exactly per `data-model.md`
- [x] T005 Create empty `packages/exercises/mental-addition/src/generate.ts` and
  `packages/exercises/mental-addition/src/plugin.ts` (module scaffolds, no logic yet) and
  `packages/exercises/mental-addition/src/index.ts` barrel file re-exporting `./types` (US1/US2
  add exports to it incrementally)

**Checkpoint**: RNG and types compile under strict mode; both user stories can now build on them
independently.

---

## Phase 3: User Story 1 - Practice mental addition and see immediate feedback (Priority: P1) 🎯 MVP

**Goal**: A 10-question session at one fixed tier can be generated, each question can be answered
(correct or incorrect) with a deterministic result, and a `MasterySignal` is produced per answered
question — independent of tier-boundary correctness (that's US2).

**Independent Test**: Call `createSession(1, seed)`, answer all 10 questions (some correctly, some
not) via `mentalAdditionPlugin.validateAnswer`, and confirm each answer's correctness matches
`question.correctSum` and a `createMasterySignal` call for each succeeds — matches `quickstart.md`
Scenario 1 and the abandoned-session edge case.

### Tests for User Story 1

- [x] T006 [P] [US1] Write unit tests in `packages/exercises/mental-addition/tests/plugin.test.ts`
  for: `mentalAdditionPlugin.validateAnswer(question, question.correctSum).correct === true` (AS-1)
  and `validateAnswer(question, question.correctSum - 1).correct === false` while
  `question.correctSum` remains readable off the question object for revealing (AS-2)
- [x] T007 [P] [US1] Write unit tests in `packages/exercises/mental-addition/tests/plugin.test.ts`
  for `createSession(tier, seed)`: returns `questions.length === 10`, every question's `tier`
  equals the session's `tier`, and answering only the first 3 of 10 questions still lets
  `createMasterySignal` succeed for each of those 3 with no dependency on the remaining 7
  (abandoned-session edge case)
- [x] T008 [P] [US1] Write unit tests in `packages/exercises/mental-addition/tests/plugin.test.ts`
  for `createMasterySignal(question, correct, timeMs, timestamp)`: returns exactly
  `{ competencyId: "math.addition.mental", tier: question.tier, correct, timeMs, timestamp,
  questionId: question.id }` (FR-008) — matches `quickstart.md` Scenario 1's per-question signal
  assertion (AS-3: signals available as each question is answered, not only at session end)

### Implementation for User Story 1

- [x] T009 [US1] Implement `createMasterySignal(question: AdditionQuestion, correct: boolean,
  timeMs: number, timestamp: number): MasterySignal` in
  `packages/exercises/mental-addition/src/plugin.ts` (import `MasterySignal` from
  `@learncoreskills/plugin-engine`) per the exact shape in `data-model.md` (depends on T004; makes
  T008 pass)
- [x] T010 [US1] Implement `mentalAdditionPlugin: Plugin<AdditionQuestion, number>` in
  `packages/exercises/mental-addition/src/plugin.ts` — `id: "mental-addition"`, `competencyIds:
  ["math.addition.mental"]`, `validateAnswer(question, answer)` returning `{ correct: answer ===
  question.correctSum }` (depends on T004; makes T006 pass — `generateQuestion` is wired in T013
  once US2's generator exists, so this task's `generateQuestion` may delegate to a not-yet-final
  `generateAdditionQuestion` import from T013)
- [x] T011 [US1] Implement `createSession(tier: 1 | 2 | 3 | 4 | 5, seed: number): AdditionSession`
  in `packages/exercises/mental-addition/src/plugin.ts` — draws 10 sub-seeds from `createRng(seed)`
  (T003) and calls `generateAdditionQuestion(tier, subSeed)` (T013) once per sub-seed, per
  research.md #3 (depends on T003, T013; makes T007 pass)
- [x] T012 [US1] Export `AdditionQuestion`, `AdditionSession`, `mentalAdditionPlugin`,
  `createSession`, `createMasterySignal` from `packages/exercises/mental-addition/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — a full session can
be created, answered, and produce mastery signals per question, with no dependency on US2's
tier-correctness guarantees (US1's tests only check `correctSum` matching, not digit-count/carrying
rules).

---

## Phase 4: User Story 2 - Progress through addition difficulty tiers (Priority: P2)

**Goal**: Each of the 5 tiers generates operands matching its FR-001 digit-count/carrying
definition, constructed so the constraint holds by construction (never filtered after the fact),
and generation is deterministic given `(tier, seed)`.

**Independent Test**: Call `generateAdditionQuestion(tier, seed)` for each tier `1..5` across many
seeds and confirm the digit-count/carrying invariant from `data-model.md`'s Tier Rules table holds
every time, and that calling with the same `(tier, seed)` twice returns a deep-equal result —
matches `quickstart.md` Scenario 2 and both determinism/tier-boundary edge cases.

### Tests for User Story 2

- [x] T013 [P] [US2] Write unit tests in `packages/exercises/mental-addition/tests/rng.test.ts`
  for `createRng(seed)`: same seed produces the same sequence of values across two independent
  calls to `createRng`; different seeds produce different first values (sanity check, not a
  statistical test); `randInt(rng, min, max)` never returns a value outside `[min, max]` across
  many draws
- [x] T014 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for Tier 1: across at least 1000
  seeds, `operandA <= 9`, `operandB <= 9`, and `operandA + operandB <= 9` always (never exactly 10
  — the tier-boundary edge case) — matches `quickstart.md`'s "Tier 1 never produces a sum of
  exactly 10" edge case
- [x] T015 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for Tier 2: across many seeds, both
  operands are single-digit (`<= 9`) and `operandA + operandB >= 10` always (carrying required)
- [x] T016 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for Tier 3: across many seeds,
  `operandA` is two-digit (`10..99`), `operandB` is one-digit (`0..9`), and the ones digit of
  `operandA` plus `operandB` is `<= 9` always (no carrying)
- [x] T017 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for Tier 4: across many seeds, both
  operands are two-digit (`10..99`), and their ones digits sum to `>= 10` always (carrying
  required)
- [x] T018 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for Tier 5: across many seeds,
  `operandA` is three-digit (`100..999`), `operandB` is two- or three-digit (`10..999`), and their
  ones digits sum to `>= 10` always (carrying required) — matches the `486+257` example in FR-001
- [x] T019 [P] [US2] Write unit tests in
  `packages/exercises/mental-addition/tests/generate.test.ts` for determinism: calling
  `generateAdditionQuestion(tier, seed)` twice with the same `(tier, seed)` for each of the 5
  tiers returns a deep-equal `AdditionQuestion` (FR-005, SC-003); and for invalid input: `tier: 0`,
  `tier: 6`, and `tier: 2.5` all throw

### Implementation for User Story 2

- [x] T020 [US2] Implement Tier 1 and Tier 2 generation in
  `packages/exercises/mental-addition/src/generate.ts`: `generateAdditionQuestion(tier, seed)`
  dispatches per tier; Tier 1 picks `operandA` in `0..9` then `operandB` in `0..(9 - operandA)`;
  Tier 2 picks `operandA` in `1..9` then `operandB` in `max(1, 10 - operandA)..9` — both using
  `randInt`/`createRng` from T003 (depends on T003, T004; makes T014/T015 pass)
- [x] T021 [US2] Implement Tier 3 and Tier 4 generation in
  `packages/exercises/mental-addition/src/generate.ts`: Tier 3 picks a one-digit `operandB` in
  `0..9`, then constructs `operandA` as a two-digit number whose ones digit is drawn from
  `0..(9 - operandB)` and whose tens digit is drawn from `1..9`; Tier 4 picks ones digits for both
  operands forcing their sum `>= 10` (`operandB`'s ones digit in `1..9`, `operandA`'s ones digit in
  `max(0, 10 - operandBOnes)..9`), then draws each tens digit from `1..9` (depends on T020; makes
  T016/T017 pass)
- [x] T022 [US2] Implement Tier 5 generation in
  `packages/exercises/mental-addition/src/generate.ts`: construct forced-carry ones digits as in
  Tier 4, draw `operandA`'s hundreds digit from `1..9` and tens digit from `0..9` (three-digit,
  `100..999`), and — using one more `rng()` draw to choose two-digit vs. three-digit — either draw
  `operandB`'s tens digit from `1..9` with hundreds digit `0` (two-digit, `10..99`) or its hundreds
  digit from `1..9` and tens digit from `0..9` (three-digit, `100..999`) (depends on T021; makes
  T018 pass); throw for `tier` outside `1..5` or non-integer `tier` (makes T019's invalid-input
  cases pass)
- [x] T023 [US2] Wire `mentalAdditionPlugin.generateQuestion` (from T010) to call
  `generateAdditionQuestion` (T022) in `packages/exercises/mental-addition/src/plugin.ts`, and
  export `generateAdditionQuestion` from `packages/exercises/mental-addition/src/index.ts` (makes
  T019's determinism assertions exercised through the public API too)

**Checkpoint**: Both user stories are independently functional — US1's session/signal flow still
works unchanged, and every tier's generation is now proven correct-by-construction and
deterministic.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [x] T024 Run `npm run coverage --workspace packages/exercises/mental-addition` and confirm
  `src/rng.ts`, `src/generate.ts`, and `src/plugin.ts` are at or above the 95% line/branch
  threshold from T002; add any missing edge-case test to close a gap (ADR-0004)
- [x] T025 [P] Run `npx eslint packages/exercises/mental-addition` and
  `npx tsc --noEmit -p packages/exercises/mental-addition/tsconfig.json`; fix any lint or
  strict-mode type error (ADR-0004: ESLint + Prettier + `strict: true` workspace-wide)
- [x] T026 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1–2 plus all edge cases) and confirm each expected outcome holds
- [x] T027 Confirm `mentalAdditionPlugin` type-checks as a `Plugin` when passed to
  `validatePluginRegistry`/`createRegistry` from `@learncoreskills/plugin-engine` (FR-010 — proves
  this plugin conforms to 004's contract without redefining it), by adding a small integration
  test in `packages/exercises/mental-addition/tests/plugin.test.ts`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS both user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational. T010/T011 reference
  `generateAdditionQuestion`, which US2 (T020-T022) implements — so within a solo implementation
  order, draft T009/T010/T011's structure first, then complete US2's generator (Phase 4), then
  finish wiring (T023), rather than treating the two phases as fully sequential.
- **User Story 2 (Phase 4)**: Depends on Foundational only for T013 (RNG tests) and T020's operand
  logic; T023 (wiring into the plugin) depends on US1's T010 existing.
- **Polish (Phase 5)**: Depends on both user stories being complete.

### Parallel Opportunities

- T002 can run alongside T001 (Setup).
- T004 can run alongside T003 (Foundational, different files).
- T006, T007, T008 (all US1 tests, same file but non-overlapping test blocks) can be drafted in
  parallel then merged.
- T014 through T019 (all US2 generation tests, same file but non-overlapping test blocks per tier)
  can be drafted in parallel then merged.
- T025 can run in parallel with T024/T026/T027 (Polish).

---

## Parallel Example: User Story 2

```bash
# After Phase 2 (Foundational) completes:
Task: "Write Tier 1 generation tests in tests/generate.test.ts"
Task: "Write Tier 2 generation tests in tests/generate.test.ts"
Task: "Write Tier 3 generation tests in tests/generate.test.ts"
Task: "Write Tier 4 generation tests in tests/generate.test.ts"
Task: "Write Tier 5 generation tests in tests/generate.test.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) together with enough of Phase 4 (T020-T023) to have a working
   `generateAdditionQuestion` — US1's session/signal flow is not meaningfully testable end-to-end
   without at least one real tier generator, unlike `004`'s echo-plugin pattern, since this
   feature's whole point is real addition questions.
3. **STOP and VALIDATE**: run `quickstart.md` Scenario 1 and the abandoned-session edge case.
4. Complete the remaining tiers in Phase 4 to prove every tier's digit-count/carrying rule before
   moving to the next spec in the V1 build order (`003-mastery-engine`).

### Incremental Delivery

1. Setup + Foundational → package scaffolded, RNG and types compile.
2. User Story 1 (+ Tiers 1-2 from US2, needed to exercise it end-to-end) → session/answer/signal
   flow works, mergeable together.
3. User Story 2 (remaining tiers) → all 5 tiers proven correct-by-construction and deterministic.
4. Polish → coverage/lint gates green, quickstart fully walked, FR-010 conformance proven against
   the real `plugin-engine` registry.
