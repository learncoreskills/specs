# Implementation Plan: Persistent Navigation Menu

**Branch**: `023-persistent-nav-menu` | **Date**: 2026-09-16 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/023-persistent-nav-menu/spec.md`

## Summary

Replace the four duplicated per-page headers (`HomePage`'s `.app-header`, `SubjectPracticePage`'s
`.app-header`, `DocsLayout`'s `.docs-nav`, and `ParentArea`'s inline `.docs-nav` copy) with one
shared `AppNav` component, fixed-position and rendered on every route, that shows the active page,
the active child's name/grade with a switch-kid control (reusing `ProfileManager`'s existing
create/switch logic rather than duplicating it), Documentation/Blog links, and a language-flag
preference control backed by a new small app-wide preferences store. `AppNav` renders in either a
"playful" or "professional" visual skin depending on which page hosts it, per an explicit prop —
no new visual system, no page-content restyling.

## Technical Context

**Language/Version**: TypeScript 7.0.2, React 19.3.0

**Primary Dependencies**: react-router-dom 7.1.1 (`useLocation` for active-route detection),
existing `@learncoreskills/profiles` package (child list/active child/switch/create), no new
runtime dependency

**Storage**: Browser `localStorage`, via a new `@learncoreskills/preferences` core package
following `@learncoreskills/profiles`' `KeyValueStore`-parameterized pure-function pattern; a new
single key (e.g. `learncoreskills.preferences`) for the app-wide, non-child-scoped language
preference

**Testing**: Vitest 5 + `@testing-library/react` 16 + `@testing-library/user-event` 14, colocated
`*.test.ts(x)` files, `MemoryRouter` for isolated component tests, `window.localStorage.clear()` in
`beforeEach` for any test touching persisted state — same conventions as
`ProfileManager.test.tsx` / `DocsLayout.test.tsx`

**Target Platform**: Responsive web app/PWA (phone, tablet, desktop), client-side only

**Project Type**: Web application — npm-workspaces monorepo, single `apps/web` frontend, no
backend (existing structure, unchanged by this feature)

**Performance Goals**: No new goals beyond existing app norms — `AppNav` is a lightweight,
always-mounted component; no additional network calls (all data is already-local state)

**Constraints**: Fixed/sticky positioning must not obscure page content on any existing page; must
remain usable (all controls reachable) on narrow screens per FR-015; must not introduce a second,
parallel state mechanism for active child (reuses `useProfiles`, does not fork it)

**Scale/Scope**: 5 existing route groups (home, subject practice pages, docs, blog, parent area)
converge on 1 shared component; 1 new core package; ~4-6 new/modified React components in
`apps/web/src`

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **VII. Multilingual and Multi-Subject by Design**: PASS. The language flag stores a preference
  value only; it does not translate UI text (explicitly out of scope per spec Assumptions), so it
  does not violate the "no hardcoded strings baked into the data model" intent — it's additive
  groundwork consistent with this principle, not a shortcut around it.
- **IV. Local-First Privacy**: PASS. The new preference is a single non-personal string stored in
  `localStorage`, no network/account dependency introduced, consistent with the existing
  `profiles` package's storage model.
- **Product Constraints (playful vs. professional visual split)**: PASS, with an explicit design
  requirement: `AppNav` must render two visual skins (playful for home/subject pages, professional
  for docs/blog/parent) rather than forcing one visual language onto both audiences — addressed
  directly in Phase 1 design below, not deferred.
- **Development Workflow (three-repo sequence)**: This plan covers the `specs` step only, per
  `CLAUDE.md`; the `app` implementation and `blog` write-up are separate, later steps not
  performed by `/speckit-plan`.
- No other principle (I, II, III, V, VI, VIII) is implicated — this feature touches navigation/UI
  composition only, not exercises, mastery, or plugin content.

No violations requiring Complexity Tracking.

## Project Structure

### Documentation (this feature)

```text
specs/023-persistent-nav-menu/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `app` repo — implementation happens there, not in `specs`)

```text
app/
├── packages/core/
│   ├── profiles/                    # existing — active child, unchanged by this feature
│   └── preferences/                 # NEW — app-wide, non-child-scoped preferences (language)
│       └── src/
│           ├── types.ts             # LanguagePreference, PreferencesState, KeyValueStore
│           ├── preferences.ts       # getLanguagePreference / setLanguagePreference
│           └── index.ts
└── apps/web/src/
    ├── App.tsx                      # MODIFIED — mounts <AppNav> once, outside <Routes> content;
    │                                 #   HomePage's inline <header class="app-header"> removed
    ├── components/
    │   ├── SubjectPracticePage.tsx  # MODIFIED — inline <header class="app-header"> removed
    │   ├── docs/DocsLayout.tsx      # MODIFIED — inline <nav class="docs-nav"> removed
    │   ├── parent/ParentArea.tsx    # MODIFIED — inline <nav class="docs-nav"> removed
    │   ├── ProfileManager.tsx       # UNCHANGED — still used on first-run (no active child) path
    │   └── nav/                     # NEW
    │       ├── AppNav.tsx           # shared persistent menu, skin prop: "playful" | "professional"
    │       ├── AppNav.css           # fixed-position layout shared by both skins
    │       ├── SwitchKidPanel.tsx   # wraps existing ProfileManager create/switch logic
    │       ├── LanguageFlagControl.tsx
    │       └── useLanguagePreference.ts
    └── hooks/
        └── useProfiles.ts           # UNCHANGED — AppNav consumes this existing hook directly
```

**Structure Decision**: Existing single-frontend (`apps/web`) + core-packages monorepo layout is
reused as-is. This feature adds one new core package (`packages/core/preferences`, mirroring
`packages/core/profiles`'s pure-function-over-`KeyValueStore` shape) and one new component
directory (`apps/web/src/components/nav/`) rather than growing any existing file into a grab-bag.
No new app, no new workspace root, no routing library change.

## Complexity Tracking

*No violations — table omitted.*
