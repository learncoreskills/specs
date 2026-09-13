# Data Model: Accounts, Multiple Children & Privacy (V1 slice)

## ChildProfile

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Generated via `crypto.randomUUID()` at creation. Stable, permanent. |
| `alias` | `string` | Required, non-empty (trimmed). A nickname is fine — not necessarily the child's real name (spec's V1 Scope note). No other field exists on this type for V1 (country/age band are FR-003, Phase 3, out of scope here). |
| `createdAt` | `number` | Unix epoch milliseconds, set via `Date.now()` at creation. |

## ProfilesState (persisted as one JSON blob under one storage key)

| Field | Type | Notes |
|---|---|---|
| `children` | `ChildProfile[]` | Every child profile on this device, in creation order. |
| `activeChildId` | `string \| null` | The currently-selected profile. `null` only when `children` is empty. The first child created automatically becomes active (there is otherwise no "switcher" state to default to). |

No separate `ParentProfile` entity in V1 (research.md #2) — the device itself is the implicit
parent profile; `ProfilesState` is the entire persisted model.

## KeyValueStore (the storage seam, not a domain entity)

| Member | Type | Notes |
|---|---|---|
| `getItem(key)` | `(key: string) => string \| null` | Matches `Storage.getItem` (DOM `localStorage`/`sessionStorage`). |
| `setItem(key, value)` | `(key: string, value: string) => void` | Matches `Storage.setItem`. |

`window.localStorage` satisfies this interface directly; tests use an in-memory double.

## Validation / Behavior Rules

| Rule | Source |
|---|---|
| `createChildProfile` throws if `alias.trim()` is empty | V1 Scope: "an alias... is required at creation for V1" |
| `createChildProfile` never checks payment/subscription state — no such check exists | AS-1, Constitution Principle VIII |
| The first child ever created on a device automatically becomes `activeChildId` | No prior "active" state to preserve when the list was empty |
| `switchActiveChild` throws if given an id not present in `children` | Prevents pointing "active" at a non-existent/deleted profile |
| Each child's data-isolation key is derived via `childStorageKey(childId, key)`, never by string-concatenating an id inline elsewhere | AS-2 ("each child's progress remains fully separate"); research.md #4 |

## Relationships

- `ProfilesState.activeChildId` → one entry in `ProfilesState.children` (or `null`).
- `childStorageKey(childId, "mastery-signals")` is the key `apps/web` is expected to store that
  child's `MasterySignal[]` log (`003-mastery-engine`, `004-exercise-plugin-engine`) under — this
  package does not read/write that log itself (research.md #4).
