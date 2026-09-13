# Data Model: V1 App Shell (Practice Loop Integration)

This feature introduces no new business entities — it re-uses every type already exported by the
five dependency packages. What's new is data content and UI-local state.

## New content: the one V1 `Competency` (`apps/web/src/curriculum.ts`)

| Field | Value |
|---|---|
| `id` | `"math.addition.mental"` |
| `nameKey` | `"competency.math.addition.mental.name"` |
| `descriptionKey` | `"competency.math.addition.mental.description"` |
| `subjectId` | `"mathematics"` |
| `level` | `1` |
| `tierCount` | `5` |
| `prerequisiteIds` | `[]` |

Plus one `Subject`: `{ id: "mathematics", nameKey: "subject.mathematics.name" }`. Both are the
exact values `apps/web/src/App.tsx`'s current placeholder already uses — this feature relocates
them to `curriculum.ts` as the real, loadable content rather than an inline deploy-pipeline demo.

## UI-local state (not persisted, rebuilt on every load)

### `ProfilesUiState` (`useProfiles` hook)

| Field | Type | Notes |
|---|---|---|
| `children` | `ChildProfile[]` | Mirrors `listChildProfiles(window.localStorage)`. |
| `activeChildId` | `string \| null` | Mirrors `getActiveChildId(window.localStorage)`. |

### `SessionUiState` (`PracticeSession` component)

| Field | Type | Notes |
|---|---|---|
| `session` | `AdditionSession` | From `createSession(tier, seed)`, created once when the session starts. |
| `currentIndex` | `number` | `0..9`, which of the 10 questions is on screen. |
| `feedback` | `{ correct: boolean; correctSum: number } \| null` | `null` while waiting for an answer; set immediately after submission, cleared on advancing to the next question. |
| `answeredCount` | `number` | How many of the 10 have been answered so far — drives the abandoned-session edge case (nothing special needs to happen; whatever was answered already has its signal persisted). |

## Persisted data this feature writes (via the new storage helper)

| Key | Value | Written by |
|---|---|---|
| `childStorageKey(childId, "mastery-signals")` | JSON-encoded `MasterySignal[]` | `appendMasterySignal`, once per answered question, immediately (research.md #1) |

`childStorageKey` and the `learncoreskills.profiles` key it's built alongside are both owned by
`@learncoreskills/profiles` (spec 006) — this feature only calls that package's exported function
to derive the key string, never constructs the namespace prefix itself.

## Relationships

- `useMastery(childId)` = `computeCompetencyMastery(readMasterySignals(childId), mentalAdditionCompetency)`
  from `@learncoreskills/mastery-engine`, re-run after every `appendMasterySignal` call so the
  displayed percentage (FR-008) is always current.
- `PracticeSession` is driven by `pluginRegistry.getPlugin("mental-addition")` (from
  `@learncoreskills/plugin-engine`'s `createRegistry`, built once in `registry.ts`), never by
  importing `@learncoreskills/mental-addition` functions directly in the component — this is what
  keeps the session-runner ignorant of which specific plugin it's running (Constitution Principle
  V), so a second exercise plugin later needs no change to `PracticeSession`.
