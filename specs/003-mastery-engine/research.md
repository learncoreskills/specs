# Phase 0 Research: Mastery Engine

## 1. How is "not started" (< 5 attempts) distinguished from a real 0%/low percentage?

**Decision**: `GradeMastery.percentage` is typed `number | "not-started"` — a literal string
sentinel, not `0` and not `null`/`undefined`.

**Rationale**: Spec's own wording is "reports 'not started' rather than a numeric percentage"
(AS-1) — a literal type makes this impossible to silently misuse as a number (e.g. accidentally
summing it into an average as `0` without an explicit check), and reads naturally in tests
(`expect(result.percentage).toBe("not-started")`) without a magic-number convention every caller
has to remember. `null`/`undefined` would work too but are less self-documenting at a call site
that hasn't read this package's types.

**Alternatives considered**:
- `percentage: number` with `-1` or `null` meaning "not started" — rejected: a plain number
  invites exactly the silent-misuse bug (treating "not started" as a real 0%) the spec's Mastery
  Over Completion principle is designed to prevent.

## 2. How is "last min(10, attempts)" recency determined, given a signal array of unspecified order?

**Decision**: `computeGradeMastery` sorts the filtered signals by `timestamp` ascending before
taking the last `min(10, count)` — it does not assume the input array is already in chronological
order.

**Rationale**: FR-004 describes the input as "the append-only mastery-signal log," which strongly
implies chronological order in practice, but nothing in the `MasterySignal` contract (004) commits
callers to passing it that way, and determinism (FR-005/SC-001) must hold for *any* valid input,
not just a conventionally-ordered one. Sorting by `timestamp` is the only recency signal the data
actually carries.

**Alternatives considered**:
- Trust array order (`slice(-10)` directly) — rejected: silently wrong (picks the wrong 10) if a
  caller ever passes signals out of chronological order (e.g. after merging two local logs), and
  the cost of sorting the small per-grade subset explicitly is negligible.

## 3. Does this package need `@learncoreskills/competency-model` as a real dependency, or can it take a plain `{ id, gradeCount }` shape?

**Decision**: Takes the real `Competency` type from `@learncoreskills/competency-model` as a
dependency, not a locally-redefined subset shape.

**Rationale**: Unlike `002-mental-addition-exercise` (research.md #1, which deliberately avoided
this dependency because its own 5 grades are fixed by its own spec table and curriculum data
doesn't exist as loadable content yet), this engine's entire job is generic over *any* competency's
`gradeCount` (FR-008 — "average of its per-grade percentages... treating an unattempted grade as 0%")
— it has no fixed grade count of its own to hardcode. Importing the real type (not redefining an
equivalent `{ id: string; gradeCount: number }` shape locally) means a future change to
`Competency`'s shape can't silently drift out of sync between the two packages.

**Alternatives considered**:
- A locally-defined minimal shape (`{ id: string; gradeCount: number }`) instead of importing
  `Competency` — rejected: this package already has a real, appropriate reason (genuine generic
  dependence on grade count) to depend on `competency-model`, unlike `002`'s case; redefining an
  equivalent shape would just be duplication with no corresponding benefit.

## 4. Does `computeCompetencyMastery` need to defend against `gradeCount < 1`?

**Decision**: No — it trusts the `Competency` it's given already satisfies
`competency-model`'s own `validateCompetencyModel` invariant (`gradeCount >= 1`, enforced there via
its `invalid-grade-count` check), the same way `002-mental-addition-exercise` trusts
`plugin-engine`'s `isValidGrade` guard rather than re-validating grades itself.

**Rationale**: Per the project's own guidance to trust internal invariants already enforced
upstream rather than re-validating defensively everywhere, adding a `gradeCount === 0` branch here
would be dead, untestable-without-an-invalid-fixture code — the only way to construct such a
`Competency` is to bypass `001`'s own validation entirely.

**Alternatives considered**:
- Guard with `grades.length > 0 ? sum / grades.length : 0` — rejected: unreachable given a valid
  `Competency`, and ADR-0004's 95% branch-coverage gate would then require a deliberately-invalid
  test fixture just to exercise a branch that can't occur in practice.
