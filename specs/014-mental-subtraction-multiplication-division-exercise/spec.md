# Feature Specification: Mental Subtraction, Multiplication & Division Exercises

**Feature Branch**: `014-mental-subtraction-multiplication-division-exercise`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "Add mental multiplication and division exercises, mirroring the
structure and conventions of specs/002-mental-addition-exercise (same plugin contract from
specs/004-exercise-plugin-engine, same no-timer/no-pressure child UX constraints, same
mastery-engine integration). Cover both multiplication and division as one feature since they are
natural inverses and share fact-family content (e.g. times tables and their corresponding division
facts). Scope: basic mental multiplication and division facts appropriate for the early curriculum
levels (e.g. single-digit multiplication/times tables and corresponding division facts without
remainders initially) — do not scope in long multiplication/division algorithms, decimals, or
fractions." Extended: "Add subtraction to the same feature too, so all four basic operations
(addition, subtraction, multiplication, division) exist together" — subtraction mirrors
`002-mental-addition-exercise`'s fact families (minuend = subtrahend + difference) the same way
division mirrors multiplication's (dividend = divisor × quotient), so it is folded into this
feature as a third exercise plugin rather than a separate spec.

## Clarifications

### Session 2026-09-15

- Q: For Grade 5, what's the upper bound on the single-digit factor/divisor, given the original
  range (11–20 × single-digit) could produce three-digit products like 20×9=180, contradicting the
  edge case claiming grade 5 cannot overflow into three-digit values? → A: Allow grade 5
  products/dividends up to three digits (max 20×9=180); the "no three-digit overflow" edge case was
  incorrect and is removed/corrected.
- Q: Should the trivial ×0 and ×1 facts (and their zero/identity division counterparts, e.g. 0÷5,
  5÷1) be generated within grades 1–4, or excluded from those times-table grades? → A: Include 0 and
  1 — every grade's factor/divisor pool includes 0 and 1 as normal, valid facts a child must also
  recall; no special-casing is needed in the generator.

Subtraction's grade definitions were not a new design decision requiring clarification: they reuse
`002-mental-addition-exercise`'s already-shipped, already-tested Grade 1–5 operand ranges unchanged
(see FR-001a), so no new ambiguity was introduced by folding subtraction into this feature.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Practice mental subtraction and see immediate feedback (Priority: P1) 🎯 MVP

As a child, I want to answer a short set of subtraction questions at a difficulty that matches what
I'm working on, and know right away whether I got each one right, so I can practice and improve.

**Why this priority**: Subtraction is the next operation in the curriculum sequence immediately
after addition (its direct inverse), and reuses addition's already-proven, already-shipped grade
definitions unchanged — the lowest-risk, highest-value story to deliver first among the three
operations in this feature.

**Independent Test**: Can be fully tested by running a 10-question subtraction session at a fixed
grade and observing correct/incorrect feedback after each answer, with no dependency on the
multiplication or division exercises.

**Acceptance Scenarios**:

1. **Given** a subtraction session at Grade 1 (single-digit minuend, no borrowing), **When** the
   child answers a question correctly, **Then** the system shows immediate positive feedback and
   advances to the next question.
2. **Given** a subtraction session at any grade, **When** the child answers incorrectly, **Then**
   the system reveals the correct answer and advances — the child does not get a second attempt at
   the same question.
3. **Given** a completed 10-question subtraction session, **When** the last question is answered,
   **Then** the session ends and its results are available to the mastery engine.

---

### User Story 2 - Practice mental multiplication and see immediate feedback (Priority: P2)

As a child, I want to answer a short set of multiplication (times-table) questions at a difficulty
that matches what I'm working on, and know right away whether I got each one right, so I can
practice and improve.

**Why this priority**: Multiplication facts are the foundation the division exercise's fact
families are built from (User Story 3). It follows subtraction in the curriculum sequence,
following the same proven core loop
(Exercise → Answer → Feedback → Mastery → Next Exercise).

**Independent Test**: Can be fully tested by running a 10-question multiplication session at a
fixed grade and observing correct/incorrect feedback after each answer, with no dependency on the
subtraction or division exercises.

**Acceptance Scenarios**:

1. **Given** a multiplication session at Grade 1 (factors 0–2), **When** the child answers a
   question correctly, **Then** the system shows immediate positive feedback and advances to the
   next question.
2. **Given** a multiplication session at any grade, **When** the child answers incorrectly, **Then**
   the system reveals the correct answer and advances — the child does not get a second attempt at
   the same question.
3. **Given** a completed 10-question multiplication session, **When** the last question is
   answered, **Then** the session ends and its results are available to the mastery engine.

---

### User Story 3 - Practice mental division and see immediate feedback (Priority: P3)

As a child, I want to answer a short set of division questions — built from the same fact families
as the times tables I've been practicing — and know right away whether I got each one right, so I
can practice and improve.

**Why this priority**: Division is the natural inverse of multiplication and reuses its fact
families, but is a distinct competency a child practices and masters separately. It follows
multiplication rather than shipping before it.

**Independent Test**: Can be fully tested by running a 10-question division session at a fixed grade
and observing correct/incorrect feedback after each answer, independent of whether a subtraction or
multiplication session has been run in the same sitting.

**Acceptance Scenarios**:

1. **Given** a division session at Grade 1 (divisors 0–2, no remainders), **When** the child answers
   a question correctly, **Then** the system shows immediate positive feedback and advances to the
   next question.
2. **Given** a division session at any grade, **When** the child answers incorrectly, **Then** the
   system reveals the correct answer and advances — the child does not get a second attempt at the
   same question.
3. **Given** a completed 10-question division session, **When** the last question is answered,
   **Then** the session ends and its results are available to the mastery engine.

---

### User Story 4 - Progress through multiplication and division difficulty grades together (Priority: P4)

As a child, I want to be given multiplication and division questions at a grade that matches my
current level for each operation, so neither exercise is too easy or too hard, and so a division
question always "feels like" the times table I've been practicing.

**Why this priority**: Progressive difficulty (Constitution Principle III) is core to the product,
but is secondary to first proving each single-grade loop works (User Stories 1–3). Subtraction's
grade-correctness is not part of this story — it reuses addition's already-proven Grade 1–5
construction unchanged (verified as part of User Story 1 itself), so there is nothing new to
cross-check there. Multiplication and division, by contrast, are two brand-new packages whose
fact-family agreement per grade only becomes checkable once both exist.

**Independent Test**: Can be tested by requesting question generation at each of the 5 grades for
both multiplication and division and confirming generated questions match that grade's fact-family
definition.

**Acceptance Scenarios**:

1. **Given** multiplication Grade 3 is requested, **When** a question is generated, **Then** both
   factors are drawn from the 0–10 times-table range (e.g. 6×8).
2. **Given** division Grade 3 is requested, **When** a question is generated, **Then** it is an
   exact-division fact drawn from the 0–10 times-table family (e.g. 48÷6), with no remainder.

---

### Edge Cases

- What happens if a session is abandoned partway through (fewer than 10 answers)? Same as addition:
  the signals already recorded for answered questions must still be usable by the mastery engine;
  there is no requirement to force session completion. Applies to all three operations.
- What happens when a generated question would have a duplicate within the same session? Not
  explicitly restricted — repetition within a 10-question session is acceptable for MVP, matching
  the addition exercise's precedent. Applies to all three operations.
- Can a subtraction question ever have a negative difference? No — subtraction questions are
  generated from the same addition fact families as `002-mental-addition-exercise` (minuend =
  subtrahend + difference, both non-negative by construction), so the difference is always a
  non-negative integer, by construction, not by runtime filtering.
- Can a division question ever have a divisor of 0? No — division questions are generated from
  exact multiplication fact families (dividend = divisor × quotient), and 0 MUST NEVER be generated
  as a divisor, by construction, not by runtime filtering. This holds even though 0 and 1 are
  otherwise valid factors/quotients (e.g. 0÷5=0 and 5÷1=5 are both valid grade questions) — the
  restriction is on 0 as the divisor specifically, not on 0 or 1 appearing anywhere in a question.
- Can a division question have a non-integer or remainder result? No — v1 division questions are
  restricted to exact fact-family division; remainders are out of scope (see Out of Scope).
- What happens at the grade 5 boundary (two-digit × single-digit multiplication, and its inverse)?
  Unlike grades 1–4, grade 5 results MAY be up to three digits (e.g. 18×9=162) — this is expected
  mental-math ceiling content at grade 5, not an error, and generation MUST stay within the range
  defined in FR-001 (two-digit factor 11–20 × single-digit factor 0–9, max 180).
- What happens at subtraction's grade boundaries (borrowing forced/not forced, per addition's
  existing Grade 1–5 rules)? Identical behavior to `002-mental-addition-exercise`'s own edge cases
  (e.g. Grade 1 never needs borrowing, by construction) — this feature does not change that
  construction, only relabels its output as a subtraction fact (see FR-001a).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001a**: System MUST train the `math.subtraction.mental` competency using the same 5
  difficulty grades `002-mental-addition-exercise` FR-001 already defines for
  `math.addition.mental`, unchanged, reinterpreted as subtraction facts (minuend = subtrahend +
  difference, i.e. the inverse of that spec's `operandA + operandB = correctSum`):

  | Grade | Definition (mirrors addition's, unchanged) | Example (inverse of addition's) |
  |---|---|---|
  | 1 | single-digit − single-digit, no borrowing | 5−3=2 (inverse of 2+3=5) |
  | 2 | single-digit − single-digit, with borrowing | 15−8=7 (inverse of 7+8=15) |
  | 3 | two-digit − one-digit, no borrowing | 47−5=42 (inverse of 42+5=47) |
  | 4 | two-digit − two-digit, with borrowing | 85−37=48 (inverse of 48+37=85) |
  | 5 | three-/four-digit − two/three-digit, with borrowing | 743−257=486 (inverse of 486+257=743) |

- **FR-001b**: System MUST train two further competencies — `math.multiplication.mental` and
  `math.division.mental` — each via its own 5-grade difficulty scale. Division grades MUST mirror the
  fact family of the same-numbered multiplication grade and MUST be restricted to exact division
  (no remainders):

  | Grade | Multiplication definition | Example | Division definition (same fact family) | Example |
  |---|---|---|---|---|
  | 1 | factors 0–2 | 2×3 | dividend/divisor pairs from factors 0–2 | 6÷2 |
  | 2 | factors 0–5 | 4×5 | dividend/divisor pairs from factors 0–5 | 20÷5 |
  | 3 | factors 0–10 (core times tables) | 6×8 | dividend/divisor pairs from factors 0–10 | 48÷6 |
  | 4 | factors 0–12 (extended times tables) | 9×11 | dividend/divisor pairs from factors 0–12 | 99÷9 |
  | 5 | two-digit (11–20) × single-digit (0–9); result MAY be up to three digits (max 20×9=180) | 14×3, 18×9=162 | dividend/divisor pairs from the same grade 5 fact family (dividend up to three digits) | 42÷3, 162÷9 |

- **FR-002**: System MUST generate subtraction, multiplication, and division questions appropriate
  to a given grade, per the definitions in FR-001a/FR-001b, for each operation respectively.
- **FR-003**: System MUST generate division questions appropriate to a given grade, per the
  definitions in FR-001b, drawing only from fact pairs where `dividend = divisor × quotient` so the
  result is always an exact integer with no remainder, and MUST NEVER generate a divisor of 0.
  System MUST generate subtraction questions drawing only from fact pairs where
  `minuend = subtrahend + difference`, so the difference is always a non-negative integer.
- **FR-004**: A session for any one of the three operations MUST consist of a fixed set of 10
  questions, all generated at one grade (the grade currently recommended for that child for that
  operation's competency). Sessions for the three competencies are independent — a single session
  MUST NOT mix questions from more than one operation.
- **FR-005**: System MUST accept a numeric answer per question, for all three operations.
- **FR-006**: System MUST validate each answer deterministically, for all three operations.
- **FR-007**: System MUST allow exactly one attempt per question, for all three operations: show
  correct/incorrect feedback immediately, reveal the correct answer if wrong, then auto-advance to
  the next question.
- **FR-008**: System MUST record time-to-answer per question silently (no visible countdown or
  timer shown to the child), for all three operations, matching the addition exercise's precedent
  (`specs/002-mental-addition-exercise/spec.md` FR-007).
- **FR-009**: System MUST emit one mastery signal per answered question, per the shared contract in
  `specs/004-exercise-plugin-engine/spec.md`:
  `{ competencyId, grade, correct, timeMs, timestamp, questionId }`, where `competencyId` is
  `math.subtraction.mental`, `math.multiplication.mental`, or `math.division.mental` depending on
  which session produced it.
- **FR-010**: Speed data captured in FR-008 MUST NOT affect the v1 mastery formula (see
  `specs/003-mastery-engine/spec.md`) but MUST be captured so a future formula can use it without a
  data migration.
- **FR-011**: All three exercise plugins MUST conform to the general exercise plugin contract in
  `specs/004-exercise-plugin-engine/spec.md` without redefining it.
- **FR-012**: The `math.division.mental` competency MUST declare `math.multiplication.mental` as a
  prerequisite, and the `math.subtraction.mental` competency MUST declare `math.addition.mental` as
  a prerequisite, per the competency model's prerequisite mechanism
  (`specs/001-competency-model/spec.md` FR-005). Per that same rule, these MUST remain soft
  recommendation hints only and MUST NEVER hard-block a child from attempting subtraction or
  division directly.

### Key Entities

- **SubtractionQuestion**: grade (1–5), minuend, subtrahend, correctDifference, questionId.
  Constructed so `minuend = subtrahend + correctDifference` for the grade's fact family (mirrors
  `002-mental-addition-exercise`'s `AdditionQuestion` construction, inverted).
- **SubtractionSession**: 10 `SubtractionQuestion` instances at one grade, plus the per-question
  mastery signals emitted as each is answered.
- **MultiplicationQuestion**: grade (1–5), factorA, factorB, correctProduct, questionId.
- **MultiplicationSession**: 10 `MultiplicationQuestion` instances at one grade, plus the
  per-question mastery signals emitted as each is answered.
- **DivisionQuestion**: grade (1–5), dividend, divisor, correctQuotient, questionId. Constructed so
  `dividend = divisor × correctQuotient` for the grade's fact family, with `divisor` never 0.
- **DivisionSession**: 10 `DivisionQuestion` instances at one grade, plus the per-question mastery
  signals emitted as each is answered.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child can complete a 10-question session of mental subtraction at a given grade and
  see immediate per-question feedback for all 10 questions.
- **SC-002**: A child can complete a 10-question session of mental multiplication at a given grade
  and see immediate per-question feedback for all 10 questions.
- **SC-003**: A child can complete a 10-question session of mental division at a given grade and see
  immediate per-question feedback for all 10 questions.
- **SC-004**: 100% of answered questions across all three sessions produce a mastery signal
  consumed successfully by the mastery engine (per `specs/003-mastery-engine/spec.md`'s v1
  formula).
- **SC-005**: Generated questions for a given grade and operation match that grade's fact-family
  definition in FR-001a/FR-001b with zero exceptions observed in testing; zero generated division
  questions have a divisor of 0 or a non-exact quotient; zero generated subtraction questions have
  a negative difference.

## Assumptions

- 10 questions per session and single-attempt-then-reveal feedback are reused unchanged from the
  addition exercise's agreed MVP defaults, for all three operations.
- Untimed (silently recorded) sessions are reused unchanged from the addition exercise's agreed MVP
  default, for all three operations.
- Subtraction's 5 grades reuse `002-mental-addition-exercise`'s already-shipped Grade 1–5 operand
  construction unchanged (FR-001a) — no new digit-count/borrowing rule is introduced by this
  feature.
- Times tables 0–12 (grades 1–4) are the agreed curriculum-standard scope for the core
  multiplication/division facts; grade 5 extends to two-digit (11–20) × single-digit as the mental
  (non-written-algorithm) extension step, consistent with keeping long multiplication/division
  algorithms out of scope.
- Division questions are restricted to exact (remainder-free) results in v1; division with
  remainders is deferred, not ruled out, for a later grade or spec.
- Subtraction, multiplication, and division are tracked as three separate competencies with
  independent mastery and grade progression (mirroring how `math.addition.mental` is a single
  competency) rather than combined competencies, so each can be recommended and progressed
  independently by the daily-practice/recommendation logic.

## Execution Architecture

Per `docs/architecture/decisions/0006-client-only-architecture.md`, question generation and answer
validation (FR-002, FR-003, FR-006) run in-browser as `packages/exercises/mental-subtraction`,
`packages/exercises/mental-multiplication`, and `packages/exercises/mental-division`, each
implementing the plugin interface from `specs/004-exercise-plugin-engine/spec.md`. There is no
network call for any of this — the React app calls each package's functions directly and
assembles/stores the resulting mastery signal (FR-009) locally.

## Out of Scope

- UI/visual design of the exercise screens — see `docs/product/vision.md` ("Look & feel") for the
  target design intent, as with the addition exercise.
- Division with remainders — deferred to a later spec.
- Long multiplication/division algorithms (written column methods) — mental fact recall only.
- Decimals, fractions, and percentages applied to any of the three operations.
- Sessions that mix questions from more than one operation together.
- Other operations beyond addition (already shipped), subtraction, multiplication, and division —
  separate specs, per the addition exercise's precedent.

## Related

- `specs/001-competency-model/spec.md`
- `specs/002-mental-addition-exercise/spec.md`
- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
