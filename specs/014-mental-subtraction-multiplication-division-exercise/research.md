# Phase 0 Research: Mental Subtraction, Multiplication & Division Exercises

## 1. Do any of the three plugins need to depend on `@learncoreskills/competency-model` to know their own grade count?

**Decision**: No, for the same reason as `002-mental-addition-exercise` (its research #1). FR-001a/
FR-001b fix all three competencies' grade tables directly in spec.md, independent of the still-
placeholder `docs/product/CURRICULUM.md`. All three packages validate `1 <= grade <= 5` and
`Number.isInteger(grade)` inline rather than importing a `Competency` object.

**Rationale**: Identical to 002 — no `Subject[]`/`Competency[]` TypeScript data exists yet to look
up a grade count from, and fabricating a throwaway `Competency` stub just to satisfy a type would be
more indirection than value.

**Alternatives considered**: Same as 002 — rejected for the same reason.

## 2. Should `rng.ts` (the local seeded PRNG) be extracted into a shared package now that a fourth, fifth, and sixth copy would exist?

**Decision**: No — keep duplicating the same ~15-line `mulberry32` implementation locally in each
of `mental-subtraction`, `mental-multiplication`, and `mental-division`, exactly as
`mental-addition` already does.

**Rationale**: `004-exercise-plugin-engine`'s research #3 explicitly reserved this decision for the
plugin-engine package itself. That threshold was already crossed when this feature originally
scoped in two packages (copies #3/#4); folding subtraction in makes it copies #3 through #5 (four
total including `mental-addition`), which strengthens rather than changes the call: this is still a
`plugin-engine`-owned decision with its own migration cost (updating three already-shipped/in-flight
packages to consume a new shared utility), not something this feature's FRs (which are entirely
about subtraction/multiplication/division question generation) should take on as a side effect.
Recorded here as a candidate follow-up for a future `004` amendment, not silently deferred.

**Alternatives considered**:
- Extract `rng.ts` into `@learncoreskills/plugin-engine` (or a new shared package) as part of this
  feature — rejected: would touch `002-mental-addition-exercise`'s already-shipped package outside
  this spec's scope, and would require its own spec/ADR discussion (which utility surface, which
  package owns it) rather than being a side effect of adding three exercise plugins.
- Extract a *new* shared package just for the three new packages in this feature, leaving
  `mental-addition` unmigrated — rejected: would leave two inconsistent patterns (one standalone
  `rng.ts`, three packages importing a shared one) instead of one consistent pattern (four
  standalone `rng.ts` files), which is a worse outcome for a decision this feature doesn't need to
  make.

## 3. How are grades 1–4's division questions constructed to guarantee an exact result and a non-zero divisor, by construction?

**Decision**: For a given grade's factor range `[0, max]` (e.g. `[0, 10]` for grade 3), pick
`divisor` from `[1, max]` (excluding 0) and `quotient` from `[0, max]` (0 included), then compute
`dividend = divisor * quotient`. This mirrors the multiplication grade's own `factorA, factorB` pair
construction but restricts only the specific slot used as `divisor` to exclude 0 — `quotient` (and,
separately, the multiplication package's own factors) may still be 0 or 1, per this spec's
Clarifications session ("Include 0 and 1").

**Rationale**: Constructs the FR-003 invariant (`dividend = divisor × quotient`, divisor never 0)
directly rather than generating a candidate and rejecting it — the same "by construction, not by
runtime filtering" principle 002's Grade 1 edge case established, applied here to the "divisor never
0" invariant instead of a carrying invariant.

**Alternatives considered**:
- Generate two random factors from the grade range and retry if the one assigned as divisor happens
  to be 0 — rejected: same rejection-sampling concern 002's research #2 already ruled out for
  addition; unnecessary when direct range restriction is just as simple.

## 4. How is grade 5's asymmetric multiplication/division range (two-digit factor, single-digit factor) reflected in division's divisor/quotient roles?

**Decision**: Grade 5 division draws `divisor` from `1..9` (matching multiplication's single-digit
factor, excluding 0 per FR-003) and `quotient` from `11..20` (matching multiplication's two-digit
factor), giving `dividend = divisor * quotient` up to `9 * 20 = 180` — consistent with the spec's
Clarifications session resolving grade 5's product/dividend ceiling at three digits.

**Rationale**: Grade 5's multiplication definition is already asymmetric (one two-digit factor, one
single-digit factor) unlike grades 1–4's symmetric same-range pair, so division's divisor/quotient
roles are pinned to the same asymmetric roles rather than either being allowed to range over both
11–20 and 0–9 (which would let `dividend` reach `20 * 20 = 400`, well outside what the spec's Grade
5 example values and three-digit ceiling describe).

**Alternatives considered**:
- Let `divisor` and `quotient` both range freely over the *union* of `1..9` and `11..20` — rejected:
  produces dividends well beyond the spec's stated `max 180` ceiling and breaks the "same fact
  family as the matching multiplication grade" framing FR-001b requires.

## 5. Where does each `MasterySignal` (FR-009) get assembled?

**Decision**: Same pattern as 002's research #4 — each package exports `createMasterySignal(question,
correct, timeMs, timestamp): MasterySignal` with the appropriate `competencyId`
(`"math.subtraction.mental"`, `"math.multiplication.mental"`, or `"math.division.mental"`).
Measuring `timeMs` and calling this function once per answered question remains the caller's
(`apps/web`'s) job in all three cases.

**Rationale**: Identical reasoning to 002 — testable in isolation, no DOM/timer dependency, avoids
duplicating the exact-shape/competency-id logic at every call site.

**Alternatives considered**: Same as 002 — rejected for the same reason, once per package.

## 6. Should `mental-subtraction` import `002-mental-addition-exercise`'s `generateAdditionQuestion` and invert its output, or reimplement the same Grade 1–5 operand construction locally?

**Decision**: Reimplement the same Grade 1–5 operand construction locally in
`mental-subtraction/src/generate.ts`, producing `(operandA, operandB)` exactly as
`mental-addition/src/generate.ts` does per grade, then relabeling the result as
`minuend = operandA + operandB`, `subtrahend = operandB`, `correctDifference = operandA` — rather
than importing `@learncoreskills/mental-addition` and calling its
`generateAdditionQuestion(grade, seed)` to derive the same triple.

**Rationale**: Keeps `mental-subtraction` architecturally identical to `mental-multiplication` and
`mental-division` (each is a self-contained package depending only on `plugin-engine`, per
plan.md's Technical Context and the contracts' "no dependency on the sibling package" consumer
guarantee) rather than making subtraction the one package in this feature with a runtime dependency
on another exercise package. A future change to `002`'s internal generation strategy (still
producing the same `(operandA, operandB, correctSum)` shape) would otherwise silently ripple into
subtraction's question pool — reimplementing the same well-tested construction locally avoids that
coupling entirely, at the cost of ~40 lines of duplicated (but already-proven-correct, copy-pasted
with confidence) grade logic.

**Alternatives considered**:
- Add `@learncoreskills/mental-addition` as a runtime dependency of `mental-subtraction` and call
  `generateAdditionQuestion` directly — rejected: introduces the first cross-exercise-package
  dependency in the codebase, breaking the "each exercise plugin is independent" pattern every other
  package (addition, multiplication, division) already follows, for a savings of a few dozen lines
  in a low-risk, already-proven algorithm.
- Extract the shared Grade 1–5 operand-construction logic into `@learncoreskills/plugin-engine` (or a
  new shared package) and have both `mental-addition` and `mental-subtraction` call it — rejected
  for the same reason as research #2 (rng.ts): touches `002`'s already-shipped package outside this
  feature's scope, and is a `plugin-engine`-ownership decision this feature's FRs don't require.
