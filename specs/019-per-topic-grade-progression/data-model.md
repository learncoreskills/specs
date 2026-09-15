# Phase 1 Data Model: Automatic Per-Topic Grade Progression

## 0. Three "grade"-shaped concepts, and which one is new

This feature adds exactly **one** new concept — a topic's derived current grade — and must keep it
visibly distinct from two pre-existing ones (spec.md FR-010). None of the three share a stored field
after this change:

| Concept | Type/field | What it means | Set by | Persisted per child? |
|---|---|---|---|---|
| **School Grade** *(pre-existing, unchanged)* | `ChildProfile.currentGrade: "P" \| 1-5 \| null` | The child's own real-world school-year placement | Parent, via profile settings — now settable from **both** `ProfileManager` (new, this feature) and `AdvancementReport` (existing, 012) | Yes — part of the child profile record (`learncoreskills.profiles` key), unchanged shape |
| **Topic Current Grade** *(new, this feature)* | Return value of `deriveTopicGrade(signals, competency, schoolGradeFloor): number` | The 1..`gradeCount` difficulty rung a specific topic (competency) is being practiced at right now, adapted independently per topic | Nobody — computed on demand, never chosen manually | **No** — not a stored field; recomputed from `masterySignals` every time it's needed |
| **Target Grade** *(pre-existing, unchanged)* | `Competency.targetGrade: "P" \| 1-5` | A fixed, hardcoded classification of which curriculum year a whole competency belongs to — used only by the progression radar chart | Hardcoded in `curriculum.ts` content | No — static source content |

`Topic Current Grade` and `Target Grade` can both apply to the same competency at once and mean
different things (e.g. addition's `targetGrade` is always `1`, but a given child's derived current
grade for addition can be anywhere from `1` to `5`) — this is unchanged from how `Grade` and
`Target Grade` already coexist per `specs/015-mixed-operations-grade-rename/spec.md` §0; this
feature does not touch that distinction, it only removes the manual-choice step for the first one.

## 1. New pure function: `deriveTopicGrade`

`packages/core/mastery-engine/src/topic-grade.ts`:

```ts
export const WEAK_THRESHOLD = 50;

export function deriveTopicGrade(
  signals: MasterySignal[],
  competency: Competency,
  schoolGradeFloor: number,
): number
```

**Inputs**:
- `signals`: the child's full mastery-signal log, exactly as returned by `readMasterySignals` — not
  pre-filtered by the caller.
- `competency`: the topic being resolved (its `id` and `gradeCount` are what matter).
- `schoolGradeFloor`: an already-resolved plain integer, 1..5 — the caller converts the profile's
  `"P" | 1-5 | null` school grade before calling (`"P"` or `null` → `1`, else the number as-is;
  research.md #4). Only consulted when the topic has never been attempted.

**Behavior**:
1. If `competency.gradeCount <= 1` (a baseline/single-level topic, spec.md FR-015): return `1`
   unconditionally — there is nothing to adapt.
2. Filter `signals` to this `competency.id`. If empty (never attempted): return
   `schoolGradeFloor`, clamped to `[1, competency.gradeCount]`.
3. Otherwise, find `lastGrade` — the `grade` of the signal with the greatest `timestamp` among the
   filtered set (research.md #2: always equal to the grade the most recently completed session for
   this topic used, since a topic's grade is fixed for a whole session).
4. Compute `gradeMastery = computeGradeMastery(signals, competency.id, lastGrade)` (existing
   function, unchanged — reused, not reimplemented).
5. If `gradeMastery.percentage === "not-started"` (fewer than 5 qualifying attempts at `lastGrade`,
   spec.md FR-006d): return `lastGrade` unchanged.
6. If `gradeMastery.percentage >= MASTERY_THRESHOLD` (90, spec.md FR-006a): return
   `Math.min(lastGrade + 1, competency.gradeCount)`.
7. If `gradeMastery.percentage < WEAK_THRESHOLD` (50, spec.md FR-006b): return
   `Math.max(lastGrade - 1, 1)`.
8. Otherwise (50–89%, spec.md FR-006c): return `lastGrade` unchanged.

**Purity**: a function of its three arguments only — no `Date.now()`, no randomness, no I/O
(Constitution Principle VI). Same inputs always produce the same output.

**Export changes**: `grade-mastery.ts`'s `MASTERY_THRESHOLD` constant becomes `export const`
(previously module-private) so `topic-grade.ts` reuses the literal `90` rather than duplicating it.
`packages/core/mastery-engine/src/index.ts` gains:
```ts
export { deriveTopicGrade, WEAK_THRESHOLD } from "./topic-grade.js";
export { MASTERY_THRESHOLD } from "./grade-mastery.js";
```

## 2. No new persisted entity, no migration

Nothing in this feature is written to `localStorage` or the `child-export` file format that wasn't
already written before it:
- `ChildProfile.currentGrade` (School Grade): same field, same shape; only gains a second UI writer
  (`ProfileManager`, via the existing `useChildGrade`/`setChildGrade`). No schema change.
- `MasterySignal.grade` (per-question, per-competency): same field, same shape, same meaning. This
  is the data `deriveTopicGrade` reads — it was already being written by every exercise plugin
  before this feature.
- `@learncoreskills/child-export`'s `CURRENT_SCHEMA_VERSION` stays `3` — nothing new needs to
  round-trip through export/import, since Topic Current Grade is never stored in the first place.
  A re-imported child's topics simply re-derive their current grades from the re-imported
  `masterySignals` array.

## 3. Changed UI-facing shapes

### `PracticeSessionSelection` — **unchanged**
```ts
interface PracticeSessionSelection {
  exerciseKey: string;
  grade: Grade;   // 1-5 (or "P" for a single-level topic) — now populated by GradePicker calling
                  // deriveTopicGrade instead of by a manual <select>, but the field itself and its
                  // meaning to composeMixedSession/PracticeSession are exactly as before (015).
}
```

### `GradePickerProps` — new `childId`
```ts
export interface GradePickerProps {
  childId: string;                                           // NEW — needed to resolve each
                                                                // checked topic's grade
  onStart: (selections: PracticeSessionSelection[]) => void;  // unchanged
}
```
Internally, `GradePicker` replaces its `gradeByExerciseKey: Record<string, Grade>` (a grade chosen
per checked key) with `checkedKeys: Set<string>` (checked-ness only — no grade in local state at
all). At "Start session" time it reads `readMasterySignals(childId)` and the child's school grade
(`useChildGrade(childId).currentGrade`, floored per §1) once, then maps each checked
`exerciseKey` → `{ exerciseKey, grade: deriveTopicGrade(signals, exercise.competency,
schoolGradeFloor) }`.

### `TopicMasteryTags` (new component, replaces `MasteryDisplay`'s usage in `App.tsx`)
```ts
export interface TopicMasteryTagsProps {
  childId: string;
}
```
For every `exercise` in `exercises` whose `competency.id` has at least one signal in
`readMasterySignals(childId)` (spec.md FR-011 — never-attempted topics show no tag), renders one
tag: `exercise.label`, that competency's derived grade (`deriveTopicGrade`, `"P"` displayed as-is
for a `gradeCount <= 1` topic instead of the numeric `1` `deriveTopicGrade` returns internally —
display-only distinction, not a new stored value), and `computeGradeMastery(signals,
competency.id, grade).percentage` (or a "not enough attempts yet" state when that's
`"not-started"`). A multi-competency exercise (baseline modules, spec 017) renders one tag per
`exercise.competencies` entry actually attempted, using `competencyLabels` for its per-skill name
where present, exactly mirroring how `skillTable.ts` already resolves per-skill labels for those
exercises.

### `PracticeSession` — new per-question indicator (no prop/type change)
No new props: `exercise` (the checked operation a given question belongs to) and `question.grade`
are already computed locally inside `PracticeSession.tsx`'s render (used today only to route
mastery-signal creation) — User Story 5 only adds JSX rendering `exercise.label` +
`` `Grade ${question.grade}` `` (or `"P"` for a single-level topic) next to the question, no new
data plumbing.

## 4. `GradeSelector` relocation (no shape change)

`components/parent/GradeSelector.tsx` → `components/GradeSelector.tsx`. Props, behavior, and its
`useChildGrade` contract are unchanged (research.md #6) — this is a file move plus two import-path
updates (`ProfileManager.tsx` new import, `AdvancementReport.tsx` updated import), not a data-model
change.
