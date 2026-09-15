# Feature Specification: Mastery Engine

**Feature Branch**: `003-mastery-engine`

**Created**: 2026-09-13

**Status**: Draft

**Input**: User description: "Defines how the system estimates whether a child has mastered a competency, producing the per-competency mastery percentages shown to parents/children."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See a trustworthy mastery percentage (Priority: P1)

As a parent or child, I want to see a mastery percentage per competency that reflects sustained
performance rather than a lucky streak, so I can trust it as a real measure of progress.

**Why this priority**: Per Constitution Principle II (Mastery Over Completion), this is the
signal the entire product's value proposition depends on. Without it, "100% mastery" is
meaningless.

**Independent Test**: Can be fully tested by feeding a synthetic sequence of mastery signals for
one competency into the formula and asserting the resulting percentage matches the expected
calculation.

**Acceptance Scenarios**:

1. **Given** fewer than 5 recorded attempts at a grade, **When** mastery is computed, **Then** that
   grade reports "not started" rather than a numeric percentage.
2. **Given** 10 attempts at a grade with 9 correct, **When** mastery is computed, **Then** that
   grade reports 90% and is flagged as "mastered" (per the ≥90% threshold).
3. **Given** a competency with 5 grades where only 2 have been attempted, **When** overall
   competency mastery is computed, **Then** the 3 unattempted grades count as 0%, not as excluded
   from the average.

---

### User Story 2 - Prioritize weaknesses for practice (Priority: P2)

As the daily-practice feature, I need to identify which competencies have the lowest mastery, so
I can recommend what a child should practice next.

**Why this priority**: Feeds `specs/005-daily-practice/spec.md`; secondary to first having a
mastery number to prioritize by (User Story 1).

**Independent Test**: Can be tested by computing mastery for several mock competencies and
confirming the lowest-mastery ones are correctly identifiable by sorting.

**Acceptance Scenarios**:

1. **Given** mastery percentages for multiple competencies, **When** the weakest are requested,
   **Then** they are returned ordered from lowest to highest mastery.

---

### Edge Cases

- What happens when a child has zero recorded attempts for a competency at all? Every grade reports
  "not started" and overall competency mastery is 0%, not undefined/null.
- What happens when more than 10 attempts exist at a grade? Only the most recent 10 are used in the
  v1 formula — older attempts do not keep influencing the number forever.
- What happens if the mastery calculation is run twice on the same signal log? It MUST return the
  same result both times (determinism, per Constitution Principle VI).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST maintain a mastery value (0–100%) per competency per child.
- **FR-002**: Mastery MUST reflect sustained, reliable performance — not a single correct streak
  or one-time pass.
- **FR-003**: System MUST be able to rank a child's competencies by mastery to surface weaknesses,
  consumed by `specs/005-daily-practice/spec.md`.
- **FR-004**: Mastery calculation inputs MUST come from the append-only mastery-signal log defined
  in `specs/004-exercise-plugin-engine/spec.md`
  (`{ competencyId, grade, correct, timeMs, timestamp, questionId }`), never from a mutable
  aggregate that can't be recomputed from history.
- **FR-005**: Mastery calculation MUST be deterministic and covered by tests, per the
  Determinism & Testability principle.
- **FR-006**: System MUST expose mastery data in a shape suitable for a radar/spider-chart
  visualization (one value per competency); the chart itself is a UI concern, not part of this
  spec.
- **FR-007** *(v1 formula — explicit placeholder, see Assumptions)*: Per grade, mastery MUST be
  computed as accuracy over the last `min(10, attempts)` answers at that grade, with fewer than 5
  attempts reporting "not started" rather than a percentage.
- **FR-008** *(v1 formula)*: Per competency, mastery MUST be the average of its per-grade
  percentages from FR-007, treating an unattempted grade as 0% — so reaching 100% requires
  mastering every grade, not just the easiest one.
- **FR-009** *(v1 formula)*: A grade MUST be considered "mastered" at ≥90% accuracy over its last
  10 attempts.
- **FR-010** *(v1 formula)*: The v1 formula MUST NOT apply any decay/forgetting to a stored
  percentage over time — it only changes in response to new attempts.

### Key Entities

- **MasterySignal**: as defined in `specs/004-exercise-plugin-engine/spec.md` — the only input to
  this engine.
- **GradeMastery**: competencyId, grade, percentage or "not started", attempt count considered.
- **CompetencyMastery**: competencyId, overall percentage (average of its GradeMastery values).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Given the same signal log, the mastery calculation returns identical results on
  every run (100% reproducibility in tests).
- **SC-002**: A child's weakest competencies can be correctly ranked and retrieved for the daily
  practice feature.
- **SC-003**: Mastery for a competency reaches 100% only when every one of its grades independently
  meets the ≥90%-over-last-10 threshold.

## Assumptions

- **v1 formula is an explicit placeholder.** The real algorithm — including any decay/forgetting
  model, the rigor of required sample size, and speed/consistency weighting — is deferred until
  real Phase 1 exercise data exists to validate against. FR-007 through FR-010 exist so the
  product's core loop and mastery visualization are demonstrably working in Phase 1, and are
  expected to be replaced without any change to the underlying signal log (FR-004) or its
  consumers.
- Speed and consistency are captured in the signal log now specifically so the real algorithm can
  use them later without a data migration.

## Execution Architecture

Per `docs/architecture/decisions/0006-client-only-architecture.md`, this calculation runs
in-browser as `packages/core/mastery-engine`, called directly by the React app — no network
round-trip. FR-004's "append-only log" lives entirely on the child's device (browser storage);
there is no server to send it to. This is also why multi-profile support (spec 006) requires no
special handling here beyond storing each profile's log under its own local namespace — there was
never a "server" concept of a child to worry about.

## Related

- `specs/001-competency-model/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
- `specs/005-daily-practice/spec.md`
