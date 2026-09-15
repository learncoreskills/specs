# Data Model: Exercise Plugin Engine

## Question (plugin-owned, opaque)

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | The only field the engine relies on. Plugins extend this interface with their own fields (e.g. operands, correct answer) — those extra fields are invisible to this package. |

## PrintableQuestion (plugin-owned, opaque)

| Field | Type | Notes |
|---|---|---|
| `questionId` | `string` | Links back to the `Question.id` it was derived from. Full printable shape/layout is `007-printable-worksheets`' concern — out of scope here. |

## MasterySignal (FR-005 — the one shape every plugin's session output conforms to)

| Field | Type | Notes |
|---|---|---|
| `competencyId` | `string` | Must reference a `Competency.id` from `001-competency-model`. |
| `grade` | `number` | Integer, `1..competency.gradeCount` — the grade the question was generated at. |
| `correct` | `boolean` | Result of `validateAnswer`. |
| `timeMs` | `number` | Time taken to answer, non-negative integer. |
| `timestamp` | `number` | Unix epoch milliseconds when the signal was recorded. |
| `questionId` | `string` | The `Question.id` this signal is about. |

This package defines the shape only — assembling and persisting a `MasterySignal` during a live
practice session is out of scope (the app shell / `003-mastery-engine` consume it).

## Plugin

| Field | Type | Notes |
|---|---|---|
| `id` | `string` | Unique across the registry (validated — `duplicate-plugin-id`). |
| `competencyIds` | `string[]` | Every id must exist in the `Competency[]` passed to registry validation (`unknown-competency-reference` otherwise). |
| `generateQuestion` | `(grade: number, seed: number) => TQuestion` | MUST be deterministic: same `(grade, seed)` → deep-equal `TQuestion` (FR-003). MUST reject/throw for a grade outside the trained competency's `1..gradeCount` range (FR-002) — use the exported `isValidGrade` guard. |
| `validateAnswer` | `(question: TQuestion, answer: TAnswer) => { correct: boolean }` | MUST be deterministic: same `(question, answer)` → same `correct` (FR-003). |
| `toPrintable` | `(question: TQuestion) => PrintableQuestion` (optional) | FR-006 — not required. |

`Plugin<TQuestion extends Question = Question, TAnswer = unknown>` — generic so each plugin can
type its own question/answer shapes while still satisfying the shared interface structurally.

## PluginRegistry (constructed, not a plain data entity)

| Member | Type | Notes |
|---|---|---|
| `getPlugin(id)` | `(id: string) => Plugin \| undefined` | Never throws on a missing id. |
| `getPluginsForCompetency(competencyId)` | `(competencyId: string) => Plugin[]` | Every plugin whose `competencyIds` includes the given id; `[]` if none. |
| `all()` | `() => Plugin[]` | Every registered plugin, in the order passed to `createRegistry`. |

## Validation Rules (`validatePluginRegistry`)

| Rule | Error kind | Trigger |
|---|---|---|
| Unique plugin id | `duplicate-plugin-id` | Two or more plugins share the same `id` (edge case 1). |
| Known competency reference | `unknown-competency-reference` | A plugin's `competencyIds` entry has no matching `Competency.id` in the given set (edge case 3). |

`ValidationResult` shape mirrors `001-competency-model`:
```ts
export interface ValidationResult {
  valid: boolean;
  errors: PluginRegistryError[];
}
export type PluginRegistryError =
  | { kind: "duplicate-plugin-id"; id: string }
  | { kind: "unknown-competency-reference"; pluginId: string; competencyId: string };
```

## Relationships

- `Plugin.competencyIds[*]` → `Competency.id` (`001-competency-model`), validated at registry
  construction time, never enforced as a runtime gate beyond that validation (no prerequisite
  gating here — that concern belongs entirely to `001`, and this package doesn't duplicate it).
- `MasterySignal.competencyId`/`.grade` → same `Competency` the originating plugin trains, at the
  grade `generateQuestion` was called with.
- `MasterySignal` → consumed by `003-mastery-engine` (out of scope here beyond shape).
