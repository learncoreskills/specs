# Feature Specification: Mathematics Syllabus View & Competency Grade Score

**Feature Branch**: `024-syllabus-competency-score`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "Syllabus view for Mathematics with competency pass status and a competency grade score formula. In the child-facing Mathematics subject page, add a syllabus view: it shows every competency defined for one school grade at a time, with left/right (previous/next grade) navigation. It opens by default to the child's current grade. Browsing to another grade is read-only status browsing — clicking any competency shown enters the existing practice/session flow for that competency at that grade. Each competency is labeled 'passed' or 'not yet' based on a Competency Grade Score >= 80%, evaluated at 20 attempts (fast pass) or a rolling last-50 average, replacing the existing 90%-threshold mastery gate. A competency's score at a grade is a linear combination of the scores of the activities (and prerequisite competencies) that feed it, pluggable per competency with equal-weight defaults. Mathematics-only; must stay data-driven and reuse existing types."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Browse the syllabus for my grade (Priority: P1)

A child opens the Mathematics subject page and wants to see, at a glance, what they're expected to
learn this year and what they've already got down. They see a list of every competency defined for
their current school grade, each clearly marked "Passed" or "Not yet".

**Why this priority**: This is the core value of the feature — without it, nothing else here has a
reason to exist. It's also independently useful even before scoring nuances are perfect: a
correct-but-approximate passed/not-yet list is still meaningfully better than today's flat,
unordered competency list.

**Independent Test**: Open the Mathematics subject page as a child profile with an assigned school
grade and existing practice history. Confirm every competency targeted at that grade appears
exactly once, each labeled Passed or Not yet, and the labels match the child's actual practice
history for that competency.

**Acceptance Scenarios**:

1. **Given** a child profile with school grade set to Grade 2, **When** the child opens the
   Mathematics subject page's syllabus view, **Then** every competency defined for Grade 2 is
   listed, each showing a Passed or Not yet status.
2. **Given** a competency the child has never practiced, **When** it appears in the syllabus view,
   **Then** it is shown as Not yet (never "Passed" without qualifying attempts).
3. **Given** a competency where the child's Competency Grade Score for that grade is at or above
   80%, **When** it appears in the syllabus view, **Then** it is shown as Passed.

---

### User Story 2 - Look at other grades' syllabi (Priority: P2)

A child (or a curious parent looking over their shoulder) wants to see what next grade looks like,
or check status on a lower grade's competencies. They use left/right navigation to move to an
adjacent grade's syllabus without leaving the page or losing their place.

**Why this priority**: Valuable for motivation ("what's next") and for revisiting earlier material,
but the feature is still useful without it — a child can already see their own grade's status from
User Story 1 alone.

**Independent Test**: From the syllabus view opened at the child's current grade, click "next
grade" then "previous grade" twice; confirm the displayed competency list and statuses update to
match each grade shown, and the view returns to the original grade's content.

**Acceptance Scenarios**:

1. **Given** the syllabus view is open at the child's current grade, **When** the child selects
   "next grade", **Then** the view updates to show the next grade's competencies and their
   passed/not-yet statuses.
2. **Given** the syllabus view is showing the lowest available grade, **When** the child looks for
   a "previous grade" control, **Then** it is disabled or absent (no navigation past the lowest
   defined grade).
3. **Given** the syllabus view is showing the highest available grade, **When** the child looks for
   a "next grade" control, **Then** it is disabled or absent (no navigation past the highest defined
   grade).
4. **Given** the syllabus view is showing a grade other than the child's current grade, **When** the
   child clicks a competency shown there, **Then** they enter the existing practice/session flow for
   that competency at that grade (browsing another grade's syllabus does not block practicing it).

---

### User Story 3 - Practice a specific competency from the syllabus (Priority: P2)

A child sees a competency marked "Not yet" and wants to work on it directly, rather than hunting for
it in the general activity picker.

**Why this priority**: Ties the syllabus view into the existing practice flow, making the view
actionable rather than purely informational — but the app remains functional without this
particular entry point since the existing activity picker already reaches the same sessions.

**Independent Test**: From the syllabus view, click a specific competency; confirm it opens the
existing practice/session flow scoped to that competency, at the grade currently being viewed.

**Acceptance Scenarios**:

1. **Given** the syllabus view is open, **When** the child clicks an activity chip under a
   competency, **Then** the existing practice/session flow opens for that specific activity at the
   grade shown.
2. **Given** the child completes a practice session reached this way, **When** they return to the
   syllabus view, **Then** any status change resulting from that session's answers is reflected.
3. **Given** a competency has more than one configured activity, **When** the child clicks the
   "Random" control shown alongside the individual activity chips, **Then** the practice/session
   flow opens using one of that competency's activities, chosen at random.
4. **Given** a competency has zero configured activities, **When** it appears in the syllabus view,
   **Then** its row shows "Coming soon" instead of any clickable activity control, and the
   competency's label and Pass Status remain visible but not clickable.

---

### Edge Cases

- What happens when a competency has fewer than 20 recorded attempts at a grade? It must show as
  "Not yet" — a score cannot be evaluated as Passed before the minimum attempt count is reached
  (see FR-004).
- What happens when a competency has no activities and no prerequisite competencies configured to
  feed its score (a configuration gap)? The syllabus view must still render it without erroring,
  showing "Not yet" (no evaluable score defaults to unpassed, never to an error state or to
  "Passed").
- What happens when the child's school grade is unset (`null`)? The syllabus view opens to the
  lowest available grade in the syllabus (baseline tier, where one exists) rather than erroring or
  showing a blank state.
- What happens when a grade has zero competencies defined for it (a future/unpopulated grade)? The
  view shows an empty, clearly-labeled state for that grade rather than an error, and navigation to
  adjacent grades still works.
- What happens when the most recent 20 attempts are not all high enough to fast-pass (e.g. 15/20 =
  75%) but the rolling last-50 average is ≥ 80%? The competency is Passed — the 50-window average is
  always the deciding fallback once 20+ attempts exist, regardless of how the most recent 20 alone
  would have scored.
- What happens to a competency that was previously Passed if subsequent practice drags its rolling
  average below 80%? It reverts to Not yet — passed status is always a live reflection of the
  current rolling score, not a one-time permanent flag (Constitution Principle II).

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The Mathematics subject page MUST provide a syllabus view listing every competency
  whose target grade matches one selected grade at a time.
- **FR-002**: The syllabus view MUST provide controls to move to the previous or next grade,
  updating the displayed competency list and statuses accordingly; these controls MUST be
  unavailable (disabled or hidden) at the lowest and highest defined grades respectively.
- **FR-003**: The syllabus view MUST open, by default, to the child's current school grade; if the
  child's school grade is not set, it MUST open to the lowest available grade.
- **FR-004**: Each competency in the syllabus view MUST display one of exactly two statuses,
  "Passed" or "Not yet", computed as follows for the grade being viewed:
  - Fewer than 20 recorded attempts for that competency at that grade → **Not yet**.
  - 20 or more recorded attempts, and the 20 most recent attempts are at least 80% correct →
    **Passed**.
  - 20 or more recorded attempts, most-recent-20 below 80% → evaluate the rolling average of the
    most recent 50 attempts (or all attempts if fewer than 50 exist beyond the 20); **Passed** if
    that average is at least 80%, otherwise **Not yet**.
- **FR-005**: This 80%-threshold, 20-then-50 evaluation rule MUST replace the existing mastery
  engine's threshold and minimum-attempt rule everywhere a competency's pass/mastery status is
  computed — the system MUST NOT operate two independent, differently-tuned pass/mastery gates
  side by side. Every existing consumer of the prior threshold (progression displays, per-topic
  grade adaptation) adopts this rule instead.
- **FR-006**: A competency's score at a specific grade (the basis for FR-004) MUST be computed as a
  weighted combination of the scores, at that grade, of the activities and/or prerequisite
  competencies configured as that competency's inputs.
- **FR-007**: The weighting used in FR-006 MUST be configurable per competency; competencies without
  an explicit configured weighting MUST default to equal weighting across all of their configured
  inputs.
- **FR-008**: Clicking a competency shown in the syllabus view, at any grade currently being
  browsed, MUST take the child into the existing practice/session flow for that competency at that
  grade.
- **FR-009**: Browsing to a grade other than the child's current school grade MUST be read-only
  status browsing — it MUST NOT alter the child's school grade, and MUST NOT create any new,
  separate practice mode beyond the existing practice/session flow reached via FR-008.
- **FR-010**: The competency list shown per grade MUST be derived from the existing
  subject/competency data model; the syllabus view MUST NOT hardcode a per-grade competency list in
  the presentation layer, so that adding or changing competencies in the underlying data
  automatically reflects in the view.
- **FR-011**: This feature MUST NOT introduce competency, subject, or scoring data for any subject
  other than Mathematics.
- **FR-012**: The scoring/evaluation rule in FR-004–FR-007 MUST be explicitly labeled as a
  provisional formula in this spec (see Assumptions) per the project constitution's mastery
  principle — it is not presented as a final, validated algorithm.
- **FR-013**: An answered practice question MUST continue to count toward the score (per FR-006) of
  every competency, at every grade, that its activity is configured to feed — a single free/random
  practice question already updates multiple competencies simultaneously today, and this remains
  unchanged.
- **FR-014**: Each activity's own recent-performance-driven difficulty adjustment (moving a topic's
  practice up or down a grade) MUST continue to function unchanged by this feature, now evaluated
  against the FR-004 threshold and rule rather than the prior threshold.
- **FR-015** *(2026-09-16 refinement)*: Each row in the syllabus view MUST present the competency
  itself (its label and Pass Status) as a non-interactive summary — visually and structurally akin
  to the existing parent-facing "what your child will learn" competency reference — rather than as
  a single clickable control. Clicking the competency label or its Pass Status MUST NOT trigger any
  navigation.
- **FR-016** *(2026-09-16 refinement)*: Beneath each competency's summary, the syllabus view MUST
  list every activity configured to feed that competency's score (FR-006) as its own separately
  clickable control ("activity chip"); clicking a specific activity chip MUST enter the existing
  practice/session flow (FR-008) using that specific activity, at the grade currently being viewed.
- **FR-017** *(2026-09-16 refinement)*: When a competency has more than one configured activity, the
  syllabus view MUST also offer a single "Random" control alongside the individual activity chips;
  activating it MUST enter the practice/session flow (FR-008) using one of that competency's
  activities chosen at random.
- **FR-018** *(2026-09-16 refinement)*: When a competency has zero configured activities, the
  syllabus view MUST show "Coming soon" in place of any activity chip, and MUST NOT show a Random
  control — the row remains a valid, non-erroring display of the competency and its Pass Status.

### Key Entities

- **Competency Grade Score** *(new concept)*: The evaluated score of one competency at one specific
  grade, on a 0–100% scale (or "not yet evaluable" below the minimum attempt count), computed as a
  weighted combination of its configured inputs' scores at that grade (FR-006–FR-007). This is
  distinct from the three pre-existing grade-shaped concepts in this codebase — **School Grade**
  (the child's own real-world grade placement), **Topic Current Grade** (the difficulty rung an
  activity is currently being practiced at, adapted automatically), and **Target Grade** (a
  competency's fixed curriculum placement) — and must not be confused with or stored using any of
  their fields.
- **Competency Score Input Weighting**: Per-competency configuration naming which activities and/or
  prerequisite competencies feed a Competency Grade Score, and each one's relative weight. Defaults
  to equal weighting across all configured inputs when no explicit weighting is set.
- **Pass Status**: The Passed/Not-yet label shown per competency per grade in the syllabus view,
  derived from Competency Grade Score against the 80% threshold and the 20-then-50 evaluation rule
  (FR-004). Live-computed, not a stored flag — it can change (including reverting from Passed to
  Not yet) as new practice attempts are recorded.
- **Syllabus View**: The child-facing, per-grade listing of competencies and their Pass Status,
  navigable to adjacent grades, scoped to one subject (Mathematics, per FR-011) at a time.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child or parent can determine, within one glance at the Mathematics subject page,
  which competencies for the current grade are passed and which are not — no counting, calculation,
  or navigation to a separate report is required.
- **SC-002**: A child can move between any two adjacent grades' syllabi in a single action each,
  with no loss of context (returning to the original grade shows the same content as before
  navigating away).
- **SC-003**: 100% of competencies with fewer than 20 recorded attempts at a grade show as "Not
  yet" — the system never reports Passed on insufficient evidence.
- **SC-004**: A competency's Pass Status is never presented as a permanent, one-time achievement —
  it accurately reflects the most recent rolling performance every time it is viewed, matching the
  same underlying score consumed by other parts of the app (e.g. progression displays).
- **SC-005**: Every competency defined for a subject appears in that subject's syllabus view for its
  target grade with no manual per-grade content authoring beyond adding the competency itself to
  the existing data model.

## Assumptions

- **Provisional formula (Constitution Principle II)**: The 80% threshold, the 20-attempt fast-pass
  rule, the last-50 rolling-average fallback, and the equal-weight default for Competency Grade
  Score's linear combination are all provisional. They are reasonable starting parameters, not a
  validated final algorithm, and are expected to be tuned per competency (via Competency Score
  Input Weighting) as real usage data accumulates.
- This feature replaces, rather than supplements, the prior mastery threshold (previously 90%,
  minimum 5 attempts) everywhere that threshold was used, since the constitution and the project
  favor a single coherent pass/mastery gate over two parallel ones with different tuning.
  `WEAK_THRESHOLD`-style difficulty-decrease behavior (moving a topic's practice down a grade on
  poor performance) is unaffected by this change and keeps its own existing value, since it governs
  a different decision (session difficulty) from Pass Status.
- The "activities and/or prerequisite competencies" that feed a given competency's score, and their
  weights, are content/configuration decisions made per competency (e.g. by whoever authors the
  curriculum data) — this spec defines the mechanism and its default (equal weighting), not the
  specific configuration for every competency in the current curriculum.
- Mathematics remains the only subject with real competency/scoring data, consistent with existing
  product constraints; this feature does not add tracked data for any other subject.
- "20 recorded attempts" and "last 50" both count attempts at the specific grade being scored (an
  activity practiced at a different grade does not count toward that grade's score), consistent
  with how the existing mastery engine scopes its rolling window today.
