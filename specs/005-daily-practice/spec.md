# Feature Specification: Daily Practice

**Feature Branch**: `005-daily-practice`

**Created**: 2026-09-13

**Status**: Draft (Phase 2 — not required before the Phase 1 build order: 001 → 004 → 002 → 003)

**Input**: User description: "Defines the 'Today's Practice' experience — a ~30-minute daily session that prioritizes a child's weaknesses and reviews previously learned skills."

## Clarifications

### Session 2026-09-14

- Q: Should this feature actually allocate practice time across the 5 difficulty grades of the one existing competency (math.addition.mental), targeting the weakest grades, or should it stay a stub/no-op until a second exercise plugin exists? → A: Real grade-level allocation now — keep 50% of the day's questions at the child's current grade; the remaining 50% is redistributed to the next grade, the previous grade, or split between them depending on the child's current-grade score.
- Q: For the other 50% of the session, what score thresholds decide whether it goes to the next grade, the previous grade, or is split? → A: Reuse the mastery-engine's own ≥90% "mastered" line from `specs/003-mastery-engine/spec.md`: ≥90% on the current grade → remaining 50% goes to the next grade; below the "not started" floor (<5 attempts) or otherwise not mastered → remaining 50% goes to the previous grade; in between → split evenly between next and previous.
- Q: Since each addition session is a fixed 10-question, single-grade block (per `specs/002-mental-addition-exercise/spec.md` FR-003), how should the ~30-minute daily target be expressed for generation purposes? → A: One daily session of 50 questions total, built as five 10-question blocks (reusing the existing single-grade session unit unchanged) — not raw minutes and not a continuous mixed-grade run. ~30 minutes is a derived estimate (~36 sec/question), not the generation target itself.
- Q: Should a child's daily session plan be generated fresh every time the app is opened that day, or generated once and persisted/reused for the rest of that calendar day? → A: Regenerate on every app load, deterministically computed from current mastery state and keyed by the local calendar date. No new persisted state is introduced by this feature.
- Q: With the 50/50 current-grade/swing-grade structure, what happens at the grade floor (Grade 1, no previous grade) and ceiling (Grade 5, no next grade)? → A: At the floor, the swing 50% stays at the current grade (Grade 1) instead of dropping below it. At the ceiling, the swing 50% falls back to the previous grade (review) instead of progressing, since there is no Grade 6.

### Session 2026-09-14 (follow-up, post-plan)

- Q: Should a parent/user be able to override the grade the daily session starts from, instead of it always being derived purely from mastery data? → A: Yes — the default starting grade is Grade 1 (for a child with no mastery data), and the grade still moves up/down day-to-day based on mastery (too easy → next grade, too hard → previous grade, per FR-002), but a parent/user MUST be able to force the grade a given day's session is built around instead of relying on the derived one.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Get a daily session that targets weaknesses (Priority: P1)

As a child, I want to open the app and be given a practice plan for today that focuses on what I'm
weakest at, so my ~30 minutes of practice is well spent.

**Why this priority**: This is the feature's entire reason to exist — without weakness
prioritization it is just a random exercise picker.

**Independent Test**: Can be tested by seeding mock per-grade mastery data at various accuracy
levels and confirming the generated session's 5 blocks land on the expected grades.

**Acceptance Scenarios**:

1. **Given** a child's current recommended grade has mastery ≥90% (per
   `specs/003-mastery-engine/spec.md`), **When** a daily session is generated, **Then** exactly 3
   of its 5 blocks are at the current grade and the other 2 are at the next grade.
2. **Given** a child's current recommended grade has fewer than 5 recorded attempts, **When** a
   daily session is generated, **Then** exactly 3 of its 5 blocks are at the current grade and the
   other 2 are at the previous grade.
3. **Given** a daily session, **When** it is fully generated, **Then** it always consists of
   exactly 5 blocks of 10 questions (50 questions total).

---

### User Story 2 - Review previously learned skills (Priority: P2)

As a child, I want part of my daily session to review things I already learned, so I don't forget
them over time.

**Why this priority**: Prevents skill decay between mastery events; secondary to the primary
weakness-targeting behavior.

**Independent Test**: Can be tested by confirming a generated session, whenever a previous grade
exists (current grade > 1), always includes at least 1 previous-grade block if the current grade
isn't mastered, rising to at least 2 when the current grade is not-started or is the mastered
Grade 5 ceiling.

**Acceptance Scenarios**:

1. **Given** a child whose current grade is greater than 1 and is either not yet attempted at all
   (fewer than 5 attempts) or is Grade 5 and already mastered (no next grade available), **When** a
   daily session is generated, **Then** it includes at least 2 blocks (20 questions) at the
   previous grade, covering content the child has already progressed past.
2. **Given** a child whose current grade is greater than 1 and has been attempted but isn't yet
   mastered (some accuracy below 90%), **When** a daily session is generated, **Then** it includes
   at least 1 block (10 questions) at the previous grade, alongside 1 block at the next grade —
   mixing review with a stretch toward the next grade rather than pure review.

---

### User Story 3 - Parent overrides the starting grade (Priority: P3)

As a parent, I want to set my child's starting grade myself when I already know their level, so
the first day's session doesn't have to start from the system's default (Grade 1) or wait for
mastery data to build up.

**Why this priority**: A convenience/calibration override on top of the automatic grade
adaptation in User Story 1 — useful, but the automatic behavior already produces a working
session without it.

**Independent Test**: Can be tested by generating a daily session with a supplied grade override
and confirming that grade (not the mastery-derived one) is used as the current grade.

**Acceptance Scenarios**:

1. **Given** a parent supplies a starting grade for a child, **When** a daily session is
   generated, **Then** the supplied grade is used as the current grade — the 3-current/2-swing
   allocation in FR-002 runs around it exactly as it would around a derived grade, including the
   same floor/ceiling handling.
2. **Given** no override is supplied, **When** a daily session is generated, **Then** the current
   grade is derived from mastery data as usual (starting at Grade 1 by default for a child with no
   mastery data).

---

### Edge Cases

- What happens when a child has no mastery data yet (first-ever session)? Treated as below the
  "not started" floor: the session is still 5 blocks of 10 questions, all at Grade 1 (the
  foundational default grade), not an empty plan.
- What happens when only one exercise plugin exists (as in Phase 1, addition only)? The daily
  session degrades to that one competency's grades, per FR-002, rather than failing to generate.
- What happens at the Grade 1 floor (no previous grade)? The swing 50% stays at the current grade
  (Grade 1) instead of dropping below it.
- What happens at the Grade 5 ceiling when already mastered (no next grade)? The swing 50% falls
  back to the previous grade (review) instead of progressing, since there is no Grade 6.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST generate a daily session of exactly 50 questions, structured as five
  10-question blocks, each block reusing the existing single-grade session unit defined in
  `specs/002-mental-addition-exercise/spec.md` (FR-003) unchanged. ~30 minutes is a derived
  estimate of this fixed structure (at an assumed ~36 sec/question), not a separate generation
  target.
- **FR-002**: System MUST allocate the 5 blocks across grades as follows, using the child's
  per-grade mastery from `specs/003-mastery-engine/spec.md`:
  - Exactly 3 of the 5 blocks (60%, satisfying the "~50%" target as a floor) MUST be at the
    child's current recommended grade.
  - The remaining 2 blocks MUST be allocated by that grade's mastery score: ≥90% ("mastered", per
    003's threshold) → both remaining blocks at the next grade; below the "not started" floor (<5
    attempts) → both remaining blocks at the previous grade; attempted but not yet mastered (some
    accuracy below 90%) → split the remaining blocks evenly, 1 at the next grade and 1 at the
    previous grade.
  - At the Grade 1 floor, remaining blocks stay at the current grade instead of going below Grade 1.
    At the Grade 5 ceiling when mastered, remaining blocks fall back to the previous grade instead
    of progressing.
- **FR-003**: The previous-grade blocks produced by FR-002 (triggered whenever the current grade
  isn't ≥90% mastered, or capped at Grade 5) MUST serve as the review component: they cover grade
  content the child has already progressed past.
- **FR-004**: Selection logic MUST use the simple, explicit rule in FR-002 for MVP, with a clear
  path to becoming adaptive later — this spec does not block MVP on full adaptivity.
- **FR-005**: The daily session plan MUST be regenerated deterministically from current mastery
  state on every app load, keyed by the local calendar date — it MUST NOT be persisted as separate
  state.
- **FR-006**: System MUST accept an optional parent/user-supplied grade override for a given day's
  session. When supplied, it MUST be used as the current grade in place of the mastery-derived one
  in FR-002 — the same 3-current/2-swing allocation and floor/ceiling handling then run around it
  unchanged. When absent, the current grade continues to be derived from mastery data as in FR-002
  (defaulting to Grade 1 for a child with no mastery data yet, per the existing Edge Cases).

### Key Entities

- **DailySession**: exactly 5 blocks of (competencyId, grade, 10 questions) — 50 questions total —
  generated fresh per child on each app load for the current local calendar date; not persisted.
  Optionally built around a caller-supplied grade override (FR-006) instead of a derived one.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A generated daily session always consists of exactly 5 ten-question blocks (50
  questions total, ≈30 minutes at an assumed ~36 sec/question) — a fixed count, not a range.
- **SC-002**: Whenever a previous grade exists (current grade > 1), a child's daily session includes
  at least 1 block (10 questions) at the previous grade if the current grade has been attempted but
  isn't yet mastered (some accuracy below 90%) — rising to at least 2 blocks (20 questions) if the
  current grade is not-started (<5 attempts) or is the already-mastered Grade 5 ceiling. At the
  Grade 1 floor, no previous grade exists; the session consists entirely of Grade 1 blocks instead
  (see Edge Cases), and this criterion doesn't apply.

## Assumptions

- With only one exercise plugin/competency (`math.addition.mental`) in V1, weakness-prioritization
  operates at the grade level within that competency (per FR-002) rather than across competencies;
  extending to across-competency allocation is deferred until a 2nd plugin exists.
- "Approximately 30 minutes" is estimated at ~36 seconds/question (50 questions ≈ 30 min); no
  visible timer is shown to the child, consistent with `specs/002-mental-addition-exercise/spec.md`.
- "Current recommended grade" is the concept referenced (but not computed) by
  `specs/002-mental-addition-exercise/spec.md` (FR-003) — no other spec or existing code actually
  computes it yet, so this spec defines the derivation (lowest non-mastered grade, capped at the
  highest) for this feature's own internal use. This doesn't amend 002's spec text; a future
  feature reusing "current recommended grade" elsewhere may reuse this definition or supersede it.
- Remembering a parent's grade override across days/app loads (vs. supplying it fresh each call)
  is a caller/storage concern, not this feature's — FR-006 only defines that an override, if
  supplied, takes effect for that call; where/whether it's persisted is out of scope here (see
  also FR-005: this feature introduces no persisted state of its own).

## Out of Scope

- The final adaptive algorithm (V2+).
- UI for displaying the daily plan.

## Related

- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
