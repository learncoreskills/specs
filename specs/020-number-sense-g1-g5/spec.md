# Feature Specification: Number Sense Mastery Tracking (Grades 1-5)

**Feature Branch**: `020-number-sense-g1-g5`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "Add tracked, practicable mathematics exercises for the 'number
sense' skill area (framework section B1) across grades G1 through G5, following the same pattern
used in spec 017 (baseline-mastery-tracking) which turned reference-only pre-school skills into
real exercise modules with mastery tracking. Covers counting/reading/writing/ordering numbers of
increasing range, skip counting, odd/even, ordinal numbers, negative numbers, primes/factors/
multiples, square numbers, and Roman numerals — currently reference-only text in
apps/web/src/skillsFrameworkSkills.ts."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Child practices a number-sense skill and sees progress (Priority: P1)

A child opens the practice app and can choose from exercises that build core number sense —
counting and ordering numbers in a range appropriate to their grade, recognising odd and even
numbers, using ordinal numbers, working with negative numbers, finding primes/factors/multiples,
recognising square numbers, or reading Roman numerals — instead of these skills existing only as
text a parent can read. As they answer, they get immediate right/wrong feedback, and their
performance accumulates toward a mastery score for that specific competency, the same way it
already does for existing Grade 1-5 mathematics competencies.

**Why this priority**: Without this, every number-sense skill besides the four pre-school ("P")
items and the four arithmetic operations remains invisible to the actual practice loop (Principle
I) — this is the foundation every other story depends on.

**Independent Test**: Can be fully tested by selecting a single number-sense exercise module (e.g.
counting-and-number-range), completing a session, and confirming a mastery percentage for the
underlying competency is computed and persists across sessions.

**Acceptance Scenarios**:

1. **Given** a child profile with no prior number-sense activity, **When** the child completes a
   number-sense exercise correctly several times across separate sessions, **Then** the mastery
   percentage for that competency increases and is stored against their profile.
2. **Given** a child answers a number-sense question incorrectly, **When** the answer is
   submitted, **Then** the system shows that it was incorrect and does not count it toward mastery
   as if it were correct.
3. **Given** a child has been practicing only arithmetic (addition/subtraction/multiplication/
   division) competencies, **When** they open the practice picker, **Then** number-sense modules
   are also available to start, without needing to "finish" anything first.

---

### User Story 2 - Every new topic ramps in difficulty and adapts automatically (Priority: P2)

A child practicing any of the new number-sense topics (not just counting-and-number-range) starts
at a sensible difficulty and gets harder or easier questions as they keep practicing, the same way
existing topics like addition already adapt automatically per child performance (spec 019) — a
child does not need to, and cannot, manually pick a difficulty level for these topics either.

**Why this priority**: Every competency positioned within the Grade 1-5 scale must expose a real
difficulty ramp, not a single flat level (Principle III) — without this, a topic is either trivial
or impossible for most of the children who practice it, and it cannot participate in the existing
automatic per-topic grade progression.

**Independent Test**: Can be fully tested by exercising each new competency across its full range
of internal difficulty levels and confirming later levels generate harder questions than earlier
ones, then completing enough sessions at one level with strong/weak performance and confirming the
topic's internal level moves up/down automatically per the existing per-topic progression rule.

**Acceptance Scenarios**:

1. **Given** a child working at a new competency's lowest internal difficulty level, **When** they
   practice it, **Then** the questions are noticeably simpler than at that competency's highest
   level (e.g. counting-and-number-range stays within 100 at its lowest level and reaches
   1,000,000 at its highest).
2. **Given** a child has performed strongly across enough sessions at a topic's current internal
   level, **When** they next start that topic, **Then** the topic's internal level has moved up by
   one, exactly as the existing per-topic grade progression already does for other competencies.

---

### User Story 3 - Parent sees real number-sense progress in existing reports (Priority: P3)

A parent who already uses the progression radar chart and the advancement report table now sees
number-sense competencies represented there too, with real mastery numbers, alongside the existing
arithmetic and baseline rows.

**Why this priority**: The reports are where parents actually consume mastery information;
tracking mastery that never reaches those views delivers little visible value. This depends on
User Story 1 existing first (there must be real data to show).

**Independent Test**: Can be fully tested by giving a child profile some number-sense practice
history, then opening the progression radar chart and the advancement report table and confirming
number-sense competencies/mastery appear alongside existing Grade 1-5 mathematics entries.

**Acceptance Scenarios**:

1. **Given** a child has practiced one or more number-sense competencies, **When** a parent opens
   the advancement report table, **Then** rows for those competencies appear with a mastery score
   at the correct grade.
2. **Given** a child has no number-sense practice history yet, **When** a parent opens the
   progression radar chart at a grade with number-sense content, **Then** that dimension shows
   zero/no-data rather than being omitted or silently merged into another competency.

---

### Edge Cases

- What happens when a child answers a non-numeric number-sense question (e.g. choosing "odd" or
  "even", tapping the ordinal position, selecting a Roman numeral) — right/wrong feedback and
  mastery accounting must work the same as for a typed numeric answer.
- The primes-factors-multiples competency must not generate a number with an ambiguous or
  contested answer (e.g. 1, which is neither prime nor composite by convention) as a "is this
  prime?" question.
- A number-sense competency introduced at a single grade in the framework (e.g. Roman numerals at
  G5) must still expose a real internal difficulty ramp and produce a meaningful,
  non-trivially-saturated mastery signal from repeated varied questions, not an automatic 100%
  after one attempt (Principle II/III) — "introduced at one grade" describes when the framework
  expects it mastered, not a single flat difficulty level.
- How does the advancement report table distinguish a competency with zero attempts yet from one
  that's genuinely at 0% mastery after attempts, so parents don't misread "not started" as
  "struggling" — same distinction already required for the baseline tier (spec 017).
- What happens when a child is working on the counting-and-number-range competency and is placed
  at a difficulty level below or above their nominal grade (non-linear progression) — the
  generated number range must follow the difficulty level actually selected, not the child's
  nominal grade.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide tracked, practicable mathematics competencies covering the
  number-sense skills currently listed as reference-only text in `skillsFrameworkSkills.ts` for
  grades G1 through G5: counting forwards/backwards and reading/writing/ordering numbers of
  increasing range; skip counting in 2s, 5s and 10s; odd and even numbers; ordinal numbers;
  negative numbers on a number line; primes, factors and common multiples; square numbers to
  12×12; and Roman numerals to 1,000.
- **FR-002**: These skills MUST be grouped into exactly eight independently practicable exercise
  modules:
  1. **counting-and-number-range** — introduced at G1, ramping the countable/readable/writable/
     orderable number range from 100 (G1) to 1,000 (G2) to 10,000 (G3) to 1,000,000 (G4) across
     its internal difficulty levels.
  2. **skip-counting** (introduced G1) — counting in 2s, 5s and 10s, ramping in starting point,
     step size and range.
  3. **odd-and-even** (introduced G1) — identifying whether a number is odd or even and testing a
     number, ramping in number size and question complexity.
  4. **ordinal-numbers** (introduced G1) — using ordinal numbers (first, second, tenth, ...),
     ramping in range and complexity.
  5. **negative-numbers** (introduced G4) — placing and interpreting negative numbers on a number
     line, including temperature and debt contexts, ramping in range and context complexity.
  6. **primes-factors-multiples** (introduced G5) — identifying primes below 50, finding factors
     of a number below 100, and finding common multiples of two small numbers, ramping in number
     size and which of the three question types are mixed in.
  7. **square-numbers** (introduced G5) — recognising square numbers and knowing the squares to
     12×12, ramping in range and in recognition vs. recall.
  8. **roman-numerals** (introduced G5) — reading and writing Roman numerals to 1,000, ramping in
     range and in reading vs. writing.
- **FR-003**: Each module MUST be independently selectable and practicable, consistent with how
  existing Grade 1-5 mathematics exercises work, and MUST NOT require completing any other module
  first.
- **FR-004**: The system MUST compute and persist a mastery score per number-sense competency
  using the same sustained-performance mastery rules already applied to existing Grade 1-5 and
  baseline competencies — a single correct answer or one short streak MUST NOT be sufficient to
  report high mastery.
- **FR-005**: Every one of the eight competencies MUST generate questions whose difficulty matches
  the internal difficulty level actually selected for a given practice session (not necessarily
  the child's nominal school grade), consistent with the product's non-linear progression rule —
  e.g. counting-and-number-range's number range follows its current internal level, not the
  child's school grade.
- **FR-006**: All eight competencies are positioned within the Grade 1-5 scale (none is a
  baseline/"P" competency), so each MUST expose multiple internal difficulty levels of genuinely
  increasing complexity, per Constitution Principle III — none of the eight may be a single flat
  difficulty level, including the five competencies introduced at a single framework grade
  (skip-counting, odd-and-even, ordinal-numbers, negative-numbers, primes-factors-multiples,
  square-numbers, roman-numerals). "Introduced at grade X" describes the framework's mastery-by
  target, not a single practiced difficulty.
- **FR-006a**: Each of the eight competencies' internal difficulty level MUST automatically
  progress up or down based on the child's performance at their current level, using the same
  per-topic automatic grade progression already applied to existing mathematics competencies
  (spec 019) — independently of the child's overall school grade and of every other competency's
  current level.
- **FR-007**: Question generation for every new competency MUST be deterministic for a given
  competency, difficulty level and seed, consistent with how existing exercises generate
  questions.
- **FR-008**: Exercises MUST support answer formats beyond typed numbers where the skill calls for
  it (e.g. choosing odd/even, selecting an ordinal position, choosing a Roman numeral), while still
  validating each answer as unambiguously correct or incorrect.
- **FR-009**: The primes-factors-multiples competency MUST NOT generate ambiguous "is this prime"
  questions for the number 1.
- **FR-010**: All eight new competencies MUST be selectable in the same grade-selection control
  already used to view the progression radar chart one grade at a time; selecting a grade MUST
  show that grade's number-sense competencies alongside its other mathematics competencies, with
  an explicit no-data state when a child has no practice history yet for a given competency
  (distinct from genuine 0% mastery after attempts).
- **FR-011**: The advancement report table MUST include rows for all eight new competencies
  alongside existing mathematics rows, at their correct grade label, with the same
  no-data-vs-zero-mastery distinction as FR-010.
- **FR-012**: The existing reference text for these skills in the parent-facing competency
  reference MUST remain textually consistent with the descriptions of the newly tracked
  competencies — the reference text and the tracked competency set MUST describe the same skills,
  not diverge over time.

### Key Entities

- **Number-Sense Competency**: One of the eight tracked mathematics skills introduced by this
  feature; has its own identity, description, introduction grade, an internal difficulty ramp of
  multiple levels, and a mastery score — positioned within the existing Grade 1-5 mathematics
  competency set and subject to the same automatic per-topic level progression as other
  Grade 1-5 competencies.
- **Number-Sense Exercise Module**: One of the eight practicable modules
  (counting-and-number-range, skip-counting, odd-and-even, ordinal-numbers, negative-numbers,
  primes-factors-multiples, square-numbers, roman-numerals); generates questions for the
  competency or competency-level it covers and records attempts toward its mastery score.
- **Mastery Record (number sense)**: The per-child, per-number-sense-competency record of
  attempts and computed mastery, consumed by the progression radar chart and the advancement
  report table the same way existing mastery records already are.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child with no prior activity can start and complete a number-sense exercise
  session in under 2 minutes without any adult assistance beyond the app's own instructions.
- **SC-002**: After a child has attempted a number-sense competency across at least 3 separate
  sessions, its mastery score reflects that sustained history rather than only the most recent
  session (no single session can move mastery from 0% to 100%).
- **SC-003**: 100% of the number-sense skills listed in FR-001 are covered by exactly one of the
  eight exercise modules, with no skill left unpracticeable and no skill duplicated across modules.
- **SC-004**: A parent can find their child's number-sense progress in the advancement report
  table and the progression radar chart without navigating outside those two existing views.
- **SC-005**: A child practicing the counting-and-number-range competency at any of its difficulty
  levels always receives questions within the number range documented for that level, with zero
  questions observed outside that range across a representative sample of generated sessions.
- **SC-006**: For each of the eight competencies, a sample of questions generated at its lowest
  internal difficulty level is measurably easier (by the dimension that competency ramps on — e.g.
  number range, digit count, or number of mixed question types) than a sample generated at its
  highest level, confirming no competency is a single flat difficulty.

## Assumptions

- The counting-and-number-range competency treats "counts forwards/backwards", "reads and writes
  numbers", and "orders numbers on a number line" as one underlying skill that ramps by number
  range across grades G1-G4, consistent with how the existing mental-arithmetic competencies treat
  a single skill as ramping across grades via internal difficulty levels (spec 002/014/015).
- Skip-counting, odd-and-even, ordinal-numbers, negative-numbers, primes-factors-multiples,
  square-numbers and roman-numerals are each introduced at a single framework grade, but per
  Constitution Principle III each still exposes its own multi-level internal difficulty ramp
  (increasing range/complexity within that one skill) and adapts automatically per spec 019 — the
  framework's single-grade tag is not a single-difficulty-level design, unlike the baseline ("P")
  tier's genuinely flat competencies (spec 017), which sit below Grade 1 and are exempt.
- The exact number of internal difficulty levels for each of the eight competencies (e.g. whether
  a single-framework-grade skill uses 3, 4 or 5 internal levels) is a design decision left to
  planning, not fixed by this spec — the requirement is only that each exposes more than one and
  that they ramp in genuine complexity.
- This feature only adds new mathematics competencies; it does not modify the existing arithmetic
  (addition/subtraction/multiplication/division) competencies or the baseline ("P") tier.
- As with all existing mathematics content, this feature stays within the mathematics-only product
  constraint — no other subject area is affected.
