# Feature Specification: Place Value Mastery Tracking (Grades 1-5)

**Feature Branch**: `021-place-value-g1-g5`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "Add tracked, practicable mathematics exercises for the 'place
value' skill area (framework section B2) across grades G1 through G5, following the same pattern
used in spec 020 (number-sense-g1-g5). Covers understanding tens/units through millions and
decimal place value, instantly adding/subtracting powers of ten, rounding whole numbers and
decimals, and multiplying/dividing by powers of ten — currently reference-only text in
apps/web/src/skillsFrameworkSkills.ts."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Child practices a place-value skill and sees progress (Priority: P1)

A child opens the practice app and can choose from exercises that build place-value understanding
— reading what each digit in a number is worth, instantly adjusting a number by a power of ten,
rounding a number, or multiplying/dividing by 10, 100 or 1,000 — instead of these skills existing
only as text a parent can read. As they answer, they get immediate right/wrong feedback, and their
performance accumulates toward a mastery score for that specific competency, the same way it
already does for existing Grade 1-5 mathematics competencies.

**Why this priority**: Without this, every place-value skill remains invisible to the actual
practice loop (Principle I) — this is the foundation every other story depends on.

**Independent Test**: Can be fully tested by selecting a single place-value exercise module (e.g.
place-value-understanding), completing a session, and confirming a mastery percentage for the
underlying competency is computed and persists across sessions.

**Acceptance Scenarios**:

1. **Given** a child profile with no prior place-value activity, **When** the child completes a
   place-value exercise correctly several times across separate sessions, **Then** the mastery
   percentage for that competency increases and is stored against their profile.
2. **Given** a child answers a place-value question incorrectly, **When** the answer is
   submitted, **Then** the system shows that it was incorrect and does not count it toward mastery
   as if it were correct.
3. **Given** a child has been practicing only arithmetic or number-sense competencies, **When**
   they open the practice picker, **Then** place-value modules are also available to start,
   without needing to "finish" anything first.

---

### User Story 2 - Content ramps in difficulty and adapts automatically (Priority: P2)

A child practicing any place-value topic starts at a sensible difficulty and gets harder or easier
questions as they keep practicing, the same way existing topics like addition or the Grade 1-5
number-sense topics already adapt automatically per child performance — a child does not need to,
and cannot, manually pick a difficulty level.

**Why this priority**: Every competency positioned within the Grade 1-5 scale must expose a real
difficulty ramp, not a single flat level (Constitution Principle III) — without this, a topic is
either trivial or impossible for most of the children who practice it, and it cannot participate
in the existing automatic per-topic grade progression.

**Independent Test**: Can be fully tested by exercising each new competency across its full range
of internal difficulty levels and confirming later levels generate harder questions than earlier
ones, then completing enough sessions at one level with strong/weak performance and confirming the
topic's internal level moves up/down automatically per the existing per-topic progression rule.

**Acceptance Scenarios**:

1. **Given** a child working at a new competency's lowest internal difficulty level, **When** they
   practice it, **Then** the questions are noticeably simpler than at that competency's highest
   level (e.g. place-value-understanding asks about tens/units at its lowest level and decimal
   tenths/hundredths/thousandths at its highest).
2. **Given** a child has performed strongly across enough sessions at a topic's current internal
   level, **When** they next start that topic, **Then** the topic's internal level has moved up by
   one, exactly as the existing per-topic grade progression already does for other competencies.

---

### User Story 3 - Parent sees real place-value progress in existing reports (Priority: P3)

A parent who already uses the progression radar chart and the advancement report table now sees
place-value competencies represented there too, with real mastery numbers, alongside existing
mathematics rows.

**Why this priority**: The reports are where parents actually consume mastery information;
tracking mastery that never reaches those views delivers little visible value. This depends on
User Story 1 existing first (there must be real data to show).

**Independent Test**: Can be fully tested by giving a child profile some place-value practice
history, then opening the progression radar chart and the advancement report table and confirming
place-value competencies/mastery appear alongside existing Grade 1-5 mathematics entries.

**Acceptance Scenarios**:

1. **Given** a child has practiced one or more place-value competencies, **When** a parent opens
   the advancement report table, **Then** rows for those competencies appear with a mastery score
   at the correct grade.
2. **Given** a child has no place-value practice history yet, **When** a parent opens the
   progression radar chart at a grade with place-value content, **Then** that dimension shows
   zero/no-data rather than being omitted or silently merged into another competency.

---

### Edge Cases

- What happens when a child answers a non-numeric place-value question (e.g. choosing which digit
  holds the "tens" place, or picking the correctly rounded value from a set of options) — right/
  wrong feedback and mastery accounting must work the same as for a typed numeric answer.
- The rounding-numbers competency must never generate a number that sits exactly halfway between
  two rounding targets in a way that has no single defensible correct answer under the standard
  "round half up" convention (e.g. rounding 25 to the nearest 10 must have one unambiguous
  expected answer, consistently applied).
- A single-grade competency (e.g. add-subtract-powers-of-ten, introduced at G3) must still produce
  a meaningful, non-trivially-saturated mastery signal from repeated varied questions, not an
  automatic 100% after one attempt (Principle II).
- How does the advancement report table distinguish a competency with zero attempts yet from one
  that's genuinely at 0% mastery after attempts, so parents don't misread "not started" as
  "struggling" — same distinction already required for existing competencies.
- What happens when a child is working on the place-value-understanding competency and is placed
  at a difficulty level below or above their nominal grade (non-linear progression) — the
  generated question's number range/place must follow the difficulty level actually selected, not
  the child's nominal grade.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide tracked, practicable mathematics competencies covering the
  place-value skills currently listed as reference-only text in `skillsFrameworkSkills.ts` for
  grades G1 through G5: understanding a number as tens/units through millions and decimal place
  value; instantly adding/subtracting 1, 10, 100 and 1,000 to/from any number; rounding whole
  numbers and decimals; and multiplying/dividing by 10, 100 and 1,000.
- **FR-002**: These skills MUST be grouped into exactly four independently practicable exercise
  modules:
  1. **place-value-understanding** — one competency spanning grades G1-G5 via internal difficulty
     levels, ramping from identifying tens/units in a two-digit number (G1) to hundreds/tens/units
     and per-digit value in a three-digit number (G2) to thousands (G3) to millions (G4) to
     decimal place value — tenths, hundredths, thousandths (G5).
  2. **add-subtract-powers-of-ten** (introduced G3) — instantly adding/subtracting 1, 10, 100 or
     1,000 to/from any number.
  3. **rounding-numbers** (introduced G4) — rounding whole numbers to the nearest 10, 100 or
     1,000, ramping to rounding decimals to a given number of decimal places.
  4. **multiply-divide-by-powers-of-ten** (introduced G5) — multiplying and dividing by 10, 100
     and 1,000.
- **FR-003**: Each module MUST be independently selectable and practicable, consistent with how
  existing Grade 1-5 mathematics exercises work, and MUST NOT require completing any other module
  first.
- **FR-004**: The system MUST compute and persist a mastery score per place-value competency using
  the same sustained-performance mastery rules already applied to existing Grade 1-5 and baseline
  competencies — a single correct answer or one short streak MUST NOT be sufficient to report high
  mastery.
- **FR-005**: Every one of the four competencies MUST generate questions whose difficulty matches
  the internal difficulty level actually selected for a given practice session (not necessarily
  the child's nominal school grade), consistent with the product's non-linear progression rule.
- **FR-006**: All four competencies are positioned within the Grade 1-5 scale (none is a
  baseline/"P" competency), so each MUST expose multiple internal difficulty levels of genuinely
  increasing complexity, per Constitution Principle III — none of the four may be a single flat
  difficulty level, including add-subtract-powers-of-ten, which is introduced at a single
  framework grade (G3).
- **FR-007**: Each of the four competencies' internal difficulty level MUST automatically progress
  up or down based on the child's performance at their current level, using the same per-topic
  automatic grade progression already applied to existing mathematics competencies (spec 019) —
  independently of the child's overall school grade and of every other competency's current
  level.
- **FR-008**: Question generation for every new competency MUST be deterministic for a given
  competency, difficulty level and seed, consistent with how existing exercises generate
  questions.
- **FR-009**: Exercises MUST support answer formats beyond typed numbers where the skill calls for
  it (e.g. choosing which digit holds a given place, choosing a correctly rounded value from a
  small set of options), while still validating each answer as unambiguously correct or incorrect.
- **FR-010**: The rounding-numbers competency MUST apply a single, consistent tie-breaking
  convention ("round half up") for any number sitting exactly halfway between two rounding
  targets, so every generated question has exactly one defensible correct answer.
- **FR-011**: All four new competencies MUST be selectable in the same grade-selection control
  already used to view the progression radar chart one grade at a time; selecting a grade MUST
  show that grade's place-value competencies alongside its other mathematics competencies, with an
  explicit no-data state when a child has no practice history yet for a given competency (distinct
  from genuine 0% mastery after attempts).
- **FR-012**: The advancement report table MUST include rows for all four new competencies
  alongside existing mathematics rows, at their correct grade label, with the same
  no-data-vs-zero-mastery distinction as FR-011.
- **FR-013**: The existing reference text for these skills in the parent-facing competency
  reference MUST remain textually consistent with the descriptions of the newly tracked
  competencies — the reference text and the tracked competency set MUST describe the same skills,
  not diverge over time.

### Key Entities

- **Place-Value Competency**: One of the four tracked mathematics skills introduced by this
  feature; has its own identity, description, introduction grade, an internal difficulty ramp of
  multiple levels, and a mastery score — positioned within the existing Grade 1-5 mathematics
  competency set and subject to the same automatic per-topic level progression as other Grade 1-5
  competencies.
- **Place-Value Exercise Module**: One of the four practicable modules
  (place-value-understanding, add-subtract-powers-of-ten, rounding-numbers,
  multiply-divide-by-powers-of-ten); generates questions for the competency or competency-level it
  covers and records attempts toward its mastery score.
- **Mastery Record (place value)**: The per-child, per-place-value-competency record of attempts
  and computed mastery, consumed by the progression radar chart and the advancement report table
  the same way existing mastery records already are.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child with no prior activity can start and complete a place-value exercise session
  in under 2 minutes without any adult assistance beyond the app's own instructions.
- **SC-002**: After a child has attempted a place-value competency across at least 3 separate
  sessions, its mastery score reflects that sustained history rather than only the most recent
  session (no single session can move mastery from 0% to 100%).
- **SC-003**: 100% of the place-value skills listed in FR-001 are covered by exactly one of the
  four exercise modules, with no skill left unpracticeable and no skill duplicated across modules.
- **SC-004**: A parent can find their child's place-value progress in the advancement report table
  and the progression radar chart without navigating outside those two existing views.
- **SC-005**: A child practicing the place-value-understanding competency at any of its five
  difficulty levels always receives questions about the place-value scope documented for that
  level, with zero questions observed outside that scope across a representative sample of
  generated sessions.
- **SC-006**: For each of the four competencies, a sample of questions generated at its lowest
  internal difficulty level is measurably easier (by the dimension that competency ramps on — e.g.
  number size, place-value scope, or rounding precision) than a sample generated at its highest
  level, confirming no competency is a single flat difficulty.

## Assumptions

- The place-value-understanding competency treats "identifying what each digit represents" and
  "decomposing/recombining a number by place" as one underlying skill that ramps by place-value
  scope across grades G1-G5, consistent with how spec 020's counting-and-number-range competency
  treats a single skill as ramping across grades via internal difficulty levels.
- Add-subtract-powers-of-ten is introduced at a single framework grade (G3) but, per Constitution
  Principle III, still exposes its own multi-level internal difficulty ramp (increasing number
  size/complexity) and adapts automatically per spec 019 — the framework's single-grade tag is not
  a single-difficulty-level design, unlike the baseline ("P") tier's genuinely flat competencies,
  which sit below Grade 1 and are exempt.
- The exact number of internal difficulty levels for each of the four competencies is a design
  decision left to planning, not fixed by this spec — the requirement is only that each exposes
  more than one and that they ramp in genuine complexity.
- This feature only adds new mathematics competencies; it does not modify the existing arithmetic,
  number-sense, or baseline ("P") competencies.
- As with all existing mathematics content, this feature stays within the mathematics-only product
  constraint — no other subject area is affected.
