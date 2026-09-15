# Feature Specification: Advancement Report Skill Table

**Feature Branch**: `016-advancement-report-table`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "in the parent area, now what we need to show the report in a tabular
way too. with subject, topic, score and grade or something like that." Refined through follow-up:
one row per mathematics skill the child has actually attempted (skills never attempted are omitted
entirely), with a separate score column per grade tier G1 through G5, left blank where that grade
tier hasn't been attempted. Further refined: the underlying rolling window used to compute a
grade-tier mastery percentage must widen from the most recent 10 attempts to the most recent 50
attempts, app-wide — this changes the numbers already shown by the existing mastery text and both
radar charts (`specs/012-progression-radar-chart`), not just the new table.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See a per-skill mastery table (Priority: P1)

As a parent, I want a table in the advancement report listing each mathematics skill my child has
practiced, with one column per grade tier (G1-G5) showing the mastery score at that tier, so I can
scan exact numbers and see at a glance which grade tiers of which skills have and haven't been
attempted — a precise, scannable complement to the radar charts.

**Why this priority**: This is the feature's core, explicitly requested value. The radar charts
(`specs/012-progression-radar-chart`) show shape at a glance but not exact numbers per grade tier;
this table fills that gap.

**Independent Test**: Can be tested by opening the advancement report for a child with recorded
mastery signals for at least one competency at one grade tier, and confirming a table renders with
that skill's row, the attempted grade tier's column showing its mastery percentage, and every
other grade-tier column for that row blank.

**Acceptance Scenarios**:

1. **Given** a child who has attempted a skill at grade tier G1 only, **When** the parent opens the
   advancement report, **Then** the table shows one row for that skill with the G1 column showing
   its mastery percentage and the G2-G5 columns blank.
2. **Given** a child who has attempted two different skills, each at a different single grade tier,
   **When** the parent opens the advancement report, **Then** the table shows two rows, each with
   only its own attempted grade tier's column filled in.
3. **Given** a skill the child has never attempted at any grade tier, **When** the parent opens the
   advancement report, **Then** that skill does not appear as a row in the table at all.
4. **Given** a child with no recorded mastery signals for any skill, **When** the parent opens the
   advancement report, **Then** the table is not shown (consistent with the existing "no progress
   yet" state from `specs/011-parent-area-export-import`).
5. **Given** a skill attempted at a grade tier but with fewer than the minimum attempts needed to
   compute a percentage (the existing "not-started" threshold), **When** the parent views that
   row, **Then** that grade tier's column is shown blank, not as a 0% score.

---

### User Story 2 - Mastery scores reflect a longer recent history (Priority: P1)

As a parent, I want my child's mastery percentage for a skill and grade tier to be based on their
most recent 50 attempts rather than only their most recent 10, so the score is more stable and less
swung by a short unlucky or lucky streak, wherever that score is shown in the app.

**Why this priority**: The table's scores are only as meaningful as the calculation behind them.
This is a deliberate, app-wide change to that shared calculation, requested alongside the table but
independently valuable and independently testable — it also corrects the numbers already shown by
the existing mastery text and both radar charts.

**Independent Test**: Can be tested by recording more than 10 (and more than 50) signals for one
competency and grade tier, with the correctness split across the first 10 vs. the remainder, and
confirming the computed percentage reflects up to the most recent 50 attempts rather than only the
most recent 10 — independent of whether the new table exists.

**Acceptance Scenarios**:

1. **Given** a competency and grade tier with exactly 20 recorded attempts, 5 correct among the
   oldest 10 and all correct among the most recent 10, **When** mastery is computed, **Then** the
   resulting percentage reflects all 20 attempts, not only the most recent 10.
2. **Given** a competency and grade tier with more than 50 recorded attempts, **When** mastery is
   computed, **Then** only the most recent 50 are considered — attempts older than that have no
   effect on the result.
3. **Given** a competency and grade tier with fewer than 5 recorded attempts, **When** mastery is
   computed, **Then** the result is still "not-started" (this threshold is unchanged).
4. **Given** a competency and grade tier whose computed percentage is at least 90%, **When**
   mastery is computed, **Then** it is still marked "mastered" (this threshold is unchanged).
5. **Given** the existing mastery text and both radar charts in the advancement report, **When**
   this change ships, **Then** they continue to render using the same shared calculation, now
   reflecting up to 50 recent attempts instead of 10, with no other change to their behavior.

---

### Edge Cases

- A skill attempted at every grade tier (G1-G5): every column in its row shows a score.
- A skill whose target grade tier is later reached but earlier tiers were also attempted (e.g. a
  child who attempted G1 and G2 content for the same skill): both columns show their own scores
  independently.
- Grade tiers beyond a skill's defined `gradeCount` (currently always 5) do not apply and are not
  shown as columns for that skill — today every known skill spans G1-G5, so this does not currently
  arise in practice, but the table must not require every skill to have exactly 5 tiers.
- A grade tier with between 5 and 49 attempts still computes a percentage from all attempts
  recorded so far (the window is a cap, not a requirement to reach 50).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The advancement report MUST display a table of per-skill mastery, alongside the
  existing radar charts, when the child has at least one recorded mastery signal for any skill.
- **FR-002**: Each row of the table MUST represent one mathematics skill (competency) the child has
  attempted at least once, at any grade tier.
- **FR-003**: A skill with zero recorded attempts at every grade tier MUST NOT appear as a row in
  the table.
- **FR-004**: Each row MUST show the skill's subject and its skill/topic name.
- **FR-005**: Each row MUST show one score column per grade tier the skill defines (currently
  always G1 through G5), displaying that grade tier's mastery percentage.
- **FR-006**: A grade-tier column MUST be shown blank, not as a 0% score, when the child has not
  yet reached the minimum attempts needed to compute a percentage at that grade tier (the existing
  "not-started" threshold).
- **FR-007**: The table's mastery percentages MUST be produced by the same underlying mastery
  calculation already used by the existing mastery text and both radar charts — no separate or
  duplicated calculation logic.
- **FR-008**: The system MUST widen the rolling window used to compute a grade-tier mastery
  percentage from the most recent 10 attempts to the most recent 50 attempts, for every consumer of
  that calculation: the existing mastery text, the Mathematics Radar, the Whole-Child Radar, and
  the new table.
- **FR-009**: The minimum-attempts threshold for showing a percentage at all (fewer than 5 attempts
  stays "not-started") and the mastery threshold (percentage of at least 90% counts as "mastered")
  MUST remain unchanged by the window widening.
- **FR-010**: The table MUST reflect newly recorded practice results the same way the existing
  mastery text and radar charts already do, with no additional staleness.

### Key Entities *(include if feature involves data)*

- **Skill Mastery Row**: One table row — the subject and skill/topic a row represents, and, for
  each grade tier the skill defines, either a mastery percentage (if enough attempts have been
  recorded at that tier) or "not attempted" (blank).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can identify exactly which grade tiers of which skills their child has and
  has not attempted by scanning the table alone, without needing to open any other view.
- **SC-002**: The table never shows a row for a skill with zero recorded attempts.
- **SC-003**: For any skill and grade tier shown in both the table and elsewhere in the report (the
  mastery text or a radar chart), the percentages always agree exactly.
- **SC-004**: Widening the rolling window changes only how much history is considered, never the
  "not-started" or "mastered" thresholds — both remain observably identical to their pre-change
  behavior.

## Assumptions

- Mathematics remains the only subject with tracked competencies and real mastery data (per the
  constitution's mathematics-only constraint) — every row's Subject column will read "Mathematics"
  today, but the column is kept for when other subjects gain tracked competencies.
- The table lives in the existing parent-only advancement report (`specs/011-parent-area-export-import`);
  no new access control is introduced.
- No sorting, filtering, or pagination beyond the attempted-only row filter is required for this
  version.
- Every currently known skill defines grade tiers G1 through G5 (`gradeCount: 5`); the table's
  column set for a given row is driven by that skill's own defined tiers, not a hardcoded G1-G5,
  so it continues to work correctly if a future skill defines a different tier count.
