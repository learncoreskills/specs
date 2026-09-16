# Phase 1 Data Model: Persistent Navigation Menu

## New entity: Language Preference

Defined in the new `@learncoreskills/preferences` core package
(`app/packages/core/preferences/src/types.ts`).

```ts
export type Language = "en" | "fr";

export interface PreferencesState {
  language: Language;
}

/** The subset of the DOM Storage API this package needs — same shape as @learncoreskills/profiles'
 *  KeyValueStore, so window.localStorage satisfies it as-is and tests can inject a fake. */
export interface KeyValueStore {
  getItem(key: string): string | null;
  setItem(key: string, value: string): void;
}
```

**Storage key**: `learncoreskills.preferences` (single global key, JSON-encoded `PreferencesState`).

**Default**: `{ language: "en" }` when the key is absent — read functions never return `null`/
`undefined` for `language`; absence of stored data means "English," not "unset," matching FR-011
("English selected by default when no preference has been set before").

**Fields**:

| Field      | Type                | Required | Notes |
|------------|---------------------|----------|-------|
| `language` | `"en" \| "fr"`      | yes      | Only two values in scope per spec Assumptions; adding a third language later is a future feature, not handled by an open string type here. |

**Validation rules**: `setLanguagePreference` accepts only `"en" \| "fr"` at the type level (no
runtime validation needed beyond what TypeScript enforces at call sites — this mirrors
`setChildGrade`'s existing convention of trusting the typed parameter, no defensive runtime checks
for values a caller can't produce through the UI).

**State transitions**: None beyond "set" — no derived states, no expiry, no relationship to any
other entity. Changing it has no side effect on any other stored data (FR-013: must not translate
or change other visible text).

**Relationships**: None. Explicitly not keyed by or associated with `ChildProfile`/`activeChildId`
— a single value for the whole app, independent of which child is active or how many children
exist (spec Key Entities: "Not tied to a specific child profile").

## Extended usage (no schema change): Active Child Reference

Already fully modeled by the existing `@learncoreskills/profiles` package
(`app/packages/core/profiles/src/types.ts`) — this feature adds no new fields to `ChildProfile` or
`ProfilesState`. Restated here only to record where `AppNav` reads/writes it from, per FR-004/
FR-006/FR-008/FR-009:

```ts
export interface ChildProfile {
  id: string;
  alias: string;
  createdAt: number;
  currentGrade?: "P" | 1 | 2 | 3 | 4 | 5 | null;
}

export interface ProfilesState {
  children: ChildProfile[];
  activeChildId: string | null;
}
```

`AppNav` consumes this via the existing `useProfiles()` hook
(`app/apps/web/src/hooks/useProfiles.ts`), the same hook `HomePage`, `SubjectPracticePage`, and
`ParentArea` already call — no new hook, no new Context, no new storage key for this entity.

**Display mapping** (FR-004, reusing the existing `formatGrade` convention from
`ProfileManager.tsx`): grade `null`/`undefined` → "No grade set", `"P"` → `"P"`, `1`-`5` →
`"G1"`-`"G5"`.

**No-active-child state** (FR-005, Acceptance Scenario 5): when `activeChildId === null`, `AppNav`
renders an "Add or choose a child" invitation instead of a name/grade pair — no new type needed,
this is a rendering branch on the existing `activeChildId: string | null` field already being
`null`.

## UI-only state (not persisted): Nav view state

Local component state inside `AppNav`/`SwitchKidPanel`, not written to storage, not a "data model"
entity in the persistence sense but documented here since it's the third piece of state the nav
manages:

- `isSwitchKidOpen: boolean` — whether the switch-kid panel/popover is currently shown.
- Narrow-screen secondary-control collapse — handled by the native `<details>` element's own
  built-in open/closed state (research.md item 6), not app state at all.
