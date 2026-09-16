# Contract: `@learncoreskills/mastery-engine` public surface changes

This is an internal-package contract (no network/API boundary — this project has no backend,
per Constitution Principle IV). It documents the exported function/constant signatures that
`apps/web` and other consumers depend on, so the replacement described in research.md §1 and §3
is a drop-in change for every existing call site.

## Changed exports

### `grade-mastery.ts`

**Before**:
```ts
export const MASTERY_THRESHOLD = 90;
// internal: MIN_ATTEMPTS_FOR_PERCENTAGE = 5; MAX_ATTEMPTS_CONSIDERED = 50
export function computeGradeMastery(
  signals: MasterySignal[],
  competencyId: string,
  grade: number
): GradeMastery;
```

**After**:
```ts
export const MASTERY_THRESHOLD = 80;              // provisional, FR-012
export const FAST_PASS_ATTEMPTS = 20;             // provisional, FR-012
export const ROLLING_WINDOW = 50;                 // provisional, FR-012 (was MAX_ATTEMPTS_CONSIDERED)
export function computeGradeMastery(
  signals: MasterySignal[],
  competencyId: string,
  grade: number
): GradeMastery;   // same signature and return shape — internal rule only
```

`GradeMastery`'s shape (`{ competencyId; grade; percentage: number | "not-started"; attemptsConsidered; mastered }`)
is unchanged — this is a behavior contract change (which percentage/mastered value comes out),
not a type/shape change. Every consumer listed in research.md §1 keeps compiling and needs no
call-site edits.

**Compatibility note**: `MIN_ATTEMPTS_FOR_PERCENTAGE` and `MAX_ATTEMPTS_CONSIDERED` were internal
(not exported from `index.ts`) — removing/renaming them is not a breaking change to consumers
outside this package. Confirm via `grep -r "MIN_ATTEMPTS_FOR_PERCENTAGE\|MAX_ATTEMPTS_CONSIDERED" apps/` before deleting.

### `topic-grade.ts`

**Unchanged**:
```ts
export const WEAK_THRESHOLD = 50;
export function deriveTopicGrade(
  signals: MasterySignal[],
  competency: Competency,
  schoolGradeFloor: number
): number;
```
Grade-up branch now reflects the new `MASTERY_THRESHOLD`/`mastered` value transitively through
`computeGradeMastery`; no signature change.

## New exports

### `competency-score.ts` (new file)

```ts
export type CompetencyGradeScore =
  | { status: "not-evaluable" }
  | { status: "evaluable"; score: number; attemptsConsidered: number };

export function computeCompetencyGradeScore(
  signals: MasterySignal[],
  competency: Competency,
  grade: number,
  allCompetencies: Competency[]   // for resolving kind:"competency" scoreInputs recursively
): CompetencyGradeScore;
```

Consumed internally by `computeGradeMastery` (research.md §3) and exposed for the syllabus view
and any future direct consumer that needs the raw score rather than just Passed/Not-yet.

### `competency-model` — `types.ts`

```ts
export interface CompetencyScoreInput {
  kind: "activity" | "competency";
  id: string;
  weight?: number;
}

// Competency gains one new optional field:
export interface Competency {
  // ...all existing fields unchanged
  scoreInputs?: CompetencyScoreInput[];
}
```

Additive, optional field — no existing `Competency` literal in `curriculum.ts` requires changes
to keep compiling; only competencies that should participate in the new scoring need it
populated (though FR-006 implies all Mathematics competencies should eventually get one, so
`curriculum.ts` is expected to populate this for every competency as part of this feature's
implementation work, not left for a later feature).

## UI-facing contract: `SubjectPracticePage` screen state

```ts
type Screen =
  | { name: "picker" }
  | { name: "syllabus"; grade: "P" | 1 | 2 | 3 | 4 | 5 }   // NEW
  | { name: "session"; selections: PracticeSessionSelection[] };
```

Clicking a competency in the `"syllabus"` screen constructs `PracticeSessionSelection[]` using
the syllabus's currently-browsed `grade` (not `deriveTopicGrade`) and transitions directly to
`"session"`, per FR-008/FR-009.
