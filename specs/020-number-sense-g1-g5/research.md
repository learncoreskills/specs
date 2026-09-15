# Phase 0 Research: Number Sense Mastery Tracking (Grades 1-5)

No `NEEDS CLARIFICATION` markers remained in the Technical Context. The items below are the
technical decisions made while grounding the plan in the actual `../app` codebase, including one
correction made mid-spec (see spec.md's requirements checklist Notes) after reading the real data
model.

## Decision: every new competency gets `gradeCount > 1`; none reuses the baseline single-level pattern

**Decision**: All eight new competencies set `targetGrade` to their framework introduction grade
(1, 4, or 5) and `gradeCount` to a small integer > 1 (4 or 5 — see the per-module table below),
never `gradeCount: 1`.

**Rationale**: Constitution Principle III's single-difficulty-level exemption applies only to a
competency positioned at the baseline tier below Grade 1 (`targetGrade: "P"`, per v1.7.0). All
eight new competencies here are positioned within the Grade 1-5 scale (their `targetGrade` is a
number), so each MUST expose multiple difficulty tiers, exactly like the four existing arithmetic
competencies (`targetGrade: 1`, `gradeCount: 5`) despite those also being "introduced" at a single
framework grade. `targetGrade` records *where the competency is grouped for radar/report display
and which grade's framework text it corresponds to*; `gradeCount` is a separate, independent axis
— *how many internal, auto-adapting difficulty levels the topic exposes* — consumed by
`computeCompetencyMastery` (averages across `1..gradeCount`) and `deriveTopicGrade`
(`packages/core/mastery-engine/src/topic-grade.ts`, auto-progresses a topic's own level up/down
based on rolling performance, independent of the child's school grade). Confirmed by reading
`packages/core/competency-model/src/types.ts`, `apps/web/src/curriculum.ts`'s four arithmetic
competency declarations, and `topic-grade.ts`'s `gradeCount <= 1` short-circuit (which explicitly
exists only for "a baseline-tier skill").

**Alternatives considered**:
- Model the five single-framework-grade skills (skip-counting, odd-and-even, ordinal-numbers,
  negative-numbers, primes-factors-multiples, square-numbers, roman-numerals) as `gradeCount: 1`,
  matching the framework's single-grade tag: rejected — this was the spec's initial draft and it
  directly violates Principle III (confirmed by reading the constitution text, not just its
  changelog), and would silently opt these seven competencies out of the automatic per-topic grade
  progression (spec 019) that every other Grade 1-5 competency participates in.

## Decision: no changes to `@learncoreskills/plugin-engine`, `@learncoreskills/mastery-engine`, or any UI component

**Decision**: All eight new packages implement the existing `Plugin<TQuestion, TAnswer>` contract
as-is. No change to `GradePicker.tsx` (already resolves each exercise's grade via
`deriveTopicGrade` whenever `competency.gradeCount > 1`, generically — confirmed by reading its
current implementation, which post-dates spec 017's research and already handles this feature's
exact shape with zero special-casing), `PracticeSession.tsx`, `AdvancementReport.tsx`,
`mathematicsRadar.ts`, or `GradeSelector.tsx` — all of these already iterate `allCompetencies`
generically over `targetGrade`/`gradeCount`.

**Rationale**: Principle V forbids a new exercise requiring changes to the core engine or any
other plugin. Unlike spec 017 (which needed the `presentation` field added because baseline
answers weren't numeric-equation-shaped), every new question type here fits one of the two
presentation kinds that already exist post-017 (see next decision), so there is zero app-layer
generalization work this time, only new content.

**Alternatives considered**: none — this is a direct re-verification of Principle V compliance
against the current (post-017, post-019) codebase, not a design choice with real alternatives.

## Decision: reuse the existing `equation` and `choice` presentation kinds for every new question type

**Decision**: No new `QuestionPresentation` kind. Mapping:

| Module | Presentation | Notes |
|---|---|---|
| counting-and-number-range | `equation` | Prompt string (e.g. `"47, 48, __?"` or `"What comes after 47?"`) with a typed numeric answer — `equation`'s field is free-form prompt text, not literally an arithmetic expression, exactly as the existing baseline-counting module already uses it for emoji-object prompts. |
| skip-counting | `equation` | Sequence-continuation prompt, typed numeric answer. |
| odd-and-even | `choice` | Two options ("odd"/"even"). |
| ordinal-numbers | `choice` | 2-4 ordinal-position options. |
| negative-numbers | `equation` or `choice` (mixed by internal question type) | Number-line position questions are typed numeric (`equation`); comparison questions ("which is colder, -3° or -8°?") are `choice`. |
| primes-factors-multiples | `choice` for prime-identification, `equation` for factor/multiple-finding | Mirrors how the skill itself mixes a yes/no judgment with a numeric-answer task. |
| square-numbers | `choice` for recognition, `equation` for recall ("what is 7 squared?") | |
| roman-numerals | `choice` for reading (pick the matching Arabic numeral or vice versa) | Avoids requiring free-text Roman-numeral typing/parsing. |

**Rationale**: `equation`'s `equation: string` field is already used generically as "the prompt
string for a typed-numeric-answer question" (confirmed in the shipped baseline-counting-quantities
exercise, which renders emoji counts through it, not an arithmetic expression), and `choice`
already supports an arbitrary small option set with string labels. Between the two, every new
question type maps cleanly with no gaps, so introducing a third kind would add surface area
Principle V's plugin-architecture goal doesn't require.

**Alternatives considered**:
- A dedicated presentation kind for Roman numerals (e.g. free-text string matching): rejected —
  free-text answer validation (case sensitivity, whitespace) is a new failure class `choice`
  avoids entirely, and multiple-choice is developmentally appropriate for the target age band.

## Decision: eight competency ids, mapped to existing mathematics radar areas

**Decision**: New competency ids follow the existing `math.<areaKey>.<qualifier>` convention:

| Skill (framework B1) | Competency id | Area | `targetGrade` | `gradeCount` | Module (plugin) |
|---|---|---|---|---|---|
| Counts/reads/writes/orders numbers, range ramping 100→1M | `math.number-sense.counting-range` | number-sense | 1 | 4 | number-sense-counting-range |
| Counts in 2s, 5s, 10s | `math.number-sense.skip-counting` | number-sense | 1 | 5 | number-sense-skip-counting |
| Odd and even | `math.number-sense.odd-even` | number-sense | 1 | 5 | number-sense-odd-even |
| Ordinal numbers | `math.number-sense.ordinals` | number-sense | 1 | 5 | number-sense-ordinals |
| Negative numbers | `math.number-sense.negative-numbers` | number-sense | 4 | 5 | number-sense-negative-numbers |
| Primes, factors, common multiples | `math.number-sense.primes-factors` | number-sense | 5 | 5 | number-sense-primes-factors |
| Square numbers to 12×12 | `math.number-sense.squares` | number-sense | 5 | 5 | number-sense-squares |
| Roman numerals to 1,000 | `math.number-sense.roman-numerals` | number-sense | 5 | 5 | number-sense-roman-numerals |

The `number-sense` area already exists in `mathematicsAreas` (`curriculum.ts`, introduced by spec
017 for the four baseline number-sense skills) — no new area needed.

**Rationale**: `gradeCount: 4` for counting-range mirrors the framework's own four documented range
tiers (100/1,000/10,000/1,000,000 at G1-G4) exactly, the same way arithmetic's `gradeCount: 5`
mirrors its five documented grade tiers. The other seven use `gradeCount: 5`, matching the
product's existing default ramp length, since the framework doesn't itself subdivide them and a
5-level ramp is the established precedent for a single skill with room to deepen.

**Alternatives considered**:
- One shared `math.number-sense.*` competency per module grouping multiple skills (mirroring how
  baseline's `counting-quantities` module covered four skills): rejected — unlike the ten baseline
  skills (which the spec explicitly required grouped, FR-003 of spec 017), spec 020's FR-002
  defines the eight groupings as the final competency boundaries already, one skill family per
  competency; no further collapsing was requested or would improve mastery-signal clarity (mixing
  e.g. skip-counting and odd-even into one competency would blur which specific skill a low score
  reflects).

## Decision: no new prerequisite wiring

**Decision**: None of the eight new competencies gets a `prerequisiteIds` entry, and no existing
competency gains one of these eight as a prerequisite.

**Rationale**: Unlike spec 017 (where concrete-addition-subtraction had an obvious same-topic
Grade-1 successor), none of these eight number-sense skills has an equally obvious same-topic
successor/predecessor among existing competencies — inventing one would be a product decision
beyond this spec's FRs, not a technical necessity.

**Alternatives considered**: Chaining `counting-and-number-range` as a soft prerequisite of the
other seven: rejected — `prerequisiteIds` is a "MUST NEVER be a hard gate" soft signal only
(`competency-model/src/types.ts`), and per spec 020's User Story 1 (FR-003), every module must be
independently selectable with no ordering assumption; adding unrequested prerequisite edges risks
implying an ordering the spec doesn't ask for.
