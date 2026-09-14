---

description: "Task list template for feature implementation"
---

# Tasks: Parent Area — Advancement Report & Data Export/Import

**Input**: Design documents from `/specs/011-parent-area-export-import/` (spec.md, plan.md,
research.md, data-model.md, contracts/child-export-file.md, contracts/screen-flow.md,
quickstart.md)

**Tests**: Included. `apps/web` already carries a 70% coverage bar (ADR-0004) and the established
Vitest + React Testing Library convention (`009`/`010`); `packages/core/*` carries a 95% bar
(matching `packages/core/profiles`'s `vitest.config.ts`) and Constitution VI requires the new
`child-export` package's serialize/parse/migrate functions be directly, deterministically tested.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1 advancement report,
User Story 2 = P1 export/import round trip, User Story 3 = P2 forward-compatible import). All
paths are relative to the `learncoreskills/app` repo (not this `specs` repo) unless noted.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Two new locations, following plan.md's Structure Decision: `packages/core/child-export/` (new
pure package — the versioned file-format logic, mirroring `packages/core/profiles`'s scaffold)
and `apps/web/src/components/parent/` (new UI, reusing `apps/web/src/docs.css`'s theme from
`010-docs-and-blog` rather than adding a new one). Tests are colocated as `*.test.ts(x)` next to
their source file, the established `009`/`010` convention — no separate `tests/` directory except
`packages/core/child-export/tests/fixtures/`, which holds versioned example files, not test code.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the one new package this feature adds. No new npm dependency is needed
(plan.md Technical Context) — export/import uses native browser APIs only.

- [X] T001 Create the `packages/core/child-export` package scaffold: `package.json` (name
  `@learncoreskills/child-export`, same shape as `packages/core/profiles/package.json`:
  `test`/`coverage`/`typecheck`/`lint` scripts, `vitest`+`@vitest/coverage-v8`+`typescript`
  devDependencies), `tsconfig.json` (extends `../../../tsconfig.base.json`, same as
  `packages/core/profiles/tsconfig.json`), and `vitest.config.ts` (v8 coverage provider, 95%
  lines/branches/functions/statements thresholds on `src/**/*.ts`, matching
  `packages/core/profiles/vitest.config.ts`); create empty `src/` and `tests/fixtures/`
  directories. No root `package.json` change needed — `packages/core/*` is already a glob
  workspace.

**Checkpoint**: `npm install` at the workspace root picks up the new package; `npm run
typecheck --workspace packages/core/child-export` succeeds against an empty `src/`.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The `/parent` route and its shell layout — both User Story 1's advancement report
and User Story 2's export/import controls render inside this shell (contracts/screen-flow.md).

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [X] T002 [P] Add a `/parent` route to `apps/web/src/App.tsx`, and a "Parent Area" nav link in
  `PracticeApp`'s header next to the existing "Documentation" link (`apps/web/src/App.tsx`
  currently renders that link via `<Link to="/docs" className="app-docs-link">`) — update
  `apps/web/src/App.test.tsx` to assert the link is present and navigates to `/parent`
  (contracts/screen-flow.md Routes; FR-001)
- [X] T003 [P] Implement `ParentArea` in `apps/web/src/components/parent/ParentArea.tsx`: wraps
  its content in the `.docs-theme` class from `apps/web/src/docs.css` (reused as-is from `010`,
  no new theme file per plan.md), renders a "Back to practice app" link to `/`, and — when there
  is no active child (`useProfiles().activeChildId === null`) — renders a short "create a child
  profile first" state with a link to `/` instead of any report/export content
  (contracts/screen-flow.md "`/parent` requires an active child profile"); add
  `apps/web/src/components/parent/ParentArea.test.tsx` covering both the no-active-child state and
  the "Back to practice app" link (depends on T002)

**Checkpoint**: `/parent` is reachable and renders the shell correctly for both "no active child"
and "active child" cases (with an empty body for now) — ready for US1 and US2 to fill in.

---

## Phase 3: User Story 1 - See the active child's advancement at a glance (Priority: P1) 🎯 MVP

**Goal**: A parent can open `/parent` and see the active child's real per-competency mastery,
computed by the existing mastery engine, with a clear empty state when there's no progress yet.

**Independent Test**: Open `/parent` for a child with recorded mastery signals — see accurate,
real mastery percentages. Switch to a child with none — see a "no progress yet" state, not an
error or blank screen.

### Implementation for User Story 1

- [X] T004 [US1] Implement `AdvancementReport` in
  `apps/web/src/components/parent/AdvancementReport.tsx`: takes the active child's mastery the
  same way `apps/web/src/hooks/useMastery.ts` already computes it for `MasteryDisplay`
  (`computeCompetencyMastery` over `readMasterySignals(childId)` and
  `mentalAdditionCompetency`), rendering the per-competency mastery percentage in the
  `docs.css`-themed, minimal layout described in plan.md/FR-002 (no charts/trends — a percentage
  and label is sufficient for V1); when `mastery` is `null` or has zero recorded signals, render a
  "no progress yet" message instead (FR-003); add
  `apps/web/src/components/parent/AdvancementReport.test.tsx` covering both the populated and
  empty states
- [X] T005 [US1] Mount `<AdvancementReport childId={activeChildId} />` inside `ParentArea.tsx`
  (`apps/web/src/components/parent/ParentArea.tsx`), in the branch where an active child exists;
  extend `ParentArea.test.tsx` to assert the report renders when a child is active (depends on
  T003, T004)

**Checkpoint**: User Story 1 is fully functional and independently testable — quickstart.md
Scenarios 1 and 2 pass.

---

## Phase 4: User Story 2 - Move a child's progress to another device (Priority: P1)

**Goal**: A parent can export a child's profile + full mastery-signal history to a file, and
import that file on another device (or a fresh profile on the same device), reproducing identical
mastery percentages.

**Independent Test**: Export a child with recorded signals; import the file into a fresh
`localStorage`; confirm the imported child's mastery percentages exactly match the source child's,
and that an invalid file is rejected with no partial profile created.

### Implementation for User Story 2

- [X] T006 [P] [US2] Define `ChildExportFileV1` (`schemaVersion: 1`, `exportedAt: number`,
  `profile: { id: string; alias: string; createdAt: number }`, `masterySignals: MasterySignal[]`)
  and `export const CURRENT_SCHEMA_VERSION = 1` in `packages/core/child-export/src/types.ts`,
  exactly per data-model.md's `ChildExportFileV1` field table (depends on T001)
- [X] T007 [P] [US2] Implement `serializeChildExport(profile: ChildProfile, masterySignals:
  MasterySignal[]): ChildExportFileV1` in `packages/core/child-export/src/serialize.ts` — pure,
  always writes `schemaVersion: CURRENT_SCHEMA_VERSION` and the current wall-clock time as
  `exportedAt` (contracts/child-export-file.md "Producer side"); add `serialize.test.ts` (depends
  on T006)
- [X] T008 [US2] Implement `parseChildExport(raw: unknown): ParseResult` in
  `packages/core/child-export/src/parse.ts`, where `ParseResult` is the discriminated union from
  contracts/child-export-file.md (`{ ok: true; data: { profile; masterySignals } } | { ok: false;
  reason: "unreadable" | "unsupported-newer-version" | "unsupported-older-version" |
  "invalid-shape" }`); for this task, cover only the `ok: true` current-version path (validating
  `schemaVersion === CURRENT_SCHEMA_VERSION`, `profile.id`/`profile.alias` present,
  `masterySignals` is an array) plus `"invalid-shape"` for a structurally wrong object; also create
  `packages/core/child-export/src/migrations.ts` with `export const migrations: Migration[] = []`
  and `export const OLDEST_SUPPORTED_SCHEMA_VERSION = 1` (empty chain for now — no version 2
  exists yet); never throw — every failure path returns `ok: false` (contracts/child-export-file.md
  "Consumer side"); add `parse.test.ts` for the cases covered here (depends on T006)
- [X] T009 [P] [US2] Create the barrel `packages/core/child-export/src/index.ts` re-exporting
  `ChildExportFileV1`, `CURRENT_SCHEMA_VERSION`, `serializeChildExport`, `parseChildExport`, and
  `ParseResult` (depends on T006, T007, T008)
- [X] T010 [P] [US2] Add `upsertChildProfile(store: KeyValueStore, profile: ChildProfile): void`
  to `packages/core/profiles/src/profiles.ts` — writes `profile` into `ProfilesState.children`,
  replacing the existing entry if one with the same `id` exists, otherwise appending (does not
  change `activeChildId`); add cases to `packages/core/profiles/profiles.test.ts` (or wherever
  that package's existing tests live) for both the insert-new and replace-existing paths
- [X] T011 [P] [US2] Add `writeMasterySignals(childId: string, signals: MasterySignal[]): void` to
  `apps/web/src/storage/masterySignals.ts` — bulk-overwrites the child's entire signal log at
  `childStorageKey(childId, "mastery-signals")` (unlike `appendMasterySignal`, which only appends
  one); extend `apps/web/src/storage/masterySignals.test.ts` (or equivalent) with a case proving a
  prior log is fully replaced, not merged
- [X] T012 [US2] Implement `exportChild(childId: string): void` in `apps/web/src/io/exportChild.ts`
  — reads the child's `ChildProfile` (from `listChildProfiles`/`@learncoreskills/profiles`) and
  `readMasterySignals(childId)`, calls `serializeChildExport`, `JSON.stringify`s the result into a
  `Blob`, and triggers a download via `URL.createObjectURL` + a programmatically-clicked `<a
  download="...">` (research.md Decision 4); add `exportChild.test.ts` mocking
  `URL.createObjectURL`/anchor click and asserting the downloaded content matches
  `serializeChildExport`'s output (depends on T007, T010, T011)
- [X] T013 [US2] Implement `importChild(file: File): Promise<ImportResult>` in
  `apps/web/src/io/importChild.ts`, where `ImportResult` is `{ status: "imported"; childId: string
  } | { status: "conflict"; parsed: ParsedChildExport } | { status: "error"; reason: ParseResult["reason"]
  | "unreadable" }`: reads `file.text()` (catching a read/JSON-parse failure as `"unreadable"`),
  calls `parseChildExport`, and on `ok: true` checks whether `listChildProfiles(window.localStorage)`
  already contains a profile with the same `id` (research.md Decision 5) — if so, returns
  `"conflict"` without writing anything; if not, calls `upsertChildProfile` + `writeMasterySignals`
  directly and returns `"imported"`; add `importChild.test.ts` covering the clean-import and
  malformed-file paths (depends on T008, T010, T011)
- [X] T014 [P] [US2] Implement `ExportChildButton` in
  `apps/web/src/components/parent/ExportChildButton.tsx` — calls `exportChild(activeChildId)` on
  click, disabled when there is no active child; add `ExportChildButton.test.tsx` (depends on
  T012)
- [X] T015 [US2] Implement `ImportChildButton` in
  `apps/web/src/components/parent/ImportChildButton.tsx` (a hidden `<input type="file"
  accept="application/json">` triggered by a visible button, calling `importChild` on selection)
  and `ImportConflictDialog` in
  `apps/web/src/components/parent/ImportConflictDialog.tsx` — rendered only when `importChild`
  returns `"conflict"`, offering "import as a new profile" (re-calls the write path with a freshly
  generated `id`, e.g. via `crypto.randomUUID()`, keeping the rest of the parsed data) vs "replace
  this profile's data" (writes with the original `id` via `upsertChildProfile` +
  `writeMasterySignals`) — never silently picking one (FR-008); add
  `ImportChildButton.test.tsx` and `ImportConflictDialog.test.tsx` covering the no-conflict and
  conflict-with-both-choices paths (depends on T013)
- [X] T016 [US2] Mount `<ExportChildButton />` and `<ImportChildButton />` inside `ParentArea.tsx`
  (active-child branch, alongside `AdvancementReport`), and refresh `useProfiles`'s child
  list/active child after a successful import the same way `createProfile` already does today;
  extend `ParentArea.test.tsx` accordingly (depends on T003, T014, T015)

**Checkpoint**: User Stories 1 AND 2 both work independently — quickstart.md Scenarios 1, 2, 3,
and 5 pass.

---

## Phase 5: User Story 3 - Trust that an exported file still imports after the app has updated (Priority: P2)

**Goal**: The compatibility contract in contracts/child-export-file.md is actually enforced and
tested — an old (still-supported) file always imports, a too-new file is clearly refused, and a
file with no recognizable version is treated as invalid, never guessed at.

**Independent Test**: Import a fixture file at the current schema version — succeeds. Hand-edit a
copy with an out-of-range `schemaVersion` (too high, or below `OLDEST_SUPPORTED_SCHEMA_VERSION`)
— refused with a specific, accurate message. Import a file with `schemaVersion` missing entirely —
treated as invalid, not guessed at.

### Implementation for User Story 3

- [X] T017 [P] [US3] Add `packages/core/child-export/tests/fixtures/v1.json` — a real,
  hand-written example `ChildExportFileV1` (a sample profile plus a handful of mastery signals),
  and a `parse.test.ts` case asserting it parses successfully with `ok: true` against
  `CURRENT_SCHEMA_VERSION` (contracts/child-export-file.md "Fixture tests" — this is the test that
  actually enforces the "old files keep importing" contract, not just a manual check) (depends on
  T008)
- [X] T018 [US3] Extend `packages/core/child-export/src/parse.ts` and `parse.test.ts` with the
  remaining `ok: false` cases from contracts/child-export-file.md: `schemaVersion` missing,
  non-numeric, or otherwise not a positive integer → `"invalid-shape"`; `schemaVersion >
  CURRENT_SCHEMA_VERSION` → `"unsupported-newer-version"`; `schemaVersion <
  OLDEST_SUPPORTED_SCHEMA_VERSION` → `"unsupported-older-version"` (depends on T008)
- [X] T019 [US3] In `ImportChildButton.tsx`
  (`apps/web/src/components/parent/ImportChildButton.tsx`), map each `ImportResult`/`ParseResult`
  `reason` (including the `"unreadable"` case from `importChild.ts`) to a distinct, specific
  message shown to the parent — never a generic/blank error (FR-007; contracts/child-export-file.md
  four `reason` values; quickstart.md Scenario 4); extend `ImportChildButton.test.tsx` with one
  case per reason (depends on T015, T018)

**Checkpoint**: All three user stories are independently functional — quickstart.md Scenarios 1–6
all pass.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Confirm coverage bars and the full validation guide, now that all stories are done.

- [X] T020 [P] Run `npm run coverage --workspace apps/web` and `npm run coverage --workspace
  packages/core/child-export`; confirm `apps/web`'s existing 70% bar (ADR-0004) and
  `child-export`'s 95% bar (T001's `vitest.config.ts` thresholds) are both met
- [X] T021 Walk through quickstart.md Scenarios 1–6 end to end in a real browser (`npm run dev
  --workspace apps/web`), including the two-browser-profile export/import round trip (Scenario 3)
  and the three invalid-file cases (Scenario 4)

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately.
- **Foundational (Phase 2)**: Depends on Setup completion — BLOCKS all user stories.
- **User Stories (Phase 3-5)**: All depend on Foundational phase completion.
  - US1 (Phase 3) has no dependency on US2/US3 — reuses only the existing mastery engine.
  - US2 (Phase 4) has no dependency on US1 — reuses only `ParentArea`'s shell from Phase 2.
  - US3 (Phase 5) extends `parse.ts`/`ImportChildButton.tsx`, both introduced in US2 — it can only
    start once US2's T008 and T015 exist, unlike the US1/US2 pair which are mutually independent.
- **Polish (Phase 6)**: Depends on all three user stories being complete.

### Within Each User Story

- US1: T004 (AdvancementReport) before T005 (mount it in ParentArea).
- US2: types (T006) before serialize/parse (T007, T008); serialize/parse/profiles/masterySignals
  (T006-T011) before the `io/` wrappers (T012, T013); `io/` wrappers before their buttons (T014,
  T015); buttons before mounting them in `ParentArea` (T016).
- US3: fixture test (T017) and parse rejection cases (T018) can run in parallel with each other;
  T019 (message wiring) depends on T018.

### Parallel Opportunities

- T002 and T003 (Phase 2) touch different files and can run in parallel.
- T006, T010, T011 (Phase 4) touch three different, currently-independent files and can start
  together; T007 and T009 follow T006.
- T014 (ExportChildButton) can be built in parallel with T013/T015 (import path) — different
  files, no shared dependency beyond T010/T011 which both already need.
- T017 (fixture + its test) can run in parallel with T018 (rejection-case tests) — same file
  (`parse.test.ts`) but additive, non-conflicting cases; sequence them if working solo, parallelize
  across two people if pairing.

---

## Parallel Example: Phase 4 (User Story 2) kickoff

```bash
# After Phase 2 (Foundational) is done, these can start together:
Task: "Define ChildExportFileV1 + CURRENT_SCHEMA_VERSION in packages/core/child-export/src/types.ts"
Task: "Add upsertChildProfile to packages/core/profiles/src/profiles.ts"
Task: "Add writeMasterySignals to apps/web/src/storage/masterySignals.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup.
2. Complete Phase 2: Foundational (CRITICAL — blocks all stories).
3. Complete Phase 3: User Story 1 (advancement report).
4. **STOP and VALIDATE**: quickstart.md Scenarios 1–2.
5. Deploy/demo if ready — a parent can already see real mastery in a dedicated area, even before
   export/import exists.

### Incremental Delivery

1. Setup + Foundational → `/parent` shell ready.
2. Add User Story 1 → validate → demo (MVP).
3. Add User Story 2 → validate (round trip + rejection) → demo — the feature's core "don't lose
   progress on device loss" promise is now real.
4. Add User Story 3 → validate (fixture + version-rejection tests) → demo — the compatibility
   contract is now enforced and regression-tested, not just documented.
5. Phase 6 polish (coverage, full quickstart walkthrough) before calling the feature done.

### Parallel Team Strategy

With two developers, once Phase 2 is done: one takes US1 (Phase 3, small — 2 tasks) then joins the
other on US2 (Phase 4, the bulk of the work); US3 (Phase 5) starts once US2's T008/T015 land.
