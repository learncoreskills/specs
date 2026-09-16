# Feature Specification: Automatic Per-Topic Grade Progression

**Feature Branch**: `019-per-topic-grade-progression`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "change the practice session level system. the parent only selects
the childs grade (p to g5 for each kid). do not ask parents to chose a grade for each topic. each
topic shoujld start automatically at the childs schoool grade. then adapt independently based on
performance. strong score move up one level, average score stay in same, weak move down. ex: a
grade 2 child can eventually be in grade 5 in addition but 1 in multiplication. kepp school grade
and topic learning level as separate. update the practice session ui to only show the topic to
sec., while level are handled automatically. in the main screen addition mastery 0% iseem not
usefull. rather, we can for each activity add a tag with level and score. in each session question
(as thye ca be pretty random) it should show which skill is tested and the level."

## Clarifications

### Session 2026-09-15

- Q: How should "strong / average / weak" performance be measured to decide whether a topic's
  grade moves up, stays, or moves down? → A: Reuse the existing mastery-engine's rolling-window
  convention (last up to 50 answers at that grade, minimum 5 to judge), evaluated once per
  completed session per topic (not live, mid-session): ≥90% correct (the app's existing "mastered"
  cutoff) is strong and moves the topic's grade up one; <50% correct is weak and moves it down one;
  50–89% is average and leaves it unchanged. A topic's grade stays fixed for the duration of an
  in-progress session so the per-question indicator never shifts mid-session.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Parent sets the child's school grade once, not per topic (Priority: P1) 🎯 MVP

As a parent, I want to tell the app what school grade my child is in (P, or Grade 1 through 5)
once, as part of managing their profile, so that I never have to think about, or manually set, a
separate difficulty level for every individual topic (addition, subtraction, multiplication,
division) they might practice.

**Why this priority**: This is the entry point for the whole feature — without a single,
easy-to-find place to set the child's school grade, nothing downstream (auto-starting topics at
that grade, removing the per-topic picker) has a value to start from.

**Independent Test**: Can be fully tested by opening the child profile management flow, setting or
changing a child's school grade there, and confirming it is saved and readable — independent of
whether any topic has been practiced yet.

**Acceptance Scenarios**:

1. **Given** a parent is creating or managing a child's profile, **When** they look for a
   difficulty-related setting, **Then** they find exactly one control: the child's overall school
   grade (P, G1, G2, G3, G4, or G5) — no per-topic grade setting appears anywhere in profile
   management.
2. **Given** a child profile that already has a school grade set, **When** the parent opens profile
   management again, **Then** the previously-set school grade is shown and can be changed.
3. **Given** a parent changes a child's school grade after the child has already been practicing
   topics, **When** the change is saved, **Then** it does not alter any topic's already-adapted
   current grade (see User Story 2) — the school grade is a separate, independent value.

---

### User Story 2 - Each topic starts at the school grade and adapts on its own (Priority: P1) 🎯 MVP

As a child, when I practice a topic (e.g. addition) for the very first time, I want it to start at
my own school grade automatically, and then get harder or easier on its own as I keep practicing —
so that each topic finds its own right level for me, without a parent or me having to set it.

**Why this priority**: This is the core behavior change requested — it replaces manual per-topic
grade selection with automatic, independent-per-topic adaptation, and is the direct payoff of
User Story 1's single school-grade setting.

**Independent Test**: Can be fully tested by setting a child's school grade, practicing a topic for
the first time and confirming its questions start at that grade, then completing enough sessions
with a clearly strong, average, or weak performance and confirming the topic's grade moves up,
stays, or moves down accordingly, independent of any other topic's grade.

**Acceptance Scenarios**:

1. **Given** a child whose school grade is set to Grade 2, **When** they practice "Addition" for
   the very first time, **Then** the first addition question is generated at Grade 2.
2. **Given** a child has completed enough sessions at a topic's current grade for that topic's
   performance to be judged strong (per the Clarifications rule), **When** the next session for
   that topic starts, **Then** that topic's grade has moved up by exactly one grade from before.
3. **Given** the same conditions but performance was weak, **When** the next session starts,
   **Then** that topic's grade has moved down by exactly one grade (and never below the lowest
   valid grade for that topic).
4. **Given** the same conditions but performance was average, **When** the next session starts,
   **Then** that topic's grade is unchanged.
5. **Given** a child whose school grade is Grade 2, **When** they have practiced addition
   extensively with strong results and multiplication only briefly with weak results, **Then**
   addition's current grade can be higher than Grade 2 (e.g. Grade 5) while multiplication's
   current grade is lower than Grade 2 (e.g. Grade 1) at the same time — each topic's grade moves
   fully independently of every other topic's grade and of the school grade itself.
6. **Given** a topic is already at its lowest valid grade, **When** a subsequent session's
   performance at that topic is judged weak, **Then** the topic's grade does not move below that
   lowest grade (it stays at the floor).
7. **Given** a topic is already at its highest valid grade, **When** a subsequent session's
   performance at that topic is judged strong, **Then** the topic's grade does not move above that
   highest grade (it stays at the ceiling).

---

### User Story 3 - Practice-session picker only asks which topics, not which grade (Priority: P1) 🎯 MVP

As a parent or child starting a practice session, I want to choose only which topic(s) to practice,
so that starting a session is simpler and I'm never asked to guess or pick a difficulty grade
myself.

**Why this priority**: This is the visible UI change that retires manual grade selection; it must
ship alongside User Story 2 so the picker's simplified choice is backed by real automatic grade
selection underneath, not a hidden default.

**Independent Test**: Can be tested by opening the practice-session picker and confirming only
topic checkboxes are present, with no grade/level control of any kind, then starting a session and
confirming each checked topic's questions are generated at that topic's own current grade (per
User Story 2) without any manual input.

**Acceptance Scenarios**:

1. **Given** the practice-session picker, **When** a parent or child views it, **Then** they see
   one checkbox per topic (addition, subtraction, multiplication, division) and no grade/level
   selector of any kind.
2. **Given** one or more topics are checked, **When** the session starts, **Then** each checked
   topic's questions are generated at that topic's own current grade, exactly as automatically
   determined per User Story 2, with no opportunity for manual override in this flow.
3. **Given** a mixed session with multiple checked topics at different current grades, **When** the
   session runs, **Then** each topic's questions in that session remain at that topic's own grade
   as it was at session start — the mix of grades across topics is preserved, not merged into one.

---

### User Story 4 - Home screen shows topic + grade + score together (Priority: P2) — SUPERSEDED 2026-09-16

> **Superseded**: as of 2026-09-16, this per-topic mastery tag row was removed from the Mathematics
> subject page (it had migrated there from the home screen per 022-home-subjects-navigation). In
> practice it added little value alongside the syllabus view introduced by
> 024-syllabus-competency-score, which already surfaces each competency's Passed/Not-yet status per
> grade. FR-010 and FR-011 below, and SC-005, are no longer enforced; this section is kept for
> historical record only. The `TopicMasteryTags` component and its tests remain in the codebase,
> unused by any page, in case this display is wanted again in a different form.

As a parent or child looking at the main screen, I want to see, for each topic I've practiced, a
compact tag showing both its current grade and its mastery score together, instead of a single
"Addition mastery 0%" line that doesn't tell me which topic it's even about once more than one
topic has been practiced.

**Why this priority**: This is a clarity improvement that becomes necessary once grade is no
longer a single, manually-chosen value shown once for one hardcoded topic — it doesn't block the
core adaptive-grade behavior (User Stories 1-3) but is needed for a parent/child to make sense of
it.

**Independent Test**: Can be tested by practicing two or more different topics and confirming the
main screen shows one tag per practiced topic, each labeled with that topic's name, current grade,
and mastery score, without needing to open any other screen.

**Acceptance Scenarios**:

1. **Given** a child has practiced exactly one topic at least once, **When** the main screen is
   shown, **Then** one tag is displayed for that topic, showing the topic's name, its current
   grade, and its mastery score (or a clear "not enough attempts yet" indicator when fewer than the
   minimum number of attempts have been recorded at that grade, consistent with existing mastery
   display rules).
2. **Given** a child has practiced two or more topics, **When** the main screen is shown, **Then**
   one tag per practiced topic is displayed, each showing that topic's own name, current grade, and
   score independently of the others.
3. **Given** a child has not practiced any topic yet, **When** the main screen is shown, **Then**
   no per-topic mastery tag is shown for that child (there is nothing yet to report), and this is
   not treated as an error state.

---

### User Story 5 - In-session question shows which skill and grade is being tested (Priority: P2)

As a child answering a question — especially in a mixed session that interleaves several topics —
I want to see which skill and which grade the current question belongs to, so I understand what
I'm being asked to do even when the questions jump between topics.

**Why this priority**: This is most valuable once mixed sessions (already shipped) are combined
with per-topic grades that can now differ meaningfully from each other; it's a clarity add-on to
the existing question UI, not required for the adaptive-grade mechanism itself to function.

**Independent Test**: Can be tested by starting a session with two or more checked topics at
different current grades and confirming each question, as it's shown, displays the correct topic
name and grade for that specific question.

**Acceptance Scenarios**:

1. **Given** an active session with only one topic checked, **When** each question is shown,
   **Then** that topic's name and its current grade are both visibly indicated alongside the
   question.
2. **Given** an active mixed session with two or more topics checked at different current grades,
   **When** consecutive questions are shown, **Then** each question's displayed topic name and
   grade correctly match that specific question's own topic and grade, changing from question to
   question as the mix of topics is interleaved.

---

### Edge Cases

- What happens the very first time a child ever attempts a topic, before enough answers exist to
  judge performance? The topic's grade starts at the child's current school grade (User Story 2,
  Scenario 1) and stays there until enough attempts accumulate to judge a session (per the
  Clarifications rule's minimum-attempts convention) — it is never left unset or defaulted to
  grade 1 regardless of school grade.
- What happens if a child's school grade is "P" but a topic's grade scale doesn't include a "P"
  rung (only Grades 1–5)? That topic starts at Grade 1, the lowest rung it actually has.
- What happens if a child attempts a graduated topic for the very first time before a parent has
  set any school grade at all (Exercise-First per Constitution Principle I means practice MUST NOT
  be gated behind profile setup)? That topic starts at Grade 1, the same floor used for an
  unmatched "P" school grade — practice is never blocked or delayed waiting for a school grade to
  be set.
- What happens if a parent changes the child's school grade after topics have already adapted away
  from it? Already-adapted topics' current grades are unaffected (User Story 1, Scenario 3) — the
  new school grade only applies as the starting point for any topic the child has not yet attempted
  at all.
- What happens to a topic's grade while a session is already in progress? It does not change
  mid-session (Clarifications) — the next re-evaluation happens only once that session is complete,
  before the topic's next session.
- What happens if a child is at the lowest or highest valid grade for a topic and performance would
  otherwise push it further? The grade holds at that floor/ceiling (User Story 2, Scenarios 6-7)
  rather than going out of range.
- What happens to a child's existing saved practice history and any previously-manually-set
  per-session grades from before this change? Existing mastery signal history is unaffected and
  continues to be interpreted exactly as before; each topic's automatically-tracked current grade
  is derived going forward from that same history (e.g. a topic already showing strong recent
  performance at its old manually-picked grade begins this feature already positioned at or above
  that grade, not reset back to the school grade).
- What happens for a topic that only ever exposes a single difficulty level (a baseline-tier
  competency below Grade 1, per the constitution's Principle III), rather than the graduated
  Grade 1–5 scale? This feature's up/down adaptation applies only to topics with a graduated
  multi-grade scale; a single-level baseline topic has no up/down movement to make and is
  unaffected by this feature.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST let a parent set a child's overall school grade (P, G1, G2, G3, G4, or
  G5) from the child profile management flow, as a single value per child — not per topic.
- **FR-002**: System MUST allow the child's school grade to be changed later from the same profile
  management flow, and MUST persist the current value so it is shown pre-filled the next time that
  flow is opened.
- **FR-003**: System MUST NOT present any control, in profile management or anywhere else, that
  asks a parent or child to manually pick a difficulty grade for an individual topic.
- **FR-004**: System MUST track, per child and per topic (competency) that has a graduated
  Grade 1–5 scale, an independent "current grade" value that is separate and distinct from that
  child's school grade.
- **FR-005**: The first time a child attempts a given topic (no prior attempts recorded for that
  child+topic), the system MUST initialize that topic's current grade to the child's school grade
  at that moment, floored to Grade 1 if the school grade is "P" and the topic has no "P" rung, or
  if no school grade has been set yet (practice MUST NOT be gated or delayed waiting for a school
  grade, per Constitution Principle I).
- **FR-006**: After each session in which a topic was practiced, the system MUST re-evaluate that
  topic's current grade using that topic's own most recent answers at its current grade (the
  existing mastery-engine rolling window: up to the most recent 50 answers at that grade, requiring
  at least 5 before a judgment is made):
  - **FR-006a**: ≥90% correct (the existing "mastered" cutoff) MUST move that topic's current grade
    up by exactly one grade, unless it is already at the topic's highest valid grade, in which case
    it MUST stay unchanged.
  - **FR-006b**: <50% correct MUST move that topic's current grade down by exactly one grade,
    unless it is already at the topic's lowest valid grade, in which case it MUST stay unchanged.
  - **FR-006c**: 50–89% correct MUST leave that topic's current grade unchanged.
  - **FR-006d**: Fewer than 5 qualifying answers at the current grade MUST leave that topic's
    current grade unchanged (no judgment made yet).
- **FR-007**: A topic's current grade MUST remain fixed for the duration of any session already in
  progress that includes that topic — re-evaluation (FR-006) MUST only take effect for that topic's
  next session, never mid-session.
- **FR-008**: Each topic's current grade MUST move independently of every other topic's current
  grade and independently of the child's school grade — adapting one topic's grade MUST NOT alter
  any other topic's grade or the school grade.
- **FR-009**: The practice-session picker MUST present only a topic selector (one checkbox per
  topic) and MUST NOT present any grade/level selector; each checked topic's session questions MUST
  be generated at that topic's own current current grade (FR-004/FR-006) automatically.
- **FR-010** *(superseded 2026-09-16, see User Story 4)*: The main/home screen MUST display, for
  each topic the child has attempted at least once, a single tag-style indicator combining that
  topic's name, its current grade, and its mastery score (or a clear "not enough attempts yet"
  indicator when the topic has fewer than the minimum qualifying attempts at its current grade) —
  replacing the prior single hardcoded "[Topic] mastery: X%" display.
- **FR-011** *(superseded 2026-09-16, see User Story 4)*: The main/home screen MUST NOT display a
  mastery tag for any topic the child has never attempted.
- **FR-012**: During an active practice session, each question presented to the child MUST be
  accompanied by a visible indicator of that specific question's own topic name and grade,
  including in a mixed session where consecutive questions belong to different topics and/or
  different grades.
- **FR-013**: A child's practice history and mastery signals recorded before this change MUST be
  preserved and MUST continue to determine each topic's current grade and mastery score going
  forward exactly as described in Edge Cases (no history lost, no grade silently reset to the
  school grade for a topic already in progress).
- **FR-014**: This feature MUST NOT change the mastery calculation formula itself
  (`specs/003-mastery-engine/spec.md`'s thresholds, minimum-attempts rule, and averaging behavior
  are reused as-is by FR-006, not redefined).
- **FR-015**: This feature applies only to topics with a graduated Grade 1–5 scale; a topic that
  exposes only a single baseline difficulty level (per Constitution Principle III) has no
  current-grade up/down movement and is unaffected by FR-004 through FR-009.

### Key Entities

- **School Grade**: a single value per child (P, G1–G5), set and changed by a parent through child
  profile management. Represents the child's actual school-year placement. Independent from, and
  never overwritten by, any topic's current grade.
- **Topic Current Grade**: a value (1–5) tracked independently per child and per topic
  (competency) with a graduated grade scale. Initialized from the child's School Grade the first
  time that topic is attempted, then automatically adapts up, down, or stays based on the child's
  recent performance at that grade for that topic, per FR-006. Fully independent across topics —
  one topic's current grade never influences another's.
- **Topic Mastery Tag**: a home-screen display unit, one per topic the child has attempted at
  least once, combining that topic's name, its current grade, and its mastery score/status into a
  single compact indicator.
- **In-Session Question Indicator**: a per-question display element in an active practice session
  showing that specific question's own topic name and grade.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent can set a child's school grade in under 10 seconds from the child profile
  management flow, and never encounters a per-topic grade control anywhere in the product.
- **SC-002**: 100% of a child's first-ever attempts at any topic are generated at that child's
  current school grade (or Grade 1 when the school grade is "P" and the topic has no "P" rung).
- **SC-003**: Across repeated sessions, a topic's current grade moves up after, and only after, a
  session judged strong per FR-006a; moves down after, and only after, a session judged weak per
  FR-006b; and never changes after a session judged average per FR-006c — verified against
  simulated session histories with known outcomes.
- **SC-004**: Two topics practiced by the same child can independently reach current grades that
  differ from each other by up to the full width of the grade scale (e.g. one topic at Grade 1
  while another is at Grade 5) with no cross-topic interference.
- **SC-005** *(superseded 2026-09-16, see User Story 4)*: 100% of home-screen mastery tags, when two
  or more topics have been practiced, show a distinct topic name, grade, and score per topic — a
  parent/child can never mistake one topic's tag for another's.
- **SC-006**: 100% of questions shown during a mixed session correctly display that specific
  question's own topic and grade, verified by comparing the displayed value against the question's
  underlying topic/grade for every question in a session.
- **SC-007**: Zero grade/level selection controls remain anywhere in the practice-session picker
  after this change ships.

## Assumptions

- "Topic" in this spec refers to each entry already checkable, one row per row, in the existing
  practice-session picker — today that list spans both the four graduated operations (addition,
  subtraction, multiplication, division) and the baseline-tier activities added by
  `specs/017-baseline-mastery-tracking/spec.md` (e.g. Counting & Quantities). This feature does not
  add, remove, or redefine which topics exist; FR-015 already scopes the up/down grade adaptation
  to graduated topics only, while the home-screen mastery tag (User Story 4) and in-session
  indicator (User Story 5) apply uniformly to every topic a child has attempted, graduated or
  baseline alike.
- The strong/average/weak thresholds and evaluation window (≥90% strong, <50% weak, 50-89% average,
  judged from up to the most recent 50 answers at the current grade with a minimum of 5) are a
  deliberate reuse of the existing mastery-engine's own conventions (`MASTERY_THRESHOLD = 90`,
  `MIN_ATTEMPTS_FOR_PERCENTAGE = 5`, `MAX_ATTEMPTS_CONSIDERED = 50` in
  `packages/core/mastery-engine`), plus one new "weak" cutoff at 50%, rather than an unrelated new
  formula — see Clarifications.
- A topic's current grade is re-evaluated once per completed session (not live, mid-question), per
  the Clarifications answer — this keeps the in-session grade indicator (User Story 5) stable and
  predictable within a single session.
- The existing dormant `deriveCurrentGrade`/swing-block logic in `packages/core/daily-practice` is
  superseded by this feature's FR-006 up/down/stay rule for the purpose of determining a topic's
  practice grade; whether any other part of that package remains useful is an implementation
  decision, not a product requirement of this spec.
- The home screen's per-topic mastery tag (User Story 4) shows only topics already attempted at
  least once; a parent/child discovers new topics through the practice-session picker itself, not
  through a home-screen placeholder for unattempted topics.
- This feature does not change how many operations a session can mix, session length, or
  single-attempt-then-reveal feedback behavior — those remain exactly as defined in
  `specs/015-mixed-operations-grade-rename/spec.md`.
- This feature does not change the target-grade concept (a competency's own fixed curriculum
  placement, `specs/015-mixed-operations-grade-rename/spec.md` FR-009) — School Grade and Topic
  Current Grade are two more concepts that must remain visibly distinct from target Grade wherever
  more than one could appear together, consistent with that existing requirement.
