# Package Contract: `packages/core/profiles` (V1 slice)

This package has no network/process boundary — its "contract" is the TypeScript surface exported
from `src/index.ts`, consumed by `apps/web` (profile switcher UI, a later feature) and its own
test suite. Scope: User Story 1 / FR-001-002 only (see spec.md's V1 Scope section) — no
country/age-band fields, no export/import, no deletion (all Phase 3).

## Types

```ts
export interface ChildProfile {
  id: string;
  alias: string;
  createdAt: number;
}

export interface ProfilesState {
  children: ChildProfile[];
  activeChildId: string | null;
}

export interface KeyValueStore {
  getItem(key: string): string | null;
  setItem(key: string, value: string): void;
}
```

## Functions

```ts
/**
 * Creates a new child profile with the given alias (required, non-empty) and persists it.
 * The first child ever created automatically becomes the active profile. Throws if alias is
 * empty/whitespace-only. No payment/upgrade check of any kind (Constitution Principle VIII).
 */
export function createChildProfile(store: KeyValueStore, alias: string): ChildProfile;

/** Returns every child profile on this device, in creation order. */
export function listChildProfiles(store: KeyValueStore): ChildProfile[];

/** Returns the currently-active child's id, or null if no profile exists yet. */
export function getActiveChildId(store: KeyValueStore): string | null;

/** Switches the active profile. Throws if childId does not match an existing profile. */
export function switchActiveChild(store: KeyValueStore, childId: string): void;

/**
 * Derives the storage key a given child's data (e.g. their mastery-signal log) should be stored
 * under — the isolation mechanism behind AS-2 ("each child's progress remains fully separate").
 * Pure string function; this package does not itself read/write data under the returned key.
 */
export function childStorageKey(childId: string, key: string): string;
```

## Consumer guarantees

- **No network I/O, ever.** Every function only reads/writes through the given `KeyValueStore`
  (FR-001, Constitution Principle IV).
- **No payment gating.** `createChildProfile` has no subscription/plan check anywhere in its
  implementation — additional children are free by the absence of such a check, not by a bypassed
  one (AS-1).
- **`window.localStorage` is a valid `KeyValueStore` as-is** — no adapter needed in `apps/web`.
- **This package does not persist mastery signals, exercise sessions, or any other per-child
  progress data.** It only persists the profile list itself and hands out the namespaced key
  (`childStorageKey`) other packages/the app should store that data under.
