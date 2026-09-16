---

description: "Task list template for feature implementation"
---

# Tasks: Persistent Navigation Menu

**Input**: Design documents from `/specs/023-persistent-nav-menu/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/AppNav.md, quickstart.md

**Tests**: Not explicitly requested in the feature spec, but this codebase's established convention
(per research.md item 8 and every existing component) is a colocated `*.test.ts(x)` per source
file, and the spec's Acceptance Scenarios are concrete and testable. Test tasks are included,
matching the repo's existing coverage bar rather than skipping it.

**Organization**: Tasks are grouped by user story (spec.md priorities P1/P1/P2/P3) to enable
independent implementation and testing of each story. All implementation happens in the `app`
repo at `/home/vboxdev/Dev/learn-core-skills/app`; paths below are relative to that repo root
unless stated otherwise.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3, US4)
- Include exact file paths in descriptions

## Path Conventions

Existing monorepo layout (plan.md "Project Structure"):
- New core package: `packages/core/preferences/src/`
- New nav components: `apps/web/src/components/nav/`
- Modified existing files: `apps/web/src/App.tsx`, `apps/web/src/App.css`,
  `apps/web/src/components/SubjectPracticePage.tsx`, `apps/web/src/components/docs/DocsLayout.tsx`,
  `apps/web/src/components/parent/ParentArea.tsx`, `apps/web/src/docs.css`

---

## Phase 1: Setup

**Purpose**: Scaffold the new `@learncoreskills/preferences` package so later phases have
something to import.

- [X] T001 Create `packages/core/preferences/package.json`, mirroring
  `packages/core/profiles/package.json` exactly (name `@learncoreskills/preferences`, same
  `scripts` block — `test`: `vitest run`, `coverage`: `vitest run --coverage`, `typecheck`: `tsc
  --noEmit`, `lint`: `eslint .` — and the same `devDependencies` versions:
  `@vitest/coverage-v8@^5.0.0`, `typescript@^7.0.2`, `vitest@^5.0.0`).
- [X] T002 [P] Create `packages/core/preferences/tsconfig.json` extending the repo's
  `tsconfig.base.json`, matching the pattern in `packages/core/profiles/tsconfig.json`.
- [X] T003 Run `npm install` from the `app` repo root so the new workspace package is linked.

**Checkpoint**: `packages/core/preferences` exists as a recognized npm workspace with no source
files yet.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The `@learncoreskills/preferences` package's types and functions, and the
`AppNav`-related component shells, that every user story phase below builds on. Per data-model.md,
this also includes the `Language`/`PreferencesState` entity used by User Story 4, placed here
because `AppNav`'s structural shell (Phase 2) renders a language control slot regardless of which
story is implemented first.

**⚠️ CRITICAL**: No user story phase can begin until this phase is complete — `AppNav` is the
single shared component every story modifies.

- [X] T004 [P] Create `packages/core/preferences/src/types.ts` per data-model.md: export
  `type Language = "en" | "fr"`; `interface PreferencesState { language: Language }`; and
  `interface KeyValueStore { getItem(key: string): string | null; setItem(key: string, value:
  string): void }` (identical shape to `@learncoreskills/profiles`' `KeyValueStore`, so
  `window.localStorage` satisfies it as-is).
- [X] T005 [P] Create `packages/core/preferences/src/preferences.ts` per contracts/AppNav.md and
  data-model.md: `getLanguagePreference(store: KeyValueStore): Language` — reads storage key
  `learncoreskills.preferences`, JSON-parses a `PreferencesState`, and **returns `"en"` when the
  key is absent** (per data-model.md: "Default: `{ language: "en" }` when the key is absent...
  absence of stored data means 'English,' not 'unset'"); `setLanguagePreference(store:
  KeyValueStore, language: Language): void` — writes `{ language }` JSON-encoded to that same key.
  Follow `packages/core/profiles/src/profiles.ts`'s `readState`/`writeState` pure-function style
  exactly (no side effects beyond the passed-in `store`).
- [X] T006 [P] Create `packages/core/preferences/src/index.ts` re-exporting everything from
  `./types.js` and `./preferences.js`, matching `packages/core/profiles/src/index.ts`'s pattern.
- [X] T007 [P] Write `packages/core/preferences/src/preferences.test.ts`: a fake in-memory
  `KeyValueStore` (no `localStorage` mocking, per research.md item 7's testability rationale);
  assert `getLanguagePreference` returns `"en"` on an empty store; assert
  `setLanguagePreference(store, "fr")` followed by `getLanguagePreference(store)` returns `"fr"`;
  assert `setLanguagePreference` never touches any key other than `learncoreskills.preferences`.
- [X] T008 [US-shared] Create `apps/web/src/components/nav/useLanguagePreference.ts` per
  contracts/AppNav.md's hook contract: `useLanguagePreference(): { language: "en" | "fr";
  setLanguage: (language: "en" | "fr") => void }`, wrapping `getLanguagePreference`/
  `setLanguagePreference` from `@learncoreskills/preferences` against `window.localStorage`,
  mirroring `apps/web/src/hooks/useProfiles.ts`'s `useState` + read/write-through pattern exactly
  (depends on T004-T006).
- [X] T009 [P] [US-shared] Write `apps/web/src/components/nav/useLanguagePreference.test.ts`:
  `window.localStorage.clear()` in `beforeEach` (matching existing hook test convention); assert
  initial `language` is `"en"`; assert calling `setLanguage("fr")` updates the hook's returned
  `language` synchronously and persists across a fresh hook instance (simulating reload) (depends
  on T008).
- [X] T010 Create the `AppNav` component shell at `apps/web/src/components/nav/AppNav.tsx` per
  contracts/AppNav.md: `export interface AppNavProps { skin: "playful" | "professional" }`; inside,
  call `useLocation()` (react-router-dom) for the current pathname, `useProfiles()` (existing hook,
  unchanged) for active-child state, and `useLanguagePreference()` (T008) for the flag. Render a
  `<nav aria-label="App navigation">` (or `<header>` wrapping it) with placeholder/empty sections
  for: current-page indicator, Documentation/Blog links, child/grade area, switch-kid trigger, and
  language flag control — each section's real content is filled in by the user-story phases below,
  but the structural shell and prop contract must exist now so every story phase edits the same
  file incrementally rather than each reinventing it (depends on T008).
- [X] T011 [P] Create `apps/web/src/components/nav/AppNav.css` per research.md item 5: shared
  structural rules only at this phase (fixed/sticky positioning, flex layout, the `<details>`
  narrow-screen collapse container per research.md item 6) — skin-specific colors/fonts are added
  in the relevant story phase below, continuing to source from the existing `App.css`/`docs.css`
  via conditional class names `app-nav app-nav--playful` / `app-nav app-nav--professional`.
- [X] T012 Mount `<AppNav skin={...} />` once in `apps/web/src/App.tsx`, as a sibling above
  `<Routes>` inside `<BrowserRouter>` (per research.md item 1 — not inside each route's element).
  Derive `skin` from the current route via the table in contracts/AppNav.md ("Routes affected"):
  `/` and `/subjects/:id` → `"playful"`; `/docs*`, `/blog*`, `/parent` → `"professional"`. This
  requires either reading `useLocation()` inside a small wrapper the `<AppNav>` mount can consume,
  or having `AppNav` itself own the route→skin derivation internally and dropping the `skin` prop
  in favor of computing it from `useLocation()` directly — pick whichever avoids a second
  `useLocation()` call site outside the router's `Routes` tree; document the chosen approach in a
  one-line code comment since contracts/AppNav.md assumes the caller passes `skin` explicitly
  (depends on T010).

**Checkpoint**: `AppNav` renders (empty/placeholder sections) on every route, mounted exactly once,
with the right skin class per route, and `@learncoreskills/preferences` is fully implemented and
tested. No page's old header has been removed yet — that happens per-story below so each story
phase stays independently checkpoint-able.

---

## Phase 3: User Story 1 - Always know where you are (Priority: P1) 🎯 MVP

**Goal**: A single persistent, fixed-position menu appears on every page, correctly indicating the
current page, replacing today's four duplicated headers.

**Independent Test**: Navigate to each existing page (home, a subject page, docs, blog, parent
area) and confirm the same menu component is present in the same position on every one, with a
clear "current page" indicator, and that no page still renders its own separate header.

### Tests for User Story 1

- [X] T013 [P] [US1] Write `apps/web/src/components/nav/AppNav.test.tsx`: render `<AppNav
  skin="playful" />` (and `"professional"`) wrapped in `<MemoryRouter initialEntries={["/"]}>`
  (matching `DocsLayout.test.tsx`'s isolation pattern); assert the nav renders with
  `aria-label="App navigation"`; assert it shows "Home" as current page at `/`; re-render with
  `initialEntries={["/docs"]}` and assert it now shows "Documentation"; repeat for `/blog` →
  "Blog", `/parent` → "Parent Area", `/subjects/mathematics` → "Mathematics" (using the existing
  `subjectLabels` map from `apps/web/src/curriculum.ts`) (depends on T010, T012).
- [X] T014 [P] [US1] Update `apps/web/src/App.test.tsx`'s existing assertions that reference
  `HomePage`'s inline `.app-header`/Documentation/Parent-Area links (research.md item 8) to instead
  find those links inside the now-shared `AppNav`; add a new assertion that navigating from `/` to
  `/subjects/mathematics` (via the existing subjects-list flow already tested here) keeps the same
  nav element mounted and updates its current-page text, rather than unmounting/remounting a
  per-page header.
- [X] T015 [P] [US1] Update `apps/web/src/components/SubjectPracticePage.test.tsx`'s assertions
  that reference its own inline `.app-header`/"Back to home" link (research.md item 8) to reflect
  that this header is removed and the equivalent "back to home" affordance now lives in the shared
  `AppNav` (Home entry in the current-page indicator, or an explicit home link — confirm against
  whatever T017 implements).
- [X] T016 [P] [US1] Update `apps/web/src/components/docs/DocsLayout.test.tsx` and
  `apps/web/src/components/parent/ParentArea.test.tsx` to remove assertions against the
  now-deleted inline `.docs-nav` blocks in those two components, since that nav markup moves into
  `AppNav` (verified by T013 instead).

### Implementation for User Story 1

- [X] T017 [US1] In `apps/web/src/components/nav/AppNav.tsx`, implement the current-page indicator
  per research.md item 2: a small ordered lookup keyed on `useLocation().pathname` — `/` → "Home",
  `/subjects/:id` → `subjectLabels[subjectId] ?? subjectId` (import from `apps/web/src/curriculum.ts`,
  matching `SubjectPracticePage.tsx`'s existing fallback convention), `/docs` and `/docs/:id` →
  "Documentation", `/blog` and `/blog/:id` → "Blog", `/parent` → "Parent Area". Render this as
  visible text in the nav shell built in T010 (depends on T010, T012).
- [X] T018 [US1] Remove the inline `<header className="app-header">...</header>` block from
  `HomePage` in `apps/web/src/App.tsx` (lines currently rendering the mascot/title/Documentation
  and Parent Area links) — this content is now provided by the mounted `<AppNav>` (depends on
  T012, T017).
- [X] T019 [US1] Remove the inline `<header className="app-header">...</header>` block from
  `apps/web/src/components/SubjectPracticePage.tsx` (mascot/subject title/"Back to home" link) for
  the same reason (depends on T012, T017).
- [X] T020 [US1] Remove the inline `<nav className="docs-nav" ...>` block from
  `apps/web/src/components/docs/DocsLayout.tsx` (Documentation/Blog/"Back to practice app" links) —
  `DocsLayout` keeps its `<div className="docs-theme">`/`<main className="docs-main">{children}
  </main>`/`<BuildInfo />` structure, only the `<nav>` is removed since `AppNav` now supplies it
  (depends on T012, T017).
- [X] T021 [US1] Remove the inline `<nav className="docs-nav" aria-label="Parent area
  navigation">...</nav>` block from `apps/web/src/components/parent/ParentArea.tsx` ("Parent Area"
  label + "Back to practice app" link), keeping the rest of `ParentArea`'s structure unchanged
  (depends on T012, T017).
- [X] T022 [US1] In `apps/web/src/components/nav/AppNav.css`, finish the fixed-position layout
  (`position: sticky` or `fixed` per plan.md's "Constraints" — must not obscure page content on any
  page) and verify against every route manually per quickstart.md Scenario 1 that content doesn't
  render underneath the nav (add top padding/margin to `app-shell`/`docs-main` containers in
  `App.css`/`docs.css` if needed to prevent overlap) (depends on T011).

**Checkpoint**: At this point, User Story 1 is fully functional and independently testable — one
shared nav on every page, correctly indicating current page, no page has its own separate header
anymore (FR-001, FR-002, FR-014, SC-003).

---

## Phase 4: User Story 2 - See and switch the active child from anywhere (Priority: P1)

**Goal**: The active child's name and grade are visible in the nav on every page, with a
switch-kid control (existing children as choices, plus add-a-new-child) reachable from anywhere,
reusing — not duplicating — the existing `ProfileManager` create/switch logic.

**Independent Test**: Open any page with an active child, confirm name+grade appear in the nav,
click "switch kid," choose a different existing child, and confirm that child is now active
everywhere including after navigating to another page.

### Tests for User Story 2

- [X] T023 [P] [US2] Write `apps/web/src/components/nav/SwitchKidPanel.test.tsx`: render
  `<SwitchKidPanel profiles={...} activeChildId={...} onCreate={vi.fn()} onSwitch={vi.fn()}
  onClose={vi.fn()} />` directly (no router needed); assert each non-active profile renders a
  "Switch to X" control that calls `onSwitch(childId)` then `onClose()`; assert the add-child form
  requires a non-empty alias (matching `ProfileManager.test.tsx`'s existing validation assertions)
  and calls `onCreate(alias, grade)` then `onClose()` on submit; assert the panel still renders the
  add-child path even when `profiles` has exactly one entry (the active child, per spec Edge
  Cases: "switch-kid view must still offer the 'add a new child' path even when there is nothing
  else to switch to").
- [X] T024 [P] [US2] Extend `apps/web/src/components/nav/AppNav.test.tsx` (from T013): with an
  active child passed via a mocked/rendered `useProfiles()` state, assert the nav shows that
  child's alias and formatted grade (`"P"` → `"P"`, `1`-`5` → `"G1"`-`"G5"`, `null`/`undefined` →
  "No grade set", per data-model.md's display mapping); with `activeChildId: null`, assert the nav
  shows an "Add or choose a child" invitation instead of a blank area (FR-005, Acceptance Scenario
  5); assert clicking the switch-kid trigger opens `SwitchKidPanel` (depends on T023).
- [X] T025 [US2] Update `apps/web/src/App.test.tsx`: adjust/extend the existing "shows the subjects
  list only once a child is active" test so that once a child is active, `ProfileManager`'s
  add/switch form is asserted **absent** from the home page body (FR-010), while the nav's
  child/grade display and switch-kid control are asserted present instead; keep/add a case for the
  zero-child state where `ProfileManager` is still asserted present inline on the home page
  (research.md item 4 — first-run flow stays on the page until a child exists).

### Implementation for User Story 2

- [X] T026 [US2] Create `apps/web/src/components/nav/SwitchKidPanel.tsx` per contracts/AppNav.md's
  `SwitchKidPanelProps` (`profiles`, `activeChildId`, `onCreate`, `onSwitch`, `onClose`). Reuse
  `ProfileManager.tsx`'s existing markup/logic shape for the add-child form (alias text input,
  required non-empty per its `handleSubmit` guard; grade `<select>` with the same six options `""`
  (Select grade...), `"P"` (P (Pre-K)), `"1"`-`"5"` (Grade 1-5)) and the child list ("Switch to X"
  buttons, `⭐ (active)` badge for the active entry) — extract/copy the `formatGrade`,
  `pickFor`/`AVATARS`/`AVATAR_COLORS` avatar helpers from `ProfileManager.tsx` rather than
  reimplementing them differently, since FR-007 requires the same fields/validation/behavior, not
  a parallel implementation. On successful switch or create, call `onClose()` after the
  `onSwitch`/`onCreate` call (depends on T004-T009 only indirectly via shared types; no direct
  dependency).
- [X] T027 [US2] In `apps/web/src/components/nav/AppNav.tsx`, wire the child/grade display and
  switch-kid trigger: when `activeChildId !== null` (from the existing `useProfiles()` call already
  in the shell from T010), render the active child's alias + formatted grade; when `null`, render
  the "Add or choose a child" invitation (FR-005); add a button that toggles local `isSwitchKidOpen`
  state (per data-model.md "UI-only state") and, when open, renders `<SwitchKidPanel
  profiles={children} activeChildId={activeChildId} onCreate={createProfile}
  onSwitch={switchProfile} onClose={() => setIsSwitchKidOpen(false)} />` using the same
  `createProfile`/`switchProfile` functions `useProfiles()` already returns (depends on T010,
  T026).
- [X] T028 [US2] In `apps/web/src/App.tsx`'s `HomePage`, wrap the existing `<ProfileManager ... />`
  render in a `activeChildId === null` guard so it only renders inline pre-first-child (FR-010);
  once a child is active, `HomePage` no longer renders `ProfileManager` at all — the nav's
  switch-kid control (T027) is the only place that flow lives from then on (per research.md item 4
  and spec Edge Cases) (depends on T027).
- [X] T029 [P] [US2] Style `SwitchKidPanel` and the nav's child/grade area in
  `apps/web/src/components/nav/AppNav.css` as a compact popover/panel (not the home page's
  full-width `.card` layout that `ProfileManager` uses elsewhere) — legible against both the
  playful and professional skins per research.md item 5 (depends on T011).

**Checkpoint**: User Stories 1 AND 2 both work independently — active child/grade visible and
switchable from any page, home page no longer shows the children screen inline once a child is
active (FR-004 through FR-010, SC-002).

---

## Phase 5: User Story 3 - Reach documentation and blog from anywhere (Priority: P2)

**Goal**: Documentation and Blog links are present in the nav on every page (not only reachable via
the home page today).

**Independent Test**: From any page other than home, click the nav's Documentation link and
confirm the same `/docs` destination opens; repeat for Blog.

### Tests for User Story 3

- [X] T030 [P] [US3] Extend `apps/web/src/components/nav/AppNav.test.tsx` (from T013/T024): assert
  a `Documentation` link with `href="/docs"` and a `Blog` link with `href="/blog"` are present in
  the nav regardless of which route it's rendered at (e.g. also assert their presence when
  `initialEntries={["/parent"]}` or `["/subjects/mathematics"]}`, not only at `/`) (depends on
  T013).

### Implementation for User Story 3

- [X] T031 [US3] In `apps/web/src/components/nav/AppNav.tsx`, add the Documentation
  (`<Link to="/docs">Documentation</Link>`) and Blog (`<Link to="/blog">Blog</Link>`) links to the
  nav shell — these are the same destinations `HomePage`'s removed header (T018) and `DocsLayout`'s
  removed nav (T020) already linked to, so no new route or page behavior is introduced, only the
  link's presence on every page (depends on T010, T012).

**Checkpoint**: User Stories 1, 2, and 3 all work independently — Documentation and Blog are one
click away from every page (FR-003, User Story 3 Acceptance Scenarios 1-2).

---

## Phase 6: User Story 4 - Set a language preference (Priority: P3)

**Goal**: A language flag control (English/French, English default) is visible in the nav,
persists across app restarts, and changes no other visible text.

**Independent Test**: Open the menu, confirm English is selected by default, switch to French,
reload the app, confirm French is still selected and no other text changed.

### Tests for User Story 4

- [X] T032 [P] [US4] Extend `apps/web/src/components/nav/AppNav.test.tsx` (from T013):
  `window.localStorage.clear()` in `beforeEach`; assert the English flag is shown as selected by
  default (FR-011); simulate clicking the French flag option and assert the nav now shows French
  selected (FR-012); assert no other nav text (current-page indicator, child/grade area,
  Documentation/Blog link labels) changes as a result (FR-013) (depends on T008, T013).
- [X] T033 [P] [US4] Extend `apps/web/src/components/nav/useLanguagePreference.test.ts` (from T009)
  if not already covered there: assert that constructing a fresh hook instance after
  `setLanguage("fr")` (simulating an app restart) returns `language: "fr"`, not the `"en"` default
  (SC-004) (depends on T009).

### Implementation for User Story 4

- [X] T034 [US4] Create `apps/web/src/components/nav/LanguageFlagControl.tsx`: renders the two flag
  options (English 🇬🇧 / French 🇫🇷 or equivalent accessible labels), visually distinguishes the
  currently-selected one, and calls a passed-in `setLanguage` callback when the other option is
  clicked — no translation logic, purely a display/selection control per FR-013 (depends on none
  beyond T008's hook shape).
- [X] T035 [US4] In `apps/web/src/components/nav/AppNav.tsx`, wire `useLanguagePreference()`
  (already called in the shell per T010) to render `<LanguageFlagControl language={language}
  setLanguage={setLanguage} />` in the nav's language slot (depends on T010, T034).
- [X] T036 [P] [US4] Style `LanguageFlagControl` in `apps/web/src/components/nav/AppNav.css`,
  ensuring the currently-selected flag is visually distinguished on both playful and professional
  skins (depends on T011).

**Checkpoint**: All four user stories are independently functional — the full feature is complete
(FR-011 through FR-013, SC-004).

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Narrow-screen usability (FR-015, cuts across every story's controls), the mid-session
active-child-removed edge case, and final validation against quickstart.md.

- [X] T037 [P] Wrap `AppNav`'s secondary controls (switch-kid trigger, Documentation/Blog links,
  language flag — everything except the current-page indicator) in a `<details>/<summary>`
  disclosure in `apps/web/src/components/nav/AppNav.tsx`, reusing the existing idiom from
  `apps/web/src/components/GradePicker.tsx` (research.md item 6) rather than introducing a new
  hamburger/toggle pattern; collapse this behind the existing `@media (max-width: 420px)` breakpoint
  convention already used in `App.css`, added to `AppNav.css` (FR-015) (depends on T017, T027,
  T031, T035).
- [X] T038 [P] Write a narrow-screen test in `apps/web/src/components/nav/AppNav.test.tsx` (or a
  dedicated `AppNav.responsive.test.tsx` if that keeps the file more readable) asserting every
  control (current-page indicator, Documentation link, Blog link, child/grade display, switch-kid
  trigger, language flag) remains present in the DOM and reachable (not `display: none` /
  `hidden`) regardless of viewport width, matching FR-015's "even if some are grouped behind a
  secondary control" allowance (depends on T037).
- [X] T039 In `apps/web/src/components/nav/AppNav.tsx`, verify (add a test if not already covered
  by T024) that when the active child is removed while its page is open — `useProfiles()`'s
  `activeChildId` becomes `null` via the existing `refresh()`/state update path — the nav falls
  back to the "no active child" invitation state (T027) rather than showing a stale name/grade
  (spec Edge Cases, no new code expected beyond confirming T027's `activeChildId === null` branch
  already handles this correctly).
- [X] T040 Run the full validation suite from the repo root: `npm run lint`, `npm run typecheck`,
  `npm test`, `npm run coverage` (or the `validate-before-commit` skill's bundled script) across
  the whole `app` workspace, and fix any failures surfaced by the header/nav removals in Phases 3-6.
- [ ] T041 Manually execute every scenario in `specs/023-persistent-nav-menu/quickstart.md`
  (Scenarios 1-6) against `npm run dev --workspace=@learncoreskills/web`, confirming each passes as
  described.
- [ ] T042 Per this project's constitution (`Development Workflow`, three-repo sequence) and
  `specs/CLAUDE.md`, add or extend today's dated post in the sibling `blog` repo
  (`../blog/YYYY-MM-DD-<slug>.md`) describing this feature in story style for a general audience,
  once implementation and validation above are complete — required before the feature is
  considered done.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — can start immediately.
- **Foundational (Phase 2)**: Depends on Setup completion — BLOCKS all user stories (every story
  phase edits `AppNav.tsx`/`AppNav.css`, both created here).
- **User Stories (Phase 3-6)**: All depend on Foundational phase completion.
  - US1 (Phase 3) has no dependency on US2/US3/US4 and should be implemented first — it's the MVP
    and everything else attaches to the same nav shell it finishes wiring up.
  - US2 (Phase 4), US3 (Phase 5), and US4 (Phase 6) each add an independent section to the same
    `AppNav.tsx` file; they don't depend on each other's logic, but since they share one file,
    treat them as sequential within a solo-developer workflow to avoid merge conflicts (the
    "Parallel Team Strategy" below is for multiple developers on separate branches/worktrees).
- **Polish (Phase 7)**: Depends on Phases 3-6 (every story's controls must exist before the
  narrow-screen wrap in T037, and blog write-up T042 depends on everything above being verified).

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) — no dependency on other stories.
- **User Story 2 (P1)**: Can start after Foundational (Phase 2) — independently testable, but
  shares `AppNav.tsx` with US1, so finishing US1's edits first avoids rework.
- **User Story 3 (P2)**: Can start after Foundational (Phase 2) — smallest story, no dependency on
  US1/US2 logic (only shares the file).
- **User Story 4 (P3)**: Can start after Foundational (Phase 2) — fully independent logic
  (language preference has no relationship to child/page state).

### Within Each User Story

- Tests before implementation (write tests, confirm they fail, then implement).
- `SwitchKidPanel`/`LanguageFlagControl` (leaf components) before wiring them into `AppNav.tsx`.
- Header/nav removal from each old page (`App.tsx`, `SubjectPracticePage.tsx`, `DocsLayout.tsx`,
  `ParentArea.tsx`) only after `AppNav` already renders the equivalent content, to avoid a
  moment where neither old nor new nav shows the current page.

### Parallel Opportunities

- T001-T002 (package.json/tsconfig) can run in parallel; T003 (`npm install`) must follow both.
- T004-T007 (preferences package types/functions/index/tests) can run in parallel — different
  files, and T007's test only needs T004-T005's exports to exist to be written (though it should
  fail until T005 is implemented if following strict TDD).
- T013-T016 (test updates across four different test files) can run in parallel.
- T023-T024 (SwitchKidPanel test + AppNav test extension) can run in parallel once T010 exists.
- Different user story phases (3-6) could be split across separate developers/worktrees working
  from the same Phase 2 checkpoint, per the "Parallel Team Strategy" below — the file-sharing
  caveat above applies only to solo sequential work.

---

## Parallel Example: Foundational Phase

```bash
# Launch preferences-package file creation together (different files):
Task: "Create packages/core/preferences/src/types.ts per data-model.md"
Task: "Create packages/core/preferences/src/preferences.ts per contracts/AppNav.md"
Task: "Create packages/core/preferences/src/index.ts re-exporting types.ts and preferences.ts"
Task: "Write packages/core/preferences/src/preferences.test.ts"
```

## Parallel Example: User Story 1 test updates

```bash
Task: "Write apps/web/src/components/nav/AppNav.test.tsx"
Task: "Update apps/web/src/App.test.tsx for shared nav"
Task: "Update apps/web/src/components/SubjectPracticePage.test.tsx for removed header"
Task: "Update DocsLayout.test.tsx and ParentArea.test.tsx for removed inline nav"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup.
2. Complete Phase 2: Foundational (CRITICAL — blocks all stories; note this phase already produces
   a fully working `@learncoreskills/preferences` package even though US4 consumes it later).
3. Complete Phase 3: User Story 1.
4. **STOP and VALIDATE**: Confirm quickstart.md Scenario 1 passes — one nav, correct current-page
   indicator, no page retains its own header.
5. Deploy/demo if ready — this alone satisfies FR-001, FR-002, FR-014, SC-003.

### Incremental Delivery

1. Setup + Foundational → nav shell mounted everywhere, empty sections.
2. Add User Story 1 → current-page indicator works, old headers removed → validate → demo (MVP!).
3. Add User Story 2 → child/grade + switch-kid works → validate → demo.
4. Add User Story 3 → Documentation/Blog links work from anywhere → validate → demo.
5. Add User Story 4 → language flag persists → validate → demo.
6. Polish (Phase 7) → narrow-screen usability, edge cases, full validation, blog write-up.

### Parallel Team Strategy

With multiple developers, after Phase 2 is merged:
- Developer A: User Story 1 (Phase 3).
- Developer B: User Story 3 (Phase 5) — smallest, least file overlap.
- Developer C: User Story 4 (Phase 6) — fully independent logic.
- User Story 2 (Phase 4) benefits from going after US1 lands, since it also touches `App.tsx`'s
  `HomePage` guard (T028) which is easiest to reason about once US1's header removal (T018) is
  already in.

---

## Notes

- [P] tasks = different files, no dependencies.
- [Story] label maps task to specific user story for traceability.
- `AppNav.tsx` and `AppNav.css` are the one shared file every story phase edits — sequence story
  phases to avoid clobbering each other's sections if working solo.
- Constitution's three-repo workflow (`specs` → `app` → `blog`) means this tasks.md only covers the
  `app` repo; T042 is the reminder that the `blog` write-up (already covered by
  `specs/CLAUDE.md`'s "Feature completion checklist") still has to happen before the feature is
  considered done.
- Commit after each task or logical group; stop at any checkpoint to validate a story
  independently.
