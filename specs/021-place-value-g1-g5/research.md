# Phase 0 Research: Place Value Mastery Tracking (Grades 1-5)

No `NEEDS CLARIFICATION` markers remained in the Technical Context. The items below are the
technical decisions made while grounding the plan in the actual `../app` codebase, reusing the
precedents established in spec 020 (number-sense-g1-g5).

## Decision: every new competency gets `gradeCount: 5`, none reuses a single-level pattern

**Decision**: All four new competencies set `targetGrade` to their framework introduction grade
(1, 3, 4, or 5) and `gradeCount: 5`.

**Rationale**: Same reasoning as spec 020's research.md #1 — Constitution Principle III's
single-difficulty-level exemption applies only to the baseline tier below Grade 1. All four
competencies here are positioned within the Grade 1-5 scale, so each exposes a real internal
difficulty ramp. `gradeCount: 5` is chosen uniformly (rather than place-value-understanding's
natural 5-stage framework ramp being a coincidence) — it happens to match this area's own
documented grade span (G1-G5) for the one competency that genuinely ramps across all five grades,
and is used as the standard default ramp length for the other three single-framework-grade
competencies, consistent with spec 020's precedent for its own single-framework-grade
competencies.

**Alternatives considered**: None new — this is a direct re-application of spec 020's decision,
not a fresh design choice.

## Decision: `place-value-understanding` and `rounding-numbers` use `"choice"` exclusively; the two powers-of-ten modules use `"equation"` exclusively

**Decision**: Unlike spec 020 (which needed a wiring-layer workaround — reframing natural-language
prompts as bare arithmetic — for several of its modules), this feature avoids that mismatch
entirely by choosing, per module, whichever presentation kind is a natural fit for every one of
its questions:

- **place-value-understanding**: every question is `"choice"` — "what is the value of digit X" and
  "which number has these place values" both read naturally as a small set of tappable options,
  and neither has an unambiguous single bare expression to show as an `"equation"`.
- **rounding-numbers**: every question is `"choice"` — presenting a small set of plausible rounded
  values to pick from also sidesteps needing to render "round half up" as an equation, and removes
  any risk of a free-text/typed-number answer disagreeing with the intended rounding convention
  through a formatting quirk (e.g. "600" vs "600.0").
- **add-subtract-powers-of-ten** and **multiply-divide-by-powers-of-ten**: every question is
  `"equation"` — these are genuinely bare arithmetic expressions (e.g. `"437 + 100"`,
  `"47 × 100"`), identical in shape to the existing mental-arithmetic exercises, so `"equation"`
  is the natural, unmodified fit with no wiring-layer reframing needed.

**Rationale**: Choosing the presentation per-module up front (rather than mixing kinds within one
module and reconciling at the wiring layer, as several of spec 020's modules had to) keeps this
feature's `apps/web/src/exercises.ts` wiring a straight, uniform map for every one of the four new
`ExerciseDefinition`s — no per-question-kind branching, no regex-parsing of prompt text, no
derived-from-numericAnswer reframing. This is possible here specifically because B2's skills split
cleanly into "compare/identify" (choice) and "compute" (equation) groups, unlike some of B1's
skills which mixed a yes/no judgment with a numeric-answer task inside one competency.

**Alternatives considered**:
- Mixing kinds within `place-value-understanding` (e.g. a typed-number "decompose" question
  alongside a choice-based "digit value" question), matching spec 020's mixed-kind modules:
  rejected — a "compose the number from these place values" question is just as expressible as a
  small multiple-choice set (candidate numbers, one correct), so there is no forced skill/format
  mismatch here worth the added wiring complexity.

## Decision: four competency ids, all under the existing `place-value` radar area

**Decision**: New competency ids follow the existing `math.<areaKey>.<qualifier>` convention:

| Skill (framework B2) | Competency id | Area | `targetGrade` | `gradeCount` | Module (plugin) |
|---|---|---|---|---|---|
| Digit value / composing a number by place, ramping tens→millions→decimals | `math.place-value.understanding` | place-value | 1 | 5 | place-value-understanding |
| Instantly +/- 1, 10, 100, 1,000 | `math.place-value.powers-of-ten` | place-value | 3 | 5 | place-value-powers-of-ten |
| Rounding whole numbers and decimals | `math.place-value.rounding` | place-value | 4 | 5 | place-value-rounding |
| Multiplying/dividing by 10, 100, 1,000 | `math.place-value.multiply-divide-ten` | place-value | 5 | 5 | place-value-multiply-divide-ten |

The `place-value` area already exists in `mathematicsAreas` (`curriculum.ts`) — it was added
alongside `number-sense` back in spec 012/013 as a placeholder area with no competencies yet; this
feature is what first populates it.

**Rationale**: Reusing the existing area means `computeMathematicsAreaProgress` and the radar
components need zero changes — the area lookup, averaging, and "not-applicable-at-grade" logic
are already generic over whatever competencies exist at whatever `targetGrade` is selected.

**Alternatives considered**:
- Splitting `place-value-understanding`'s five grades into five separate single-grade
  competencies: rejected — the spec's FR-002 and Assumptions section explicitly treat this as one
  ramping skill, matching how the existing mental-arithmetic competencies and spec 020's
  `counting-and-number-range` competency treat a single skill as ramping across grades via
  internal difficulty levels rather than fragmenting it into five unrelated competencies.

## Decision: rounding uses a fixed "round half up" tie-break, tested directly

**Decision**: `place-value-rounding`'s generator never leaves the round-half-up convention
implicit — any number placed exactly halfway between two rounding targets is rounded up by
construction, and this rule is directly unit-tested (not just relied upon via `Math.round`'s
platform behavior, which differs for negative numbers — irrelevant here since this competency
never generates negative numbers, but worth pinning down explicitly per spec.md FR-010/Edge
Cases).

**Rationale**: FR-010 requires exactly one defensible correct answer per question; leaving the
tie-break to an unstated implementation detail would make a future refactor able to silently
change which answers count as correct.

**Alternatives considered**: Avoid generating any halfway case at all: rejected — halfway cases
("round 25 to the nearest 10") are a standard, expected part of teaching rounding, and the
framework's own skill description doesn't exclude them; excluding them would under-cover the
skill.

## Decision: no new prerequisite wiring

**Decision**: None of the four new competencies gets a `prerequisiteIds` entry, matching spec
020's decision for the same reasons (no obvious same-topic predecessor/successor among existing
competencies, and `prerequisiteIds` is a soft, non-blocking signal that shouldn't be added without
a clear product reason).

**Alternatives considered**: None new — direct re-application of spec 020's decision.
