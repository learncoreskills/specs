# Feature Specification: Daily Practice

**Feature Branch**: `005-daily-practice`

**Created**: 2026-09-13

**Status**: Draft (Phase 2 — not required before the Phase 1 build order: 001 → 004 → 002 → 003)

**Input**: User description: "Defines the 'Today's Practice' experience — a ~30-minute daily session that prioritizes a child's weaknesses and reviews previously learned skills."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Get a daily session that targets weaknesses (Priority: P1)

As a child, I want to open the app and be given a practice plan for today that focuses on what I'm
weakest at, so my ~30 minutes of practice is well spent.

**Why this priority**: This is the feature's entire reason to exist — without weakness
prioritization it is just a random exercise picker.

**Independent Test**: Can be tested by seeding mock mastery data for several competencies and
confirming the generated session allocates more time/questions to the lowest-mastery ones.

**Acceptance Scenarios**:

1. **Given** a child's mastery percentages across competencies, **When** a daily session is
   generated, **Then** competencies with lower mastery receive proportionally more of the ~30
   minutes than higher-mastery ones.
2. **Given** a daily session, **When** it is fully completed, **Then** its total estimated time is
   approximately 30 minutes.

---

### User Story 2 - Review previously learned skills (Priority: P2)

As a child, I want part of my daily session to review things I already learned, so I don't forget
them over time.

**Why this priority**: Prevents skill decay between mastery events; secondary to the primary
weakness-targeting behavior.

**Independent Test**: Can be tested by confirming a generated session always includes a
non-zero review component even when all tracked competencies currently show high mastery.

**Acceptance Scenarios**:

1. **Given** a child with several already-mastered competencies, **When** a daily session is
   generated, **Then** it includes a review block covering at least one previously mastered
   competency.

---

### Edge Cases

- What happens when a child has no mastery data yet (first-ever session)? The session must still
  generate a full ~30 minutes using foundational/default competencies, not an empty plan.
- What happens when only one exercise plugin exists (as in Phase 1, addition only)? The daily
  session degrades to that one exercise at varying tiers rather than failing to generate.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST generate a daily session targeting approximately 30 minutes total.
- **FR-002**: System MUST prioritize competencies with lower mastery, per
  `specs/003-mastery-engine/spec.md`'s ranking.
- **FR-003**: System MUST include a review component covering previously learned/mastered
  competencies.
- **FR-004**: Selection logic MUST start as simple, explicit static allocation rules for MVP, with
  a clear path to becoming adaptive later — this spec does not block MVP on full adaptivity.

### Key Entities

- **DailySession**: a list of (competencyId, tier, estimatedMinutes) blocks summing to ~30
  minutes, generated per child per day.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A generated daily session's total estimated time is within an acceptable tolerance
  of 30 minutes [NEEDS CLARIFICATION: exact tolerance not yet defined, e.g. ±5 minutes].
- **SC-002**: The lowest-mastery competency for a given child always appears in that day's session
  when eligible content for it exists.

## Assumptions

- The exact static allocation rule (e.g. minutes-per-competency-band, how many competencies to mix
  per day) is deferred until more than one exercise plugin exists — with only
  `math.addition.mental` built in Phase 1, there is nothing yet to allocate *between*.
- "Approximately 30 minutes" is estimated from a fixed per-question/session time assumption once
  more plugins exist; no per-question timing budget has been set yet.

## Out of Scope

- The final adaptive algorithm (V2+).
- UI for displaying the daily plan.

## Related

- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
