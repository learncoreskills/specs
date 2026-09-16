# Contract: `AppNav` component

This feature has no external/network API — its "contract" is the shared React component's props
interface and the core-package functions it depends on. This file documents that interface so
implementation and tests agree on the same shape.

## `AppNav` props

```ts
export interface AppNavProps {
  /** Which visual skin to render — derived from the current route by the caller (App.tsx),
   *  not chosen by AppNav itself, so AppNav stays a pure presentational/orchestration component. */
  skin: "playful" | "professional";
}
```

`AppNav` takes no other props — it independently calls `useLocation()` (for the active-page
indicator), `useProfiles()` (for active child/grade/switch/create), and `useLanguagePreference()`
(for the flag control), the same way every other page-level component already independently calls
`useProfiles()` today.

## Rendered structure (contract for tests to assert against)

- A `<nav>` (or `<header>` containing a `<nav>`) with a stable `aria-label`, e.g.
  `aria-label="App navigation"`, fixed/sticky-positioned via `AppNav.css`.
- **Current page indicator**: visible text matching one of "Home", the active subject's label
  (from `subjectLabels`), "Documentation", "Blog", "Parent Area" — FR-002.
- **Documentation link**: `<Link to="/docs">Documentation</Link>` — FR-003.
- **Blog link**: `<Link to="/blog">Blog</Link>` — FR-003.
- **Child/grade area**:
  - When `activeChildId !== null`: renders the active child's `alias` and formatted grade
    (`formatGrade` convention from `data-model.md`) — FR-004.
  - When `activeChildId === null`: renders an invitation (e.g. "Add or choose a child") instead —
    FR-005.
- **Switch kid control**: a button/trigger that opens `SwitchKidPanel` — FR-006.
- **Language flag control**: renders 🇬🇧/🇫🇷 (or equivalent), current selection visually
  distinguished, clicking the other option calls `setLanguagePreference` — FR-011/FR-012.
- On narrow viewports, controls beyond the current-page indicator are reachable via the `<details>`
  disclosure (research.md item 6) — FR-015.

## `SwitchKidPanel` props

```ts
export interface SwitchKidPanelProps {
  profiles: ChildProfile[];        // from useProfiles()
  activeChildId: string | null;    // from useProfiles()
  onCreate: (alias: string, grade?: "P" | 1 | 2 | 3 | 4 | 5) => void;  // useProfiles().createProfile
  onSwitch: (childId: string) => void;                                  // useProfiles().switchProfile
  onClose: () => void;             // dismiss the panel after a successful switch/create
}
```

Same field/validation contract as `ProfileManager`'s existing create form (alias required
non-empty, grade optional `<select>` of `"P" | 1-5`) — FR-007. Choosing an existing child calls
`onSwitch` then `onClose`; creating a child calls `onCreate` then `onClose` — FR-008/FR-009.

## `useLanguagePreference` hook contract

```ts
export interface UseLanguagePreferenceResult {
  language: "en" | "fr";
  setLanguage: (language: "en" | "fr") => void;
}

export function useLanguagePreference(): UseLanguagePreferenceResult;
```

Wraps `@learncoreskills/preferences`' `getLanguagePreference`/`setLanguagePreference` against
`window.localStorage`, same pattern as `useProfiles()` wraps `@learncoreskills/profiles`. Defaults
to `"en"` on first read (no stored key) — FR-011. `setLanguage` persists immediately and updates
local state synchronously so `AppNav` re-renders with the new flag — FR-012. Never touches any
other localStorage key or triggers any text-rendering change elsewhere — FR-013.

## `@learncoreskills/preferences` package contract

```ts
export function getLanguagePreference(store: KeyValueStore): Language;   // defaults to "en"
export function setLanguagePreference(store: KeyValueStore, language: Language): void;
```

Pure functions, no side effects beyond the passed-in `store` — same testability contract as
`@learncoreskills/profiles`' `getActiveChildId`/`switchActiveChild` (constructor-injected fake
store in unit tests, no `localStorage` mocking needed).

## Routes affected (no new routes, no route contract changes)

| Path              | Skin           | Notes |
|-------------------|----------------|-------|
| `/`                | playful        | `AppNav` replaces `HomePage`'s inline `<header class="app-header">` |
| `/subjects/:id`    | playful        | `AppNav` replaces `SubjectPracticePage`'s inline `<header class="app-header">` |
| `/docs`, `/docs/:id` | professional | `AppNav` replaces `DocsLayout`'s inline `<nav class="docs-nav">` |
| `/blog`, `/blog/:id` | professional | `AppNav` replaces `DocsLayout`'s inline `<nav class="docs-nav">` (shared with docs) |
| `/parent`          | professional   | `AppNav` replaces `ParentArea`'s inline `<nav class="docs-nav">` copy |

No route paths, params, or redirect behavior (e.g. `SubjectPracticePage`'s no-active-child/unknown-
subject `<Navigate to="/" replace />`) change as part of this feature.
