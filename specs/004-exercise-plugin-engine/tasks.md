---

description: "Task list template for feature implementation"
---

# Tasks: Exercise Plugin Engine

**Input**: Design documents from `/specs/004-exercise-plugin-engine/` (spec.md, plan.md,
research.md, data-model.md, contracts/plugin-engine.api.md, quickstart.md)

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/core/*` package, and Constitution Principle VI (Determinism & Testability,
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
`packages/core/plugin-engine/{src,tests}` inside the `learncoreskills/app` repo, depending on the
already-implemented `packages/core/competency-model` (spec 001).

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [x] T001 Create `packages/core/plugin-engine/package.json` (name
  `@learncoreskills/plugin-engine`, `private: true`, one runtime dependency —
  `@learncoreskills/competency-model` as a workspace dependency (npm workspaces resolve this via
  a plain `"*"` version range, not the pnpm/yarn `workspace:*` protocol) — plus `vitest` +
  `@vitest/coverage-v8` as devDependencies, `test`/`coverage` npm scripts) and
  `packages/core/plugin-engine/tsconfig.json` extending the workspace root's strict TS config
  (`strict: true`, no implicit `any`, per ADR-0001/0004). No change to the root `package.json`
  `workspaces` array is needed — `packages/core/*` already matches this path.
- [x] T002 [P] Add a `vitest.config.ts` in `packages/core/plugin-engine/` with a coverage
  threshold of 95% lines/branches (`coverage.thresholds.lines = 95`, `branches = 95`), per
  ADR-0004's hard gate for core packages

**Checkpoint**: `npm test --workspace packages/core/plugin-engine` runs (with zero tests) and
`npm run coverage --workspace packages/core/plugin-engine` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared type definitions both user stories build on.

**⚠️ CRITICAL**: Both user stories add behavior around these same types — they must exist first.

- [x] T003 Define `Question` (`id: string`), `PrintableQuestion` (`questionId: string`),
  `MasterySignal` (`competencyId: string`, `tier: number`, `correct: boolean`, `timeMs: number`,
  `timestamp: number`, `questionId: string`), and `Plugin<TQuestion extends Question = Question,
  TAnswer = unknown>` (`id: string`, `competencyIds: string[]`, `generateQuestion(tier: number,
  seed: number): TQuestion`, `validateAnswer(question: TQuestion, answer: TAnswer): { correct:
  boolean }`, optional `toPrintable?(question: TQuestion): PrintableQuestion`) interfaces in
  `packages/core/plugin-engine/src/types.ts`, exactly per `data-model.md`'s field tables and
  `contracts/plugin-engine.api.md`
- [x] T004 Create empty `packages/core/plugin-engine/src/tier.ts` and
  `packages/core/plugin-engine/src/registry.ts` (module scaffolds, no logic yet) and
  `packages/core/plugin-engine/src/index.ts` barrel file re-exporting `./types` (US1/US2 add
  exports to it incrementally)

**Checkpoint**: Types compile under strict mode; both user stories can now build on them
independently.

---

## Phase 3: User Story 1 - Add a new exercise without touching core code (Priority: P1) 🎯 MVP

**Goal**: A trivial second plugin registers and runs end-to-end with zero changes to
engine/mastery/UI source files; every plugin's mastery signal has the identical `MasterySignal`
shape regardless of which plugin produced it; a duplicate plugin id or a reference to an unknown
competency id fails registration loudly.

**Independent Test**: Implement a trivial no-op/echo plugin, register it via `createRegistry`
alongside the one V1 competency, and confirm it is retrievable via `getPlugin`/
`getPluginsForCompetency` with zero changes to any file outside its own module and the registry
array — matches `quickstart.md` Scenarios 1–2 and the duplicate-id / unknown-competency-reference
edge cases.

### Tests for User Story 1

- [x] T005 [P] [US1] Write unit tests in `packages/core/plugin-engine/tests/registry.test.ts` for:
  `validatePluginRegistry` returning `valid: true, errors: []` for a set of plugins with unique
  ids and known `competencyIds` references, and `createRegistry` returning a `PluginRegistry`
  whose `getPlugin(id)`, `getPluginsForCompetency(competencyId)`, and `all()` behave per
  `data-model.md`'s `PluginRegistry` member table (never throwing on a missing id, returning `[]`
  for a competency no plugin trains)
- [x] T006 [P] [US1] Write unit tests in `packages/core/plugin-engine/tests/registry.test.ts` for:
  two plugins sharing the same `id` producing a `duplicate-plugin-id` error from
  `validatePluginRegistry`, and `createRegistry` throwing on the same input (spec edge case 1 —
  "must fail loudly, not silently keep one and drop the other")
- [x] T007 [P] [US1] Write unit tests in `packages/core/plugin-engine/tests/registry.test.ts` for:
  a plugin's `competencyIds` entry with no matching `Competency.id` producing an
  `unknown-competency-reference` error (naming both `pluginId` and `competencyId`) from
  `validatePluginRegistry`, and `createRegistry` throwing on the same input (spec edge case 3)
- [x] T008 [P] [US1] Write a unit test in `packages/core/plugin-engine/tests/index.test.ts`
  implementing a trivial no-op/echo `Plugin` (per `quickstart.md` Scenario 1), registering it via
  `createRegistry` with the one V1 competency (`math.addition.mental`, `tierCount: 5`), and
  asserting: it is retrievable via `getPlugin`/`getPluginsForCompetency`/`all()`, and a
  `MasterySignal` object built from its `generateQuestion`/`validateAnswer` output conforms to the
  exact same shape (`competencyId`, `tier`, `correct`, `timeMs`, `timestamp`, `questionId`) a
  second, differently-shaped mock plugin's output would also conform to (`quickstart.md` Scenario
  2, SC-002)

### Implementation for User Story 1

- [x] T009 [US1] Implement `validatePluginRegistry(plugins: Plugin[], competencies: Competency[]):
  ValidationResult` in `packages/core/plugin-engine/src/registry.ts` (import `Competency` from
  `@learncoreskills/competency-model`) with the `ValidationResult`/`PluginRegistryError` union from
  `contracts/plugin-engine.api.md`, wiring in duplicate-plugin-id detection and
  unknown-competency-reference detection (depends on T003; makes T005/T006/T007 pass)
- [x] T010 [US1] Implement `createRegistry(plugins: Plugin[], competencies: Competency[]):
  PluginRegistry` in `packages/core/plugin-engine/src/registry.ts` — calls
  `validatePluginRegistry` (T009) and throws a single `Error` whose message lists every problem
  found if invalid, otherwise returns a `PluginRegistry` object implementing `getPlugin`,
  `getPluginsForCompetency`, and `all()` per `data-model.md` (depends on T009; makes T005/T006/T007
  pass)
- [x] T011 [US1] Export `Plugin`, `Question`, `PrintableQuestion`, `MasterySignal`,
  `ValidationResult`, `PluginRegistryError`, `validatePluginRegistry`, `createRegistry`, and
  `PluginRegistry` from `packages/core/plugin-engine/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — a second plugin can
be added and registered as a self-contained module plus one registry-array entry, with duplicate
ids and unknown competency references rejected loudly (confirmed by T006/T007), and every plugin's
mastery signal shape provably identical (confirmed by T008, not by any per-plugin shape-conversion
code — there is none to write).

---

## Phase 4: User Story 2 - Deterministic, testable question generation (Priority: P2)

**Goal**: Question generation and answer validation are provably deterministic given a
seed/state, and a plugin can reject a tier its trained competency doesn't define using one shared,
tested guard rather than inventing its own bounds check.

**Independent Test**: Call the echo plugin's `generateQuestion`/`validateAnswer` twice each with
identical inputs and assert identical output; call `isValidTier` against the one V1 competency's
`tierCount` with in-range, out-of-range, and non-integer tiers — matches `quickstart.md` Scenario 3
and the invalid-tier edge case.

### Tests for User Story 2

- [x] T012 [P] [US2] Write unit tests in `packages/core/plugin-engine/tests/tier.test.ts` for
  `isValidTier(competency, tier)` against a competency with `tierCount: 5`: `tier: 3` → `true`;
  `tier: 6` → `false` (above range); `tier: 0` → `false` (below range); `tier: 1.5` → `false`
  (non-integer) — matches `quickstart.md`'s invalid-tier edge case
- [x] T013 [P] [US2] Extend the echo plugin test in
  `packages/core/plugin-engine/tests/index.test.ts` (from T008) with: calling
  `generateQuestion(tier, seed)` twice with the same `(tier, seed)` pair and asserting deep-equal
  results (FR-003, `quickstart.md` Scenario 3), and calling `validateAnswer(question, answer)`
  twice with the same inputs and asserting deep-equal `{ correct }` results

### Implementation for User Story 2

- [x] T014 [US2] Implement `isValidTier(competency: Competency, tier: number): boolean` in
  `packages/core/plugin-engine/src/tier.ts` (import `Competency` from
  `@learncoreskills/competency-model`) — pure function returning `Number.isInteger(tier) && tier >=
  1 && tier <= competency.tierCount` (depends on T003; makes T012 pass); update the echo plugin
  used in T008/T013 to call `isValidTier` as the first line of its `generateQuestion` and throw on
  a `false` result, demonstrating the pattern plugin authors (starting with
  `002-mental-addition-exercise`) are expected to follow
- [x] T015 [US2] Export `isValidTier` from `packages/core/plugin-engine/src/index.ts`

**Checkpoint**: Both user stories are independently functional — US1's registry and echo plugin
still work unchanged, and determinism plus tier-bounds rejection are now independently proven.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [x] T016 Run `npm run coverage --workspace packages/core/plugin-engine` and confirm
  `src/tier.ts`, `src/registry.ts`, and `src/index.ts` are at or above the 95% line/branch
  threshold from T002; add any missing edge-case test to close a gap (ADR-0004)
- [x] T017 [P] Run `npx eslint packages/core/plugin-engine` and
  `npx tsc --noEmit -p packages/core/plugin-engine/tsconfig.json`; fix any lint or strict-mode
  type error (ADR-0004: ESLint + Prettier + `strict: true` workspace-wide)
- [x] T018 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1–3 plus all three edge cases) and confirm each expected outcome holds

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS both user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. No dependency on US2.
- **User Story 2 (Phase 4)**: Depends on Foundational; extends the echo plugin T008 wrote, so
  within a solo implementation order T008 before T013 — but US2's own bounds-check tests (T012)
  stand on their own and do not require US1's tests to exist.
- **Polish (Phase 5)**: Depends on both user stories being complete.

### Parallel Opportunities

- T002 can run alongside T001 (Setup).
- T005, T006, and T007 (all US1 tests, same file but non-overlapping test blocks) can be drafted
  in parallel then merged.
- T012 (US2 tier tests) can be drafted in parallel with any US1 task once Foundational (Phase 2)
  is done, since it lives in a separate test file.
- T017 can run in parallel with T016/T018 (Polish).

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write unit tests for registry success path in tests/registry.test.ts"
Task: "Write unit tests for duplicate-plugin-id rejection in tests/registry.test.ts"
Task: "Write unit tests for unknown-competency-reference rejection in tests/registry.test.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — plugin registration with duplicate-id/unknown-reference
   rejection is already independently useful and unblocks `002-mental-addition-exercise` (the one
   V1 plugin) from having a real registry to register against.
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 1–2 and the duplicate-id /
   unknown-competency-reference edge cases.
4. Proceed to Phase 4 (User Story 2) to prove determinism and tier-bounds rejection before moving
   to the next spec in the V1 build order (`002-mental-addition-exercise`).

### Incremental Delivery

1. Setup + Foundational → package scaffolded, types compile.
2. User Story 1 → registration/lookup works, mergeable on its own.
3. User Story 2 → determinism and tier bounds proven, no earlier code touched except the one
   planned extension point (the echo plugin's `generateQuestion` calling `isValidTier`).
4. Polish → coverage/lint gates green, quickstart fully walked.
