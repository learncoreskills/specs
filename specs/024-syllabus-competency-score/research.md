# Phase 0 Research: Mathematics Syllabus View & Competency Grade Score

All Technical Context fields were resolvable directly from the existing codebase (see plan.md);
no NEEDS CLARIFICATION markers remain. This document instead resolves the concrete design
decisions needed before Phase 1, each grounded in the spec's FRs and the existing
`@learncoreskills/mastery-engine` / `competency-model` architecture.

## 1. Where the 80%/20-then-50 rule replaces the 90%/min-5 rule

**Decision**: Replace the constants and window logic inside
`packages/core/mastery-engine/src/grade-mastery.ts` (`MASTERY_THRESHOLD = 90`,
`MIN_ATTEMPTS_FOR_PERCENTAGE = 5`, `MAX_ATTEMPTS_CONSIDERED = 50`) in place, rather than adding a
second function alongside it. `computeGradeMastery` becomes:
- < 20 attempts at that `{competencyId, grade}` → `"not-started"` equivalent (Not yet, FR-004).
- ≥ 20 attempts: check most-recent-20 average ≥ 80% → mastered. Else fall back to rolling last-50
  (or fewer if <50 exist) average ≥ 80% → mastered.
- `MASTERY_THRESHOLD` becomes `80`; a new exported constant (e.g. `FAST_PASS_ATTEMPTS = 20`,
  `ROLLING_WINDOW = 50`) replaces `MIN_ATTEMPTS_FOR_PERCENTAGE`/`MAX_ATTEMPTS_CONSIDERED`.

**Rationale**: FR-005 explicitly forbids two parallel gates. `computeGradeMastery` is already the
single choke point every consumer (`daily-session.ts`, `topic-grade.ts`, `useMastery.ts`,
`mathematicsRadar.ts`, `TopicMasteryTags.tsx`, `GradePicker.tsx`, `skillTable.ts`) goes through
via `GradeMastery.mastered`/`.percentage`. Editing in place means every consumer picks up the new
rule automatically with no call-site changes, satisfying FR-005's "everywhere" requirement and
Constitution Principle VI (single deterministic, tested source of truth).

**Alternatives considered**:
- *New parallel function (`computeGradeScore80`) kept beside the old one, old one deprecated
  gradually* — rejected: directly contradicts FR-005's "MUST NOT operate two independent...gates
  side by side," even temporarily, since it would require every consumer to be migrated
  individually with a window where both exist.
- *Push the threshold into each consumer as a parameter* — rejected: over-engineered for a single
  shipped rule; spec calls this provisional (FR-012) but doesn't ask for pluggable thresholds at
  the consumer level, only pluggable *input weighting* (FR-007) at the competency-score level.

## 2. `WEAK_THRESHOLD` / grade-down behavior

**Decision**: Leave `WEAK_THRESHOLD = 50` and the grade-down branch of `deriveTopicGrade`
(`topic-grade.ts`) untouched. Only the grade-up branch's dependency on `mastered` changes,
inherited automatically from the `grade-mastery.ts` edit in §1.

**Rationale**: Spec Assumptions section is explicit: `WEAK_THRESHOLD`-style difficulty-decrease
"is unaffected by this change and keeps its own existing value, since it governs a different
decision (session difficulty) from Pass Status."

## 3. Competency Grade Score formula shape (FR-006/FR-007)

**Decision**: New pure function in `mastery-engine`, e.g.
`computeCompetencyGradeScore(signals, competency, grade, weighting, allCompetencies): number | "not-evaluable"`,
computing a weighted average over the competency's configured inputs at that grade:
- Each **activity** input's score = that activity's own attempt-based percentage at the grade
  (reusing the existing recent-window signal aggregation already used for `computeGradeMastery`,
  scoped to the activity's own questions/signals rather than the whole competency).
- Each **prerequisite competency** input's score = that prerequisite's own Competency Grade Score
  at the *same* grade, computed recursively (bounded — `competency-model` already has
  `detectPrerequisiteCycles`, so cycles are a validated-away precondition, not a runtime concern).
- Final score = `Σ(input.score × input.weight) / Σ(input.weight)`, using equal weights
  (`1 / inputCount`) when no explicit `CompetencyScoreInputWeighting` is configured (FR-007).
- No configured inputs at all → `"not-evaluable"` (Not yet, per Edge Cases: "no evaluable score
  defaults to unpassed, never to an error state or to 'Passed'").

`computeGradeMastery`'s 20-then-50 attempt-count/threshold logic (§1) then operates on top of
*this* score function's output rather than on a flat signal average directly — i.e. the "20
attempts" / "50 rolling average" language in FR-004 refers to attempts feeding the score, and the
score itself is what's compared to 80%.

**Rationale**: Matches FR-006 ("weighted combination of the scores...of the activities and/or
prerequisite competencies") and Key Entities' definition of Competency Grade Score exactly.
Reusing the existing per-signal windowing logic (rather than inventing a second aggregation
style) keeps one deterministic, testable computation path (Principle VI) and avoids
introducing a second attempt-counting convention.

**Alternatives considered**:
- *Flatten all of a competency's inputs' raw signals into one pool before applying the 20/50
  window* — rejected: loses the "weighted combination of scores" structure FR-006 asks for
  (a weak prerequisite could be diluted by a high-volume activity's raw signal count rather than
  contributing its own score proportionally by weight).
- *Memoize/cache computed scores* — rejected for v1: existing `useMastery` pattern already
  recomputes over the full signal log on each render/refresh token change; syllabus view's scale
  (tens of competencies, one grade at a time) doesn't yet justify a caching layer, consistent with
  YAGNI given this is explicitly a provisional formula (FR-012) likely to be retuned.

## 4. Weighting configuration schema & storage (FR-007, Key Entities: Competency Score Input Weighting)

**Decision**: Extend `competency-model`'s `Competency` type (or an adjacent sibling type in the
same package) with an optional field, e.g.:
```ts
interface CompetencyScoreInput {
  kind: "activity" | "competency";
  id: string;       // ExerciseDefinition key, or another Competency's id
  weight?: number;  // relative weight; omitted = share of equal-weight default
}
interface Competency {
  // ...existing fields
  scoreInputs?: CompetencyScoreInput[];  // omitted entirely → equal-weight default over exercises.ts's existing competency↔activity linkage
}
```
Populated as plain data alongside each competency definition in `apps/web/src/curriculum.ts`
(same file/pattern as today), not in a separate config file or the presentation layer — satisfies
FR-010 (no hardcoded per-grade list in the UI layer) and FR-007 (per-competency configurable,
defaulting to equal weight).

**Rationale**: Keeps weighting as authored curriculum data next to the competency it describes,
consistent with how `exercises.ts` already links exercises to competencies via
`competency`/`competencies` fields. Optional field with equal-weight fallback avoids a breaking
change to every existing `Competency` literal in `curriculum.ts`.

**Alternatives considered**:
- *Separate `scoreWeights.ts` registry keyed by competency id* — rejected: spec's Key Entities
  describes this as "per-competency configuration," and colocating with the competency avoids a
  second file that can drift out of sync with `curriculum.ts`/`exercises.ts`.

## 5. Syllabus view integration point in `SubjectPracticePage.tsx`

**Decision**: Add a third screen-state-machine variant (alongside existing `{name: "picker"}` /
`{name: "session"}`) — e.g. `{name: "syllabus", grade}` — reachable via a toggle/tab on the
subject page, defaulting to the child's `useChildGrade` value (or lowest available grade if
`null`, per FR-003/Edge Cases). Clicking a competency constructs a
`PracticeSessionSelection[]` (same shape `GradePicker` already builds) using the *browsed* grade
directly (bypassing `deriveTopicGrade` auto-derivation, since the grade is already fixed by
FR-008/FR-009's "at that grade" requirement) and switches directly to `{name: "session"}`.

**Rationale**: Reuses the existing screen-switching pattern and the existing `PracticeSession`
component with no new practice-mode concept, satisfying FR-009 ("MUST NOT create any new,
separate practice mode").

**Alternatives considered**:
- *Separate route (`/subjects/:id/syllabus`)* — rejected: spec frames this as part of "the
  Mathematics subject page" (FR-001), and a same-page toggle preserves state/context more simply
  than a route change, matching SC-002's "no loss of context" requirement more directly than a
  route-based approach would (browser back/forward would otherwise need explicit handling).

## 6. Provisional-formula labeling (Constitution Principle II / FR-012)

**Decision**: Carry the "provisional" label from the spec into code comments on the new constants
(`FAST_PASS_ATTEMPTS`, `ROLLING_WINDOW`, the 80 threshold, and the equal-weight default) in
`grade-mastery.ts`/`competency-score.ts`, and into this plan/data-model, rather than treating it
as settled. No code enforcement mechanism is needed beyond the comment + spec/plan documentation
— consistent with how `MASTERY_THRESHOLD = 90` was previously a plain, undocumented-as-provisional
constant (a gap this feature also corrects).

**Rationale**: FR-012 requires explicit labeling "in this spec," which is already satisfied by
the spec's Assumptions section; extending the same labeling into code comments is a
determinism/maintainability improvement, not a new requirement, but keeps future implementers
from mistaking these numbers for validated constants.
