---

description: "Task list template for feature implementation"
---

# Tasks: Accounts, Multiple Children & Privacy (V1 slice)

**Input**: Design documents from `/specs/006-accounts-privacy/` (spec.md, plan.md, research.md,
data-model.md, contracts/profiles.api.md, quickstart.md)

**Scope**: Per spec.md's **V1 Scope** section, only **User Story 1 and FR-001/FR-002** are
in-scope for V1 — User Story 2 and FR-003/FR-006/FR-007 (country/age-band fields, export/import,
deletion) are Phase 3 and deliberately **not** broken into tasks here; they remain future work
tracked directly against the spec's own Status line, not this task list.

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/core/*` package.

**Organization**: A single user story phase (User Story 1 = P1 — the only story in scope for V1).
All paths are relative to the `learncoreskills/app` repo (not this `specs` repo).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1)

## Path Conventions

Single npm workspace package, per plan.md's Project Structure:
`packages/core/profiles/{src,tests}` inside the `learncoreskills/app` repo. Zero dependency on any
other `packages/core/*` package.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [ ] T001 Create `packages/core/profiles/package.json` (name `@learncoreskills/profiles`,
  `private: true`, zero runtime dependencies, `vitest` + `@vitest/coverage-v8` as devDependencies,
  `test`/`coverage` npm scripts) and `packages/core/profiles/tsconfig.json` extending the
  workspace root's strict TS config (`strict: true`, no implicit `any`, per ADR-0001/0004). No
  change to the root `package.json` `workspaces` array is needed — `packages/core/*` already
  matches this path.
- [ ] T002 [P] Add a `vitest.config.ts` in `packages/core/profiles/` with a coverage threshold of
  95% lines/branches (`coverage.thresholds.lines = 95`, `branches = 95`), per ADR-0004's hard gate

**Checkpoint**: `npm test --workspace packages/core/profiles` runs (with zero tests) and
`npm run coverage --workspace packages/core/profiles` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared type definitions User Story 1 builds on.

- [ ] T003 Define `ChildProfile` (`id: string`, `alias: string`, `createdAt: number`),
  `ProfilesState` (`children: ChildProfile[]`, `activeChildId: string | null`), and
  `KeyValueStore` (`getItem(key: string): string | null`, `setItem(key: string, value: string):
  void`) interfaces in `packages/core/profiles/src/types.ts`, exactly per `data-model.md`'s field
  tables
- [ ] T004 Create empty `packages/core/profiles/src/profiles.ts` and
  `packages/core/profiles/src/namespace.ts` (module scaffolds, no logic yet) and
  `packages/core/profiles/src/index.ts` barrel file re-exporting `./types` (US1 adds exports to it
  incrementally)

**Checkpoint**: Types compile under strict mode.

---

## Phase 3: User Story 1 - Manage multiple children on one device for free (Priority: P1) 🎯 MVP

**Goal**: A parent can create multiple child profiles on one device with no payment gate, switch
the active profile, and derive a storage-isolation key per child so no two children's data can
ever collide.

**Independent Test**: Create several child profiles under one device, switch between them, and
confirm each has an independent `id`/namespaced storage key with no payment check anywhere —
matches `quickstart.md` Scenarios 1–2 and both edge cases.

### Tests for User Story 1

- [ ] T005 [P] [US1] Write unit tests in `packages/core/profiles/tests/profiles.test.ts` for:
  `createChildProfile(store, alias)` returns a `ChildProfile` with a generated `id`, the given
  `alias`, and a `createdAt` timestamp, and appends it to `listChildProfiles(store)`; creating a
  second child succeeds identically to the first (no payment/upgrade check exists to fail) — AS-1
- [ ] T006 [P] [US1] Write unit tests in `packages/core/profiles/tests/profiles.test.ts` for: the
  first child ever created automatically becomes `getActiveChildId(store)`; `switchActiveChild(
  store, childId)` updates `getActiveChildId(store)` to the given id while leaving
  `listChildProfiles(store)` unchanged (both children still present) — AS-2
- [ ] T007 [P] [US1] Write unit tests in `packages/core/profiles/tests/profiles.test.ts` for:
  `createChildProfile(store, "")` and `createChildProfile(store, "   ")` both throw (empty-alias
  edge case); `switchActiveChild(store, "does-not-exist")` throws and does not change
  `getActiveChildId(store)` (invalid-switch edge case)
- [ ] T008 [P] [US1] Write unit tests in `packages/core/profiles/tests/namespace.test.ts` for:
  `childStorageKey(childId, key)` returns a distinct string for distinct `childId`s given the same
  `key` (e.g. `childStorageKey("alex", "mastery-signals") !== childStorageKey("sam",
  "mastery-signals")`), and a distinct string for distinct `key`s given the same `childId`

### Implementation for User Story 1

- [ ] T009 [US1] Implement private `readState(store)`/`writeState(store, state)` helpers in
  `packages/core/profiles/src/profiles.ts` — JSON-serialize/deserialize `ProfilesState` under one
  fixed storage key (e.g. `"learncoreskills.profiles"`), defaulting to `{ children: [],
  activeChildId: null }` when nothing is stored yet (depends on T003)
- [ ] T010 [US1] Implement `createChildProfile(store: KeyValueStore, alias: string): ChildProfile`
  in `packages/core/profiles/src/profiles.ts` — throws if `alias.trim()` is empty; otherwise
  generates `id` via `crypto.randomUUID()` and `createdAt` via `Date.now()`, appends to the
  persisted `children` list, and sets `activeChildId` to the new child's id if no active profile
  existed yet (depends on T009; makes T005/T007's empty-alias case pass)
- [ ] T011 [US1] Implement `listChildProfiles(store: KeyValueStore): ChildProfile[]` and
  `getActiveChildId(store: KeyValueStore): string | null` in
  `packages/core/profiles/src/profiles.ts` (depends on T009; makes T005/T006 pass)
- [ ] T012 [US1] Implement `switchActiveChild(store: KeyValueStore, childId: string): void` in
  `packages/core/profiles/src/profiles.ts` — throws if `childId` is not present in the persisted
  `children` list, otherwise updates `activeChildId` (depends on T009; makes T006/T007's
  invalid-switch case pass)
- [ ] T013 [US1] Implement `childStorageKey(childId: string, key: string): string` in
  `packages/core/profiles/src/namespace.ts` — pure string function, e.g. returning
  `` `learncoreskills.child.${childId}.${key}` `` (makes T008 pass)
- [ ] T014 [US1] Export `ChildProfile`, `ProfilesState`, `KeyValueStore`, `createChildProfile`,
  `listChildProfiles`, `getActiveChildId`, `switchActiveChild`, `childStorageKey` from
  `packages/core/profiles/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — multiple free child
profiles, switching, and per-child storage-key isolation all work.

---

## Phase 4: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [ ] T015 Run `npm run coverage --workspace packages/core/profiles` and confirm
  `src/profiles.ts`, `src/namespace.ts`, and `src/index.ts` are at or above the 95% line/branch
  threshold from T002; add any missing edge-case test to close a gap (ADR-0004)
- [ ] T016 [P] Run `npx eslint packages/core/profiles` and
  `npx tsc --noEmit -p packages/core/profiles/tsconfig.json`; fix any lint or strict-mode type
  error (ADR-0004: ESLint + Prettier + `strict: true` workspace-wide)
- [ ] T017 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1–2 plus both edge cases) and confirm each expected outcome holds

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS User Story 1.
- **User Story 1 (Phase 3)**: Depends on Foundational only. This is the only user story in scope
  for V1 (see spec.md's V1 Scope section) — there is no Phase 4 "User Story 2" here the way `001`/
  `002`/`003`/`004`'s task lists have a second story phase.
- **Polish (Phase 4)**: Depends on User Story 1 being complete.

### Parallel Opportunities

- T002 can run alongside T001 (Setup).
- T005, T006, T007 (all US1 profile tests, same file but non-overlapping blocks) can be drafted in
  parallel then merged; T008 (namespace tests, separate file) can be drafted in parallel with all
  of them.
- T016 can run in parallel with T015/T017 (Polish).

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write profile creation tests in tests/profiles.test.ts"
Task: "Write active-profile switching tests in tests/profiles.test.ts"
Task: "Write invalid-input edge case tests in tests/profiles.test.ts"
Task: "Write namespacing tests in tests/namespace.test.ts"
```

---

## Implementation Strategy

### MVP First (and Only, for V1)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — this is the entire V1 slice of this spec; everything else in
   spec.md is explicitly Phase 3 (product-phase, not task-phase) work, tracked later against a
   fresh planning pass on this same spec once it becomes relevant.
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 1–2 and both edge cases.
4. Complete Phase 4 (Polish). This closes out `006-accounts-privacy`'s V1 scope entirely — with
   all five V1 specs (`001`, `002`, `003`, `004`, and this V1 slice of `006`) implemented, the
   V1 core loop (Exercise → Answer → Feedback → Mastery → Next Exercise, multi-child-safe) is
   complete at the package level, per `specs/README.md`.

### Incremental Delivery

1. Setup + Foundational → package scaffolded, types compile.
2. User Story 1 → profile CRUD, switching, and namespacing all work, mergeable as one unit (it's
   the only story in scope).
3. Polish → coverage/lint gates green, quickstart fully walked.
