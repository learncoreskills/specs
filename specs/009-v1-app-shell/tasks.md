---

description: "Task list template for feature implementation"
---

# Tasks: V1 App Shell (Practice Loop Integration)

**Input**: Design documents from `/specs/009-v1-app-shell/` (spec.md, plan.md, research.md,
data-model.md, contracts/screen-flow.md, quickstart.md)

**Tests**: Included, at `apps/web`'s ADR-0004 bar (70%+ coverage, tracked not hard-blocking) —
lighter than the five dependency packages' 95% hard gate, since this layer is UI wiring rather
than pure business logic.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2)
so each can be implemented and tested independently. All paths are relative to
`apps/web/` inside the `learncoreskills/app` repo.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)

## Path Conventions

Existing `apps/web` workspace package. All five dependency packages
(`competency-model`, `plugin-engine`, `mental-addition`, `mastery-engine`, `profiles`) are already
implemented and published as workspace packages — this feature only adds them as dependencies of
`apps/web` and writes new `apps/web/src/**` code.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Wire the five dependency packages and a test runner into `apps/web`.

- [x] T001 Add `@learncoreskills/plugin-engine`, `@learncoreskills/mental-addition`,
  `@learncoreskills/mastery-engine`, and `@learncoreskills/profiles` (all `"*"`, npm workspace
  resolution) to `apps/web/package.json` dependencies (alongside the already-present
  `@learncoreskills/competency-model`); add all four to `apps/web/vite.config.ts`'s
  `optimizeDeps.exclude` array, matching the existing entry for `competency-model`
- [x] T002 Add `vitest`, `@vitest/coverage-v8`, `jsdom`, `@testing-library/react`, and
  `@testing-library/jest-dom` as devDependencies in `apps/web/package.json`; add `test`/`coverage`
  npm scripts (`vitest run` / `vitest run --coverage`); create `apps/web/vitest.config.ts` with
  `test.environment: "jsdom"` and a coverage threshold of 70% lines/branches (ADR-0004's tracked,
  non-blocking `apps/web` bar) and `test.setupFiles` pointing at a new
  `apps/web/src/test-setup.ts` that imports `@testing-library/jest-dom`

**Checkpoint**: `npm test --workspace apps/web` runs (with zero tests); `npm run typecheck
--workspace apps/web` still passes with the new dependencies present but unused.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The curriculum data, plugin registry, and persistence helper every screen depends on.

**⚠️ CRITICAL**: Both user stories read from these same modules — they must exist first.

- [x] T003 [P] Create `apps/web/src/curriculum.ts` exporting `mathematicsSubject: Subject` and
  `mentalAdditionCompetency: Competency` with exactly the field values in `data-model.md`'s
  "New content" table (moved from `App.tsx`'s current placeholder arrays)
- [x] T004 [P] Create `apps/web/src/registry.ts` exporting `pluginRegistry: PluginRegistry =
  createRegistry([mentalAdditionPlugin], [mentalAdditionCompetency])` (imports
  `mentalAdditionPlugin` from `@learncoreskills/mental-addition`, `createRegistry` from
  `@learncoreskills/plugin-engine`, and `mentalAdditionCompetency` from `./curriculum.js`)
- [x] T005 [P] Create `apps/web/src/storage/masterySignals.ts` implementing
  `readMasterySignals(childId: string): MasterySignal[]` and `appendMasterySignal(childId: string,
  signal: MasterySignal): void` against `window.localStorage`, keyed via `childStorageKey(childId,
  "mastery-signals")` from `@learncoreskills/profiles`, per `contracts/screen-flow.md`'s module
  signature
- [x] T006 [P] Write unit tests in `apps/web/src/storage/masterySignals.test.ts` for: `[]` returned
  when nothing is stored yet; `appendMasterySignal` followed by `readMasterySignals` returns the
  appended signal; two different `childId`s never see each other's appended signals (uses
  `localStorage` directly — available under the `jsdom` test environment from T002)

**Checkpoint**: Curriculum data, registry, and persistence helper all compile and the storage
helper's own tests pass; both user stories can now build on them.

---

## Phase 3: User Story 1 - Complete a practice session and see the result (Priority: P1) 🎯 MVP

**Goal**: With one child profile active, a child can run a full 10-question session at a chosen
tier, see immediate feedback per question, and see their mastery percentage update at the end —
and that percentage survives a page reload.

**Independent Test**: Manually run Scenario 2 and Scenario 3 from `quickstart.md` — start a
session, answer all 10 questions, see the summary percentage, reload, confirm it's still shown.

### Tests for User Story 1

- [x] T007 [P] [US1] Write a hook test in `apps/web/src/hooks/useMastery.test.ts` for: with no
  signals recorded, the returned percentage is `0`; after `appendMasterySignal` calls are made for
  a child, re-invoking the hook (or its underlying computation) reflects the new percentage
  (exercises `computeCompetencyMastery` wired to `readMasterySignals` + `curriculum.ts`)
- [x] T008 [P] [US1] Write a component test in `apps/web/src/components/PracticeSession.test.tsx`
  for: rendering starts on question 1 of the session with no visible timer element; submitting the
  correct answer shows a "correct" feedback state before advancing; submitting a wrong answer shows
  the revealed correct answer before advancing; after answering all 10 questions, an `onComplete`
  callback fires exactly once
- [x] T009 [P] [US1] Write a component test in `apps/web/src/components/TierPicker.test.tsx` for:
  all 5 tiers are selectable, and choosing one and starting a session invokes an `onStart(tier)`
  callback with the chosen tier

### Implementation for User Story 1

- [x] T010 [US1] Implement `useMastery(childId: string | null): CompetencyMastery | null` in
  `apps/web/src/hooks/useMastery.ts` — returns `null` when `childId` is `null`, otherwise
  `computeCompetencyMastery(readMasterySignals(childId), mentalAdditionCompetency)`, recomputed
  whenever `childId` changes or a `refreshToken`/version argument passed by the caller changes
  (depends on T003, T005; makes T007 pass)
- [x] T011 [US1] Implement `TierPicker` in `apps/web/src/components/TierPicker.tsx` — renders
  tiers `1..mentalAdditionCompetency.tierCount`, calls `onStart(tier)` when one is chosen and
  confirmed (depends on T003; makes T009 pass)
- [x] T012 [US1] Implement `PracticeSession` in `apps/web/src/components/PracticeSession.tsx` —
  props `{ childId, tier, onComplete }`; on mount, calls `createSession(tier, Date.now())` once
  (research.md #2); renders the current question with an answer input; on submit, calls
  `pluginRegistry.getPlugin("mental-addition")!.validateAnswer`, shows feedback (correct, or the
  revealed `correctSum` if wrong), calls `appendMasterySignal(childId, createMasterySignal(...))`
  immediately, then after a short delay advances `currentIndex` and clears feedback; calls
  `onComplete()` once all 10 are answered (depends on T004, T005; makes T008 pass)
- [x] T013 [US1] Implement `MasteryDisplay` in `apps/web/src/components/MasteryDisplay.tsx` —
  props `{ mastery: CompetencyMastery | null }`; renders the plain percentage (rounded to a whole
  number), or a "not started" presentation when `mastery` is `null` or its value is `0` with no
  attempts recorded (depends on T010)
- [x] T014 [US1] Wire `TierPicker` → `PracticeSession` → session-summary (re-showing
  `MasteryDisplay`) into `apps/web/src/App.tsx` for the single-active-child case, replacing the
  current placeholder body (depends on T010-T013)

**Checkpoint**: User Story 1 is fully functional and manually testable — Scenarios 2 and 3 from
`quickstart.md` both hold, independent of User Story 2's multi-profile UI (a single always-active
profile is enough to exercise this story).

---

## Phase 4: User Story 2 - Manage more than one child on the same device (Priority: P2)

**Goal**: A parent can create one or more child profiles, is prompted to create a first one if
none exist, and can switch the active child with each child's session/mastery fully independent.

**Independent Test**: Manually run Scenario 1 and Scenario 4 from `quickstart.md` — start from
zero profiles, create one, confirm no payment prompt; create a second, run a short session as one,
switch, confirm the other's mastery is untouched.

### Tests for User Story 2

- [x] T015 [P] [US2] Write a hook test in `apps/web/src/hooks/useProfiles.test.ts` for: with no
  profiles stored, `children` is `[]` and `activeChildId` is `null`; after calling the hook's
  `createProfile(alias)`, `children` includes the new profile and `activeChildId` equals its id
  (first-child auto-activation, per `006`); calling `createProfile` again with the same active
  child already set does not change `activeChildId`; calling `switchProfile(id)` updates
  `activeChildId`
- [x] T016 [P] [US2] Write a component test in `apps/web/src/components/ProfileManager.test.tsx`
  for: with zero profiles, only a creation form is rendered (no tier picker/session trigger
  reachable through it); after creating a profile, a list including it is shown with no
  payment/upgrade element anywhere in the rendered output; selecting a different existing profile
  invokes an `onSwitch(id)` callback

### Implementation for User Story 2

- [x] T017 [US2] Implement `useProfiles()` in `apps/web/src/hooks/useProfiles.ts` — React state
  `{ children, activeChildId }` initialized from `listChildProfiles`/`getActiveChildId` against
  `window.localStorage`, with `createProfile(alias)` and `switchProfile(id)` methods that call the
  corresponding `@learncoreskills/profiles` function and then re-read/update state (research.md
  #3) (makes T015 pass)
- [x] T018 [US2] Implement `ProfileManager` in `apps/web/src/components/ProfileManager.tsx` —
  props `{ children, activeChildId, onCreate, onSwitch }`; renders a creation form (alias text
  input + submit) and, when `children` is non-empty, a list of existing profiles with the active
  one indicated and each other one selectable via `onSwitch` (depends on T017; makes T016 pass)
- [x] T019 [US2] Wire `useProfiles` + `ProfileManager` into `apps/web/src/App.tsx`, gating the
  Phase 3 screen flow behind `children.length > 0` (FR-001 — the `NoProfiles` state from
  `contracts/screen-flow.md`), passing `activeChildId` through to `useMastery`/`PracticeSession`,
  and resetting any in-progress session state when `activeChildId` changes (per the
  switch-mid-session edge case) (depends on T014, T018)

**Checkpoint**: Both user stories are independently functional together — the full screen-flow
contract in `contracts/screen-flow.md` is now reachable end-to-end.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the feature meets the project's quality bar and matches the spec exactly.

- [x] T020 Run `npm run coverage --workspace apps/web` and confirm the new `src/hooks`,
  `src/components`, and `src/storage` code is at or above the 70% line/branch threshold from T002
  (ADR-0004's tracked `apps/web` bar); add any missing test to close an obvious gap
- [x] T021 [P] Run `npx eslint apps/web` and `npx tsc --noEmit -p apps/web/tsconfig.json`; fix any
  lint or strict-mode type error
- [~] T022 Run `npm run dev --workspace apps/web` and manually walk every scenario and edge case in
  `quickstart.md` (all four scenarios plus both edge cases) in a real browser, confirming each
  expected outcome holds. **Partially done**: confirmed the dev server boots and serves the app
  shell correctly (`vite` ready, HTML fetched successfully), and every scenario/edge case is
  covered by an equivalent automated test (`App.test.tsx`, jsdom + React Testing Library) that
  exercises the same user-facing flow. No headless-browser tooling (no `chromium-cli`, no
  Playwright/browser binary) was available in the environment this was built in to take an actual
  screenshot or drive a real browser — a human should do one real-browser pass before this is
  considered fully done, or a future session should set up browser automation tooling
  (`/run-skill-generator`) first.
- [x] T023 Confirm `npm run build --workspace apps/web` (the same command CI runs) still succeeds
  with the new dependencies and code

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS both user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. Manually testable with a single
  always-active profile, independent of User Story 2's profile-management UI.
- **User Story 2 (Phase 4)**: Depends on Foundational for its own hook/component (T015-T018); T019
  (wiring into `App.tsx`) depends on User Story 1's T014 already existing, since it wraps that flow
  behind profile gating rather than replacing it.
- **Polish (Phase 5)**: Depends on both user stories being complete.

### Parallel Opportunities

- T003, T004, T005 (Foundational, three separate new files) can be drafted in parallel; T006
  depends on T005 completing first.
- T007, T008, T009 (US1 tests, three separate files) can be drafted in parallel once Foundational
  is done.
- T015, T016 (US2 tests, two separate files) can be drafted in parallel with any US1 task once
  Foundational is done.
- T021 can run in parallel with T020/T022/T023 (Polish).

---

## Parallel Example: Foundational

```bash
# After Phase 1 (Setup) completes:
Task: "Create curriculum.ts with the one V1 Subject/Competency"
Task: "Create registry.ts building the plugin registry"
Task: "Create storage/masterySignals.ts persistence helper"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — a single always-active child running a full session end to
   end is the entire point of this feature (per spec.md's Why-this-priority); User Story 2 makes
   it usable by a real multi-child family but doesn't change what the loop itself does.
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 2–3 manually.
4. Proceed to Phase 4 (User Story 2) to add real multi-profile management before Polish — this
   closes out all five V1 specs' worth of work with an actually-usable app.

### Incremental Delivery

1. Setup + Foundational → dependencies wired, curriculum/registry/storage helper all compile and
   are tested.
2. User Story 1 → the core loop is playable (with an implicit single profile), mergeable on its
   own as a milestone.
3. User Story 2 → real profile creation/switching gates and drives the same loop, no change to
   User Story 1's session-running code itself.
4. Polish → coverage tracked, lint/typecheck/build all green, every quickstart scenario walked by
   hand in a real browser.
