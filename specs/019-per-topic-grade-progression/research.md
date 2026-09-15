# Phase 0 Research: Automatic Per-Topic Grade Progression

## 1. Should each topic's "current grade" be a new persisted, mutable field, or derived on demand?

**Decision**: Derive it on demand from the existing `MasterySignal` log (`readMasterySignals`) plus
the child's school grade as a fallback — no new stored field, no migration.

**Rationale**: Every `MasterySignal` already records `competencyId` and `grade` (the grade its
question was generated at) and `timestamp`. The grade a topic should use *next* is fully
determined by: (a) the grade its most recent signal was recorded at, and (b) whether that grade's
own rolling-window mastery (already computed by `computeGradeMastery`) is strong/average/weak. This
matches the codebase's existing convention of deriving every mastery figure from the signal log
rather than caching a separately-maintained value (`computeGradeMastery`/`computeCompetencyMastery`
already work this way) — Constitution Principle VI (determinism) favors a pure function of existing
data over a second source of truth that could drift out of sync with it. It also means zero data
migration and zero new `child-export` schema version, since nothing new needs to be persisted or
exported.

**Alternatives considered**: A new `topicGrades: Record<competencyId, number>` field on
`ChildProfile`, written by a new `advanceTopicGrade`/`recordSessionOutcome` call at the end of each
session — rejected: it duplicates information already recoverable from `masterySignals`, needs its
own migration path and `child-export` schema bump (mirroring 015's `tier`→`grade` migration
machinery for no new capability), and introduces a real risk of the stored value silently
disagreeing with what the signal history would derive (e.g. if a future bug fix changes the
strong/average/weak formula, a persisted field keeps stale values while a derived one instantly
reflects the corrected rule for every existing child).

## 2. What exactly is "the most recently-answered grade" for a topic, and how does it interact with
   the "once per completed session" evaluation cadence from spec.md's Clarifications?

**Decision**: The grade of the single most-recent-by-`timestamp` signal for that `competencyId`.
Because a topic's grade is fixed for the whole duration of one session (spec FR-007 — every
question for a given topic within one session is generated at the same grade, since `GradePicker`
resolves it once at "Start session" time), every signal from one session, for one topic, shares
one grade — so "most recent signal's grade" and "the grade used in the just-completed session" are
always the same value. This is what makes deriving the grade at the *start* of the next session
equivalent to "evaluate once per completed session": there is nothing to derive mid-session, since
no new signal exists yet to change the answer.

**Rationale**: Keeps the function a simple, total order over existing data (`Array.prototype.reduce`
by timestamp) with no separate "session id" or "session boundary" concept needing to be threaded
through the signal log, which doesn't currently record one.

**Alternatives considered**: Grouping signals into inferred "sessions" by clustering nearby
timestamps — rejected as unnecessary complexity; not needed because, per the point above, a
topic's grade cannot change within a session by construction, so no clustering is required to
recover session boundaries.

## 3. What are the exact strong/average/weak cutoffs and evaluation window?

**Decision** (per spec.md Clarifications, confirmed with the user before spec authoring): reuse
`computeGradeMastery`'s existing rolling window (last up to 50 signals at the target grade, minimum
5 before judging) and its existing `MASTERY_THRESHOLD = 90` for "strong"; add one new
`WEAK_THRESHOLD = 50` for "weak"; 50–89% (inclusive) is "average".

**Rationale**: Reusing `computeGradeMastery` directly (rather than re-filtering/re-slicing the
signal log a second way) guarantees the up/down decision is always consistent with whatever
mastery percentage a parent might see displayed for that same grade — there is only one formula for
"how well is this child doing at this grade," used both to report mastery and to decide on
advancement.

**Alternatives considered**: A separate, smaller window sized to one session (~10 questions) —
rejected in the clarification exchange; the wider 50-signal window is both already-implemented and
less noisy against a single unlucky session.

## 4. Where should `deriveTopicGrade` live, and what should its signature be?

**Decision**: `packages/core/mastery-engine/src/topic-grade.ts`, exporting:

```ts
export function deriveTopicGrade(
  signals: MasterySignal[],
  competency: Competency,
  schoolGradeFloor: number,
): number
```

`schoolGradeFloor` is a plain, already-resolved integer (the caller converts the profile's
`"P" | 1-5 | null` school grade to a number first: `"P"` or `null` → `1`, else the number
as-is) rather than mastery-engine importing `@learncoreskills/profiles`' string-literal type.

**Rationale**: Matches this package's existing dependency boundary — it currently depends only on
`@learncoreskills/competency-model` and `@learncoreskills/plugin-engine`, never on `@learncoreskills/profiles`
(confirmed by reading its current `package.json`/imports) — and keeps the "P"→1 floor conversion,
which is a display/profile-layer concern, out of the pure mastery-computation package. The function
signature mirrors `computeCompetencyMastery(signals, competency)`'s existing shape (signals +
Competency first) for consistency.

**Alternatives considered**: Passing the whole `ChildProfile` into `mastery-engine` — rejected, would
create a new cross-package dependency (`mastery-engine` → `profiles`) for a single string comparison
the caller can trivially do itself.

## 5. Where does resolution from "checked topics" to "topic + resolved grade" happen, and does it
   touch `mixedSession.ts`/`PracticeSession.tsx`?

**Decision**: Entirely inside `GradePicker.tsx`, at "Start session" time. It already builds
`PracticeSessionSelection[] = { exerciseKey, grade }[]` today (from manually-chosen grades); this
feature changes only *how* each entry's `grade` is produced (`deriveTopicGrade(signals, competency,
schoolGradeFloor)` instead of local `useState`), not the shape it produces. `composeMixedSession`
(`mixedSession.ts`) and `PracticeSession.tsx`'s answer-submission/mastery-signal-recording logic
read a `PracticeSessionSelection[]` exactly as before and need no changes for this reason.

**Rationale**: Minimizes blast radius and regression risk on two already-well-tested, unrelated-to-
this-feature modules (session composition/interleaving from 015, timeout handling from 018) by
keeping the type contract between `GradePicker` and everything downstream of it completely stable.

**Alternatives considered**: Resolving grades inside `composeMixedSession` (accepting bare
`exerciseKey[]` + signals/schoolGrade instead of pre-resolved selections) — rejected: would require
`mixedSession.ts` to gain a new, non-pure-seed dependency (the signal log) alongside its existing
pure `(selections, seed)` contract, and would touch a module this feature has no other reason to
change.

## 6. Does `GradeSelector.tsx` need to move out of `components/parent/`?

**Decision**: Yes — relocate to `components/GradeSelector.tsx`. It becomes genuinely dual-purpose
once `ProfileManager` (rendered on the main/child-facing screen, spec User Story 1) also renders it
alongside its existing use in `AdvancementReport` (Parent Area). No behavioral change to the
component itself — same props, same `useChildGrade` contract.

**Rationale**: Leaving a component actively used outside `components/parent/` inside that folder
would misdescribe its scope for the next person reading the tree; the move is a one-file relocation
plus two import-path updates, negligible cost for the clarity gained.

**Alternatives considered**: Leave it in place and import cross-folder from `ProfileManager` —
rejected as the folder name would then actively mislead about where the component is used.
