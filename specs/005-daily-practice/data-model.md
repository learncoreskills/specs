# Phase 1 Data Model: Daily Practice

## Entities

### DailySessionBlock

One 10-question, single-grade block — directly reuses the session unit already defined by
`specs/002-mental-addition-exercise/spec.md` FR-003.

| Field | Type | Notes |
|---|---|---|
| `competencyId` | `string` | References a `Competency.id` (`@learncoreskills/competency-model`). Always the competency `generateDailySession` was called with. |
| `grade` | `number` | `1..competency.gradeCount`. Never outside this range (Decision 4, research.md). |
| `questionCount` | `10` | Fixed literal — matches the existing single-grade session unit unchanged. Not configurable in V1. |

### DailySession

| Field | Type | Notes |
|---|---|---|
| `blocks` | `DailySessionBlock[]` | Always exactly **5** entries (50 questions total) — SC-001. Not persisted (FR-005); a fresh value is produced on every call. |

No `id`, `date`, or `childId` field on `DailySession` itself — per FR-005 this package has no
notion of "today" or "which child." The caller (a future UI-wiring feature) is responsible for
keying any per-day, per-child use of the result by the local calendar date and child id; this
package only transforms one `CompetencyMastery` snapshot into one `DailySession`.

## Derived values (not stored, computed inside `generateDailySession`)

- **`currentGrade`** — `options.forcedGrade` if supplied (FR-006), otherwise derived per research.md
  Decision 2. Not part of the returned shape; used internally to pick block grades.
- **Swing-block grades** — see research.md Decisions 3-4. Apply identically whether `currentGrade`
  came from an override or from derivation — the override only changes *which* grade is "current,"
  never how the swing blocks are picked around it.

## Relationships to existing entities (consumed, not redefined)

- **`CompetencyMastery` / `GradeMastery`** (`@learncoreskills/mastery-engine`) — input only, read
  via existing fields (`grades[i].percentage`, `grades[i].mastered`); never mutated, never
  re-exported. `gradeCount` is read as `mastery.grades.length` — `CompetencyMastery.grades` always
  has one entry per `1..gradeCount`, per `003`'s own contract — so no `Competency` object is
  needed at all: `competencyId` is passed as a plain `string` (this package has no dependency on
  `@learncoreskills/competency-model`).

## Validation rules

- `generateDailySession` MUST throw (or otherwise reject) if `mastery.grades.length === 0` —
  there is no grade to anchor `currentGrade` on. (A competency with `gradeCount >= 1` per
  `competency-model`'s own validation should never actually produce this, so this is a defensive
  invariant, not a normal-path behavior.)
- MUST throw if `options.forcedGrade` is supplied and outside `1..mastery.grades.length` (FR-006).
- Every returned block's `grade` MUST satisfy `1 <= grade <= mastery.grades.length`.
- `blocks.length` MUST always equal `5`; `blocks.reduce((n, b) => n + b.questionCount, 0)` MUST
  always equal `50`.

## State transitions

None — `DailySession` is a pure, immutable computed value with no lifecycle of its own (FR-005).
