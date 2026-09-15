# Phase 0 Research: Mental Addition Exercise

## 1. Does this plugin need to depend on `@learncoreskills/competency-model` to know its own grade count?

**Decision**: No. FR-001 fixes the grade table (5 grades, exact digit-count/carrying rules) directly
in this spec, independent of whatever the `math.addition.mental` `Competency` record in the
(not-yet-authored-as-code) curriculum content says. This package validates `1 <= grade <= 5` and
`Number.isInteger(grade)` inline rather than importing a `Competency` object just to read its
`gradeCount`.

**Rationale**: `docs/product/CURRICULUM.md` is still a placeholder (no `Subject[]`/`Competency[]`
TypeScript data exists anywhere in the app repo yet — that's a future "load the curriculum content"
task, owned by whichever package/app first needs it, not this one). Constructing a throwaway
`Competency` object just to satisfy `plugin-engine`'s `isValidGrade(competency, grade)` signature
would be more indirection than value for a plugin whose grade scale is fixed by its own spec table
and will never legitimately differ from it. If/when real curriculum data is loaded elsewhere, this
plugin's `1..5` stays correct by construction — no migration needed.

**Alternatives considered**:
- Import `isValidGrade` from `plugin-engine` with a hand-built `Competency` stub — rejected: the
  stub's other required fields (`nameKey`, `subjectId`, etc.) would be meaningless placeholders
  invented solely to satisfy a type, which is worse than a direct, self-documenting bounds check.

## 2. How is per-grade operand generation made deterministic and constraint-correct by construction?

**Decision**: A small local seeded PRNG (`mulberry32`, ~6 lines, no dependency) turns a numeric
`seed` into a deterministic stream of `[0, 1)` floats. Each grade's generator then **constructs**
operands to satisfy its carrying rule directly (e.g., for Grade 2's "must carry", pick `operandA`
first, then pick `operandB` from the sub-range that forces `operandA + operandB >= 10`) rather than
generating freely and rejecting/retrying until the constraint holds.

**Rationale**: Direct construction is what the spec's edge case demands: "Grade 1 generation must
only ever produce sums ≤ 9, so this case cannot occur by construction, not by runtime filtering."
The same principle is applied to every grade for consistency, and it sidesteps any
rejection-sampling termination/perf concerns entirely. `mulberry32` is a well-known, tiny,
deterministic PRNG — reimplementing it locally (rather than pulling in a package) keeps this
plugin's only dependency as `@learncoreskills/plugin-engine`, matching 004's research decision #3
that shared PRNG tooling isn't warranted in the engine package until a second plugin shows real
duplication (and even then, that's the engine's call to make, not this plugin inventing its own
shared abstraction preemptively).

**Alternatives considered**:
- Generate operands freely and reject/retry until the grade's constraint is met — rejected per the
  spec edge case's explicit "by construction, not by runtime filtering" wording, and because retry
  loops are harder to reason about for determinism/termination than direct construction.
- `Math.random()` — not usable at all: FR-005/Constitution Principle VI require determinism given
  a seed, which `Math.random()` cannot provide.

## 3. How is a 10-question session assembled deterministically from one seed (FR-003)?

**Decision**: `createSession(grade, seed)` runs the same `mulberry32` stream seeded by the given
`seed` ten times, drawing one 32-bit sub-seed per question from the stream, and calls
`generateAdditionQuestion(grade, subSeed)` for each. The same `(grade, seed)` pair therefore always
yields the same 10 `AdditionQuestion`s in the same order.

**Rationale**: Reuses the same PRNG the per-question generator already needs (research #2) rather
than introducing a second mechanism; keeps `createSession` a thin, easily-tested wrapper around
the already-deterministic single-question generator.

**Alternatives considered**:
- Derive each sub-seed by simple arithmetic (`seed + i`) — rejected: would make consecutive
  questions' operands correlate in an obvious, low-entropy way (e.g., very similar output for
  adjacent seeds under some generation strategies); drawing from a PRNG stream avoids that for
  negligible extra code.

## 4. Where does the `MasterySignal` (FR-008) get assembled?

**Decision**: This package exports `createMasterySignal(question, correct, timeMs, timestamp):
MasterySignal`, a pure function producing exactly the shape FR-008 specifies
(`{ competencyId: "math.addition.mental", grade: question.grade, correct, timeMs, timestamp,
questionId: question.id }`). Measuring `timeMs` (elapsed wall-clock time) and calling this function
once per answered question is the caller's (`apps/web`'s) job — this package has no clock access
and no UI.

**Rationale**: FR-008 assigns "emit one mastery signal per answered question" to "the system"
(this plugin), so the shape-assembly logic belongs here, testable in isolation without a DOM or
timer. Actually starting/stopping a timer is inseparable from the (out-of-scope) UI session loop.

**Alternatives considered**:
- Leave `MasterySignal` assembly entirely to `apps/web` with no helper here — rejected: would
  duplicate the exact-shape logic (and its `"math.addition.mental"`/`grade` sourcing) at every call
  site instead of once, tested, in the plugin that owns the competency id.
