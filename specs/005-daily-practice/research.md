# Phase 0 Research: Daily Practice

All items below were `NEEDS CLARIFICATION` or under-specified after `/speckit-clarify` and are
resolved here as implementation-level decisions (the spec states *what*; this states *how*,
without changing FR-001–FR-005's meaning).

## Decision 1: Exact block split — 3 current / 2 swing, not a 2/3 or fractional split

**Decision**: Of the 5 blocks, exactly **3 are always at the child's current grade** (FR-002); the
other **2 are the "swing" blocks** whose grade is chosen per Decision 3.

**Rationale**: 5 doesn't split evenly in half, so an exact integer was needed to hit the "~50%"
target as a floor. 3/5 (60%) was chosen over 2/5 (40%) because "majority stays at the child's own
level" is the intent, and 40% would fall under half. Using exactly 2 swing blocks also makes the
attempted-but-not-mastered "split evenly between next and previous" case in FR-002 exact (1 block
each) rather than needing further rounding rules. (This decision is now stated directly in FR-002
itself — "exactly 3" — following the `/speckit-analyze` pass that flagged the earlier "2-3" range
as an ambiguity a plan-only decision shouldn't have been left to silently resolve.)

**Alternatives considered**: 2 current / 3 swing (rejected — puts the majority of the session on
grades other than the child's own level, undercutting "stay grounded in current grade" intent).
Weighting by minutes instead of whole blocks (rejected — spec explicitly settled on whole
10-question blocks as the atomic unit in Clarifications Session 2026-09-14, Q3).

## Decision 2: "Current recommended grade" — lowest non-mastered grade, capped at `gradeCount`

**Decision**: `currentGrade` = the lowest grade `t` in `1..competency.gradeCount` where
`mastery.grades[t-1].mastered === false`. If every grade is mastered, `currentGrade = gradeCount`.

**Rationale**: `002-mental-addition-exercise` FR-003 already assumes a "grade currently recommended
for that child" exists, and `005`'s own Assumptions section explicitly declines to redefine it —
but no such computation exists anywhere in the codebase today (confirmed by reading
`apps/web/src/components/GradePicker.tsx`, which is a manual dropdown defaulting to Grade 1 with no
mastery input). Since this package is the first consumer that actually needs the concept
computed, it defines it here, using only the `mastered: boolean` field `003-mastery-engine`
already exposes per grade — no new field or threshold is added to `mastery-engine`.

**Alternatives considered**: Adding a `recommendedGrade` field directly to `mastery-engine`'s
`CompetencyMastery` (rejected — `003` already shipped and is out of scope to reopen for a rule
only `005` needs; keeping the derivation local also matches Constitution V's plugin/package
isolation — each package owns only what it needs).

## Decision 3: Swing-grade selection uses only existing `GradeMastery` fields, no new thresholds

**Decision**: For the current grade's `GradeMastery`:

| Current-grade state | Swing blocks (2) |
|---|---|
| `percentage === "not-started"` (< 5 attempts) | both at **previous** grade |
| `percentage` is a number and `mastered === false` (attempted, < 90%) | **1 at next, 1 at previous** |
| `mastered === true` (≥ 90%) | both at **next** grade |

**Rationale**: This realizes the Clarifications Session 2026-09-14 Q2 answer ("≥90% → next;
below the not-started floor or otherwise not mastered → previous; in between → split evenly")
using exactly the two fields `003-mastery-engine` already exposes (`percentage`, `mastered`) —
no new numeric band is invented. "Not-started" and "attempted-but-not-mastered" are the two ways
`mastered` can be `false`, and mapping them to "previous" vs. "split evenly" respectively gives a
full, unambiguous 3-way partition with no gaps or overlaps.

**Alternatives considered**: A finer percentage-banded split (e.g. `<40%` / `40-89%` / `≥90%`)
was considered but rejected — it would invent thresholds never asked about in clarification, and
`003-mastery-engine`'s contract deliberately keeps mastery a coarse `boolean` for FR-009
("mastered" ≥90%) rather than exposing sub-bands for other packages to depend on.

**Implementation note (discovered while writing tests)**: the `mastered === true` row of this
table is unreachable via Decision 2's natural derivation at any grade below the Grade 5 ceiling —
derivation always picks the *lowest grade that isn't mastered*, so a naturally-derived
`currentGrade` can only be `mastered === true` in the one case where every grade is mastered (the
ceiling, Decision 4). Below the ceiling, this row is exercised only via FR-006's `forcedGrade`
override (e.g. a parent deliberately revisiting an already-mastered grade). This isn't a defect —
day-over-day grade advancement already happens through derivation itself once a grade is mastered —
but it means the "mastered → next grade" swing behavior in practice is primarily an override-path
feature, not something a non-overridden session exhibits below the ceiling.

## Decision 4: Floor/ceiling redirection is per-block, not per-pair

**Decision**: Each swing block's target grade is computed independently and then clamped:
- If a block's target would be `< 1` (previous grade below the floor), redirect that block to the
  **current** grade instead.
- If a block's target would be `> gradeCount` (next grade above the ceiling), redirect that block to
  the **previous** grade instead.

**Rationale**: Directly implements Clarifications Session 2026-09-14 Q5. Per-block (not per-pair)
redirection is what makes the "attempted-but-not-mastered" 1-next/1-previous split degrade
correctly at the floor: at Grade 1 with a not-mastered-but-attempted current grade, the "next"
block still goes to Grade 2 normally, while only the "previous" block (which would target Grade 0)
redirects to Grade 1 — giving 4 blocks at Grade 1 + 1 at Grade 2, rather than collapsing the whole
swing pair to one behavior.

**Alternatives considered**: Redirecting the whole swing pair together based on the *current-grade
state* rather than per-block target (rejected — loses information in the mixed
attempted-but-not-mastered case at the floor/ceiling, and is harder to test block-by-block).

## Decision 4b: Grade override is a third options parameter, not a separate function

**Decision**: `generateDailySession(competencyId, mastery, options?: { forcedGrade?: number })` —
`forcedGrade`, when present, replaces the Decision 2 derivation for `currentGrade`; every downstream
step (3-current/2-swing split, Decision 3's swing-grade rule, Decision 4's floor/ceiling
redirection) runs unchanged around whichever `currentGrade` value it ends up with.

**Rationale**: FR-006 (added after this plan's first pass, per user follow-up) only changes
*where `currentGrade` comes from*, not what happens afterward — a parent overriding "start at Grade
3" should still get the same adaptive swing behavior around Grade 3 that a mastery-derived Grade 3
would get. Folding it into one function via an optional parameter keeps a single code path (and a
single set of tests) instead of duplicating the swing/redirect logic in a second function.

**Alternatives considered**: A separate `generateDailySessionWithOverride(...)` function
(rejected — duplicates Decisions 3-4 for no benefit, and risks the two functions drifting apart
over time). Storing/reading the override inside this package (rejected — FR-006's own Assumptions
note says remembering an override across calls/days is a caller/storage concern; this package
stays pure and call-scoped, consistent with Decision 2-4's determinism).

## Decision 5: Package boundary — new `packages/core/daily-practice`, not added to `mastery-engine`

**Decision**: New standalone package `@learncoreskills/daily-practice`, depending on
`@learncoreskills/mastery-engine` and `@learncoreskills/competency-model`; not folded into either
existing package.

**Rationale**: Matches the monorepo's established pattern (`competency-model`, `mastery-engine`,
`plugin-engine`, `profiles` are each independent packages per the README's V1 architecture
notes) and keeps `003-mastery-engine`'s already-shipped, tested package unchanged. `003`'s own
contract doc (`specs/003-mastery-engine/contracts/mastery-engine.api.md`) already anticipated this
boundary, noting `rankWeakestCompetencies` is "consumed by ... eventually `005-daily-practice`" —
i.e. `005` was always expected to be a separate consumer package, not a merge target.

**Alternatives considered**: Adding `generateDailySession` directly to `mastery-engine`'s exports
(rejected — would mix "what is mastery" with "what to practice today," two concerns with
different rates of change; `mastery-engine`'s coverage/tests would also need to grow to cover
scheduling logic unrelated to its own contract).

## Decision 6: No dependency on `mental-addition` or `plugin-engine`

**Decision**: `generateDailySession` takes a `CompetencyMastery` and returns blocks shaped
`{ competencyId, grade, questionCount }` — plain data, not `Question`/`AdditionSession` instances.

**Rationale**: Keeps the package decoupled from any specific exercise plugin (Constitution V) —
it schedules *which competency/grade/how-many-questions*, not *which concrete questions*.
Instantiating an actual 10-question session from a block (e.g. via `mental-addition`'s
`createSession`) is left to the future UI-wiring feature, consistent with `PracticeSession.tsx`
already owning that responsibility today for a single grade.

**Alternatives considered**: Returning ready-to-run `AdditionSession[]` (rejected — would force a
hard dependency on one specific plugin, breaking if/when a second plugin is added, and duplicates
work `PracticeSession` already does).
