# Feature Specification: Mental Addition Exercise (First Exercise Plugin)

**Feature Branch**: `002-mental-addition-exercise`

**Created**: 2026-09-13

**Status**: Draft

**Input**: User description: "The first concrete exercise/game, used to validate the exercise plugin architecture end-to-end (question generation → answer → validation → scoring → mastery signal)."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Practice mental addition and see immediate feedback (Priority: P1)

As a child, I want to answer a short set of addition questions at a difficulty that matches what
I'm working on, and know right away whether I got each one right, so I can practice and improve.

**Why this priority**: This is the first end-to-end proof of the core loop
(Exercise → Answer → Feedback → Mastery → Next Exercise). Nothing else in Phase 1 can be
validated until this works.

**Independent Test**: Can be fully tested by running a 10-question session at a fixed grade and
observing correct/incorrect feedback after each answer, with no dependency on other exercises.

**Acceptance Scenarios**:

1. **Given** a session at Grade 1 (single-digit, no carrying), **When** the child answers a
   question correctly, **Then** the system shows immediate positive feedback and advances to the
   next question.
2. **Given** a session at any grade, **When** the child answers incorrectly, **Then** the system
   reveals the correct answer and advances — the child does not get a second attempt at the same
   question.
3. **Given** a completed 10-question session, **When** the last question is answered, **Then** the
   session ends and its results are available to the mastery engine.

---

### User Story 2 - Progress through addition difficulty grades (Priority: P2)

As a child, I want to be given questions at a grade that matches my current level, so the exercise
is neither too easy nor too hard.

**Why this priority**: Progressive difficulty (Constitution Principle III) is core to the product,
but is secondary to first proving the single-grade loop works (User Story 1).

**Independent Test**: Can be tested by requesting question generation at each of the 5 grades and
confirming generated questions match that grade's definition (digit count / carrying rule).

**Acceptance Scenarios**:

1. **Given** Grade 2 is requested, **When** a question is generated, **Then** it is a single-digit
   + single-digit addition that requires carrying (e.g. 7+8).
2. **Given** Grade 5 is requested, **When** a question is generated, **Then** it is a three-digit +
   two/three-digit addition that requires carrying.

---

### Edge Cases

- What happens if a session is abandoned partway through (fewer than 10 answers)? The signals
  already recorded for answered questions must still be usable by the mastery engine; there is no
  requirement to force session completion.
- What happens when a generated question would have a duplicate within the same session? Not
  explicitly restricted — repetition within a 10-question session is acceptable for MVP.
- What happens at the grade boundary (e.g. a sum of exactly 10 at Grade 1, which by definition
  requires carrying)? Grade 1 generation must only ever produce sums ≤ 9, so this case cannot occur
  by construction, not by runtime filtering.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST train the `math.addition.mental` competency using 5 difficulty grades:

  | Grade | Definition | Example |
  |---|---|---|
  | 1 | single-digit + single-digit, no carrying | 2+3 |
  | 2 | single-digit + single-digit, with carrying | 7+8 |
  | 3 | two-digit + one-digit, no carrying | 42+5 |
  | 4 | two-digit + two-digit, with carrying | 48+37 |
  | 5 | three-digit + two/three-digit, with carrying | 486+257 |

- **FR-002**: System MUST generate addition questions appropriate to a given grade, per the
  definitions in FR-001.
- **FR-003**: A session MUST consist of a fixed set of 10 questions, all generated at one grade
  (the grade currently recommended for that child).
- **FR-004**: System MUST accept a numeric answer per question.
- **FR-005**: System MUST validate each answer deterministically.
- **FR-006**: System MUST allow exactly one attempt per question: show correct/incorrect feedback
  immediately, reveal the correct answer if wrong, then auto-advance to the next question.
- **FR-007**: System MUST record time-to-answer per question silently (no visible countdown or
  timer shown to the child), to avoid adding pressure for young children while still collecting
  speed data for future use.
- **FR-008**: System MUST emit one mastery signal per answered question, per the shared contract
  in `specs/004-exercise-plugin-engine/spec.md`:
  `{ competencyId: "math.addition.mental", grade, correct, timeMs, timestamp, questionId }`.
- **FR-009**: Speed data captured in FR-007 MUST NOT affect the v1 mastery formula (see
  `specs/003-mastery-engine/spec.md`) but MUST be captured so a future formula can use it without
  a data migration.
- **FR-010**: This plugin MUST conform to the general exercise plugin contract in
  `specs/004-exercise-plugin-engine/spec.md` without redefining it.

### Key Entities

- **AdditionQuestion**: grade (1–5), operandA, operandB, correctSum, questionId.
- **AdditionSession**: 10 `AdditionQuestion` instances at one grade, plus the per-question
  mastery signals emitted as each is answered.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child can complete a 10-question session of mental addition at a given grade and
  see immediate per-question feedback for all 10 questions.
- **SC-002**: 100% of answered questions in a session produce a mastery signal consumed
  successfully by the mastery engine (per `specs/003-mastery-engine/spec.md`'s v1 formula).
- **SC-003**: Generated questions for a given grade match that grade's digit-count/carrying
  definition in FR-001 with zero exceptions observed in testing.

## Assumptions

- 10 questions per session and single-attempt-then-reveal feedback are the agreed MVP defaults;
  session length may be revisited once real usage data exists.
- Untimed (silently recorded) sessions are the agreed MVP default; a visible timer/countdown is
  deferred, not ruled out for later grades focused on fluency.

## Execution Architecture

Per `docs/architecture/decisions/0006-client-only-architecture.md`, question generation and
answer validation (FR-002, FR-005) run in-browser as `packages/exercises/mental-addition`,
implementing the plugin interface from `specs/004-exercise-plugin-engine/spec.md`. There is no
network call for any of this — the React app calls the package's functions directly and
assembles/stores the resulting mastery signal (FR-008) locally.

## Out of Scope

- UI/visual design of the exercise screen — see `docs/product/vision.md` ("Look & feel") for the
  target design intent (playful, game-like, grade 1–5 appropriate) once this is scoped.
- Other operations (subtraction, multiplication, etc.) — separate specs once this one is proven.

## Related

- `specs/001-competency-model/spec.md`
- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
