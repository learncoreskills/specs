# Data Model: Mastery Engine

## GradeMastery

| Field | Type | Notes |
|---|---|---|
| `competencyId` | `string` | Echoes the input. |
| `grade` | `number` | Echoes the input. |
| `percentage` | `number \| "not-started"` | `"not-started"` when fewer than 5 attempts are considered (AS-1); otherwise accuracy over the considered attempts, `0..100`. |
| `attemptsConsidered` | `number` | `min(10, total attempts at this competency+grade)` — `0..10`. |
| `mastered` | `boolean` | `true` iff `percentage` is a number `>= 90` (FR-009). Always `false` when `percentage === "not-started"`. |

## CompetencyMastery

| Field | Type | Notes |
|---|---|---|
| `competencyId` | `string` | Echoes the input `Competency.id`. |
| `percentage` | `number` | Average of every grade's `GradeMastery.percentage` (`1..competency.gradeCount`), with `"not-started"` grades counted as `0` in the average (FR-008) — always a number, `0..100`, never `"not-started"` itself (a competency's overall mastery is 0% when nothing has been attempted, per the spec's zero-attempts edge case, not undefined). |
| `grades` | `GradeMastery[]` | Length `competency.gradeCount`, one entry per grade `1..gradeCount`, in grade order — this is the FR-006 "shape suitable for a radar/spider-chart visualization" (one value per grade here; one value per competency when an array of `CompetencyMastery` is assembled by the caller across all competencies). |

## Validation / Computation Rules

| Rule | Source |
|---|---|
| A grade's considered attempts = the most recent `min(10, total)` signals matching `{ competencyId, grade }`, ordered by `timestamp` ascending before taking the tail (research.md #2) | Edge case: "more than 10 attempts... only the most recent 10 are used" |
| `attemptsConsidered < 5` → `percentage: "not-started"`, `mastered: false` | AS-1 |
| `attemptsConsidered >= 5` → `percentage = (correctCount / attemptsConsidered) * 100` | FR-007 |
| `mastered = typeof percentage === "number" && percentage >= 90` | FR-009 |
| `CompetencyMastery.percentage` = average over all `competency.gradeCount` grades, unattempted (`"not-started"`) grades contribute `0` | FR-008, AS-3 |
| Zero attempts at all for a competency → every `GradeMastery` is `"not-started"`, `CompetencyMastery.percentage === 0` | Edge case: "zero recorded attempts... overall competency mastery is 0%, not undefined/null" |
| No decay/forgetting applied — every call recomputes fresh from the given signal array, no stored/mutated state anywhere in this package | FR-010, FR-004 |

## Relationships

- Input: `MasterySignal[]` (`@learncoreskills/plugin-engine`, spec 004) — the only data source
  (FR-004). This package never reads from any store directly.
- Input: `Competency` (`@learncoreskills/competency-model`, spec 001) — provides `id` and
  `gradeCount` for `computeCompetencyMastery` (research.md #3).
- Output: `CompetencyMastery[]` (assembled by the caller, one `computeCompetencyMastery` call per
  competency) is what `rankWeakestCompetencies` sorts — feeds `005-daily-practice`'s
  recommendation logic (FR-003, out of scope here beyond producing a rankable list).
