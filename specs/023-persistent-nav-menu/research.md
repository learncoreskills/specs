# Phase 0 Research: Persistent Navigation Menu

## 1. Where should the shared nav mount?

**Decision**: Mount a single `<AppNav>` inside `App.tsx`, once, as a sibling above `<Routes>`
(inside `<BrowserRouter>`), not inside each route's element.

**Rationale**: `AppNav` needs `useLocation()` (or an equivalent route-derived "current page" signal)
which requires being inside `<BrowserRouter>` but does not require being inside a specific
`<Route>`'s element tree. Mounting once above `<Routes>` guarantees exactly one nav instance ever
exists (no risk of a route forgetting to render it — directly satisfying FR-001/FR-014/SC-003) and
avoids prop-drilling the current route into five separate route elements.

**Alternatives considered**:
- Wrap each `<Route element={...}>` in `<AppNav>{page}</AppNav>` (layout-per-route). Rejected:
  reintroduces exactly the per-page duplication this feature removes — a developer adding a new
  route in the future would need to remember to wrap it, silently reproducing the current bug.
- A React Router "layout route" (`<Route element={<AppNavLayout />}>` wrapping all children via
  `<Outlet/>`). Viable and arguably more idiomatic, but current routes are flat, non-nested
  `<Route>` declarations with heterogeneous elements (some wrapped in `DocsLayout`, some not) —
  restructuring all of them into a nested layout-route tree is a larger, riskier diff than adding
  one sibling component for no behavioral gain. Rejected in favor of the simpler mount.

## 2. How does `AppNav` know "which page is active"?

**Decision**: Derive the active-page label from `useLocation().pathname`, matched against a small
ordered lookup table (`/` → "Home", `/subjects/:id` → subject label via existing
`subjectLabels[subjectId]`, `/docs*` → "Documentation", `/blog*` → "Blog", `/parent` → "Parent
Area"), colocated in `AppNav.tsx`.

**Rationale**: The route table already exists in `App.tsx`; matching against `pathname` needs no
new global state and stays correct automatically as pages navigate (React Router re-renders
`AppNav` on every navigation since it shares the router context) — satisfies FR-002 and
Acceptance Scenario 2 (indicator updates on navigate) with no extra plumbing.

**Alternatives considered**: A React Context that each page explicitly sets ("I am now active").
Rejected: requires every current and future page to remember to call `setActivePage(...)`, the
exact "easy to forget" failure mode FR-014/SC-003 are trying to eliminate; pathname-matching is
derived, not manually kept in sync.

## 3. Where does the active-child / switch-kid logic live?

**Decision**: `AppNav` calls the existing `useProfiles()` hook directly (same hook `HomePage`,
`SubjectPracticePage`, and `ParentArea` already call) for `{ children, activeChildId,
createProfile, switchProfile }`. A new `SwitchKidPanel` component receives these as props and
renders the same fields/validation `ProfileManager` already renders (child list, "Switch to X",
add-child form with alias + grade `<select>`), opened from a "Switch kid" trigger in `AppNav`.

**Rationale**: `useProfiles()` is already a plain hook with no Context provider — every consumer
independently reads/writes the same `localStorage`-backed state, so having `AppNav` call it too is
consistent with the existing pattern (no new state-sharing mechanism needed) and keeps "the
existing switch-child behavior" (FR-008/FR-009) literally the same code path. `SwitchKidPanel`
reuses `ProfileManager`'s markup/logic shape rather than the component verbatim, because
`ProfileManager` is styled for the home page's full-width "card" layout while the nav needs a
compact popover/panel presentation — but the underlying `onCreate`/`onSwitch` calls and validation
stay identical, satisfying FR-007's "without duplicating that logic into a separate
implementation" by sharing the hook and its underlying `@learncoreskills/profiles` functions, not
by forking them.

**Alternatives considered**: Introduce a React Context/provider for active-child state now.
Rejected as out of scope — `useProfiles()` already works fine as a shared hook-per-consumer since
all consumers read the same `localStorage` key and `switchProfile`/`createProfile` write through
immediately; adding a Context would be a larger refactor than this feature needs. Revisit only if
a future feature needs cross-component state sync `useProfiles()` can't provide (none is needed
here: `AppNav` and the active page both independently call `useProfiles()` and both reflect the
same underlying storage).

## 4. Where does the "no active child" first-run flow move?

**Decision**: When `activeChildId === null`, `HomePage` keeps rendering `ProfileManager` inline
(unchanged) so a first-time user can still create their first child (per spec Edge Cases and FR-005
carve-out); `AppNav`'s child/grade area shows an "Add or choose a child" invitation that links/
scrolls to that same on-page `ProfileManager`, rather than duplicating the create-child form a
second time when there's no child yet. Once `activeChildId !== null`, `HomePage` stops rendering
`ProfileManager` inline (FR-010) and `AppNav`'s switch-kid control becomes the only place that flow
lives.

**Rationale**: Matches the spec's edge-case guidance precisely: "When no child is active yet, the
existing add-child experience is still reachable... so a first-time user can still create a first
profile" — the home page is that reachable place pre-first-child; the nav is that place
post-first-child. Avoids rendering two separate add-child forms simultaneously on first run.

**Alternatives considered**: Always drive add-child through `AppNav`'s `SwitchKidPanel`, even with
zero children, removing `ProfileManager` from `HomePage` entirely. Rejected: the spec's edge case
explicitly frames the zero-child state as continuing to use "the existing add-child experience"
(i.e., today's inline home-page form), only removing it once a child is active — removing it always
would go beyond FR-010's stated scope.

## 5. Two visual skins, one component

**Decision**: `AppNav` accepts a `skin: "playful" | "professional"` prop (or reads it from the
route match table built in research item 2, so callers don't pass it manually). "playful" pages
(`/`, `/subjects/:id`) render mascot emoji/rounded styling consistent with `App.css`; "professional"
pages (`/docs*`, `/blog*`, `/parent`) render the calmer `docs.css` tone. Shared structural CSS
(fixed positioning, flex layout, the narrow-screen `<details>` collapse) lives in a new
`AppNav.css`; skin-specific colors/fonts continue to come from the existing `App.css`/`docs.css`
files via conditional class names (e.g. `app-nav app-nav--playful` / `app-nav app-nav--professional`).

**Rationale**: Directly satisfies the spec Assumptions constraint ("the persistent menu's own
styling must be legible against both that tone... but this feature does not change the page
content's visual tone itself") and the Constitution's playful-vs-professional product constraint,
without introducing a third design system or a theming library.

**Alternatives considered**: One single neutral nav style used everywhere. Rejected: spec
Assumptions explicitly require legibility against both existing tones, implying the nav itself
should read as "belonging" to each context, not a jarring third style dropped onto both.

## 6. Narrow-screen collapse pattern

**Decision**: Reuse the existing native `<details>/<summary>` disclosure idiom (already used by
`GradePicker.tsx` for the activity list) to collapse secondary `AppNav` controls (switch-kid,
language flag, doc/blog links) behind a `<summary>` toggle below a max-width breakpoint, via CSS
only (`<details>` stays functional/accessible at all widths; CSS just changes visual layout).

**Rationale**: FR-015 requires every control to remain reachable on narrow screens, "even if some
are grouped behind a secondary control" — `<details>` is exactly that, is already an established
idiom in this codebase (no new interaction pattern/JS state to introduce or test from scratch), and
is accessible by default (keyboard/screen-reader operable without extra ARIA wiring).

**Alternatives considered**: A custom hamburger button with `useState`-driven open/close. Rejected:
would be the first bespoke nav-toggle component in the codebase where a zero-JS native element
already does the job and matches existing precedent.

## 7. Language preference storage

**Decision**: New `@learncoreskills/preferences` core package, mirroring
`@learncoreskills/profiles`' shape: a `KeyValueStore`-parameterized pure-function module
(`getLanguagePreference(store)`, `setLanguagePreference(store, language)`), single localStorage key
`learncoreskills.preferences`, JSON blob `{ language: "en" | "fr" }`, defaulting to `"en"` when the
key is absent. A small `useLanguagePreference()` hook in `apps/web/src/components/nav/` wraps it the
same way `useProfiles()` wraps `@learncoreskills/profiles`.

**Rationale**: This is the first app-wide (non-child-scoped) preference in the codebase (confirmed:
no existing settings/preferences utility). Mirroring the `profiles` package's already-proven,
tested, pure-function/`KeyValueStore` shape keeps the new package trivially unit-testable
(constructor-injected fake store, no `localStorage` mocking gymnastics) and consistent with the
one existing precedent for this kind of state, rather than inventing a new persistence idiom.
Keeping it a separate package (not bolted onto `profiles`) reflects that it is explicitly *not*
child-scoped — mixing the two would blur that distinction in the data model.

**Alternatives considered**:
- Store the language preference as a field on `ChildProfile` or in `ProfilesState`. Rejected: spec
  Key Entities explicitly states the preference is "Not tied to a specific child profile — a
  single app-wide preference"; storing it per-child or inside the profiles blob would contradict
  that and would also mean the preference resets when switching/deleting children, which FR-012
  ("persist that preference so it is still selected the next time the app is opened") forbids.
- Store it as a bare unprefixed `localStorage` key/value pair (no JSON envelope, no package).
  Rejected: inconsistent with the one existing precedent in this codebase and harder to extend if
  a future preference is added alongside language.

## 8. Removing duplicated headers without breaking existing tests

**Decision**: `App.test.tsx`, `SubjectPracticePage.test.tsx`, `DocsLayout.test.tsx`, and
`ParentArea.test.tsx` currently assert on the headers/nav markup being removed by this feature;
Phase 2 tasks must update these alongside the component changes (not leave them red), and add new
`AppNav.test.tsx` / `SwitchKidPanel.test.tsx` / `useLanguagePreference.test.ts` coverage for the
new shared component, following the existing `MemoryRouter`-wrapped, `getByRole`/`getByLabelText`
query conventions already used by `DocsLayout.test.tsx` and `ProfileManager.test.tsx`.

**Rationale**: Called out explicitly here (rather than left implicit) because this is the one place
where "replace duplicated headers" as stated in FR-014 has a concrete, non-obvious blast radius on
already-passing tests — worth flagging before implementation starts, not discovered mid-implementation.

**Alternatives considered**: None — this is a housekeeping note, not a design choice with
alternatives.
