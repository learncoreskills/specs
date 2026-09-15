# Feature Specification: Baseline (Pre-School) Tracked Mastery Tier

**Feature Branch**: `017-baseline-mastery-tracking`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "Add a tracked baseline pre-school tier (B, reusing the existing 'P' label) below Grade 1 for the mathematics subject, matching the ten P-tier skills already documented as reference text in apps/web/src/skillsFrameworkSkills.ts (counting to 20, subitizing to 5, comparing groups, recognising digits 0-9, adding/subtracting small quantities with objects, direct comparison of objects, order of the day, days of the week, naming circle/square/triangle/rectangle, positional language). Unlike that existing reference-only tier, this must be a real trackable/practiced tier like G1-G5: children can practice it and mastery is tracked, surfaced through six exercise modules (counting-quantities, concrete-addition-subtraction, direct-comparison, calendar-time-basics, shape-recognition, positional-language), and reflected in the existing progression radar chart and advancement report table."

## Clarifications

### Session 2026-09-15

- Q: Should the baseline ("P") tier become a selectable value in the existing per-grade radar
  chart's grade selector (viewed one tier at a time, same as G1-G5 today), or should it get its
  own separate always-visible section that doesn't use that selector? → A: Extend the grade
  selector — "P" becomes a value alongside 1-5 in the existing grade-selection control, and
  selecting it shows baseline-area mastery on the same radar component, exactly like selecting
  any other grade does today.
- Q: The radar chart's existing mathematics-area list has a natural home for nine of the ten
  baseline skills, but none for positional language (on/under/behind/between/next to) — how
  should that one skill be handled for radar purposes? → A: Fold it into the existing "geometry"
  area alongside shape-recognition, rather than adding a new area or leaving it off the radar.
- Q: Should each baseline competency expose multiple internal difficulty levels the way G1-G5
  competencies do (e.g. addition ramps from simple at grade 1 to complex at grade 5 within one
  competency), or is baseline meant to be a single flat level per skill? → A: Single flat level
  per baseline competency. Per the user's explanation of the intended model: a subject's skills
  are listed by grade, and a named skill (e.g. addition) keeps the same module across grades with
  complexity increasing per grade — that multi-grade ramp is what "grade 1 vs. grade 5" means for
  a skill that spans grades. Baseline sits before that scale entirely, as the expected-but-not-
  hard-gated skill set for a child's age band (a child MAY attempt Grade 1+ content early for a
  skill they're ahead on — non-linear progression is unaffected — but baseline itself is not
  itself further subdivided into sub-levels). This is compatible with the competency data model,
  which already allows a competency to declare as few as one difficulty level.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Child practices a baseline (pre-Grade-1) skill and sees progress (Priority: P1)

A child who is not yet ready for Grade 1 mathematics opens the practice app and is offered
exercises pitched at their actual level — counting objects, recognising shapes, comparing
quantities — instead of only Grade 1+ arithmetic. As they answer, they get immediate
right/wrong feedback, and their performance accumulates toward a mastery score for that specific
baseline skill, the same way it already does for a Grade 1-5 competency.

**Why this priority**: Without this, the "P" skills exist only as text a parent reads, not
something a young child can actually do in the app — the core practice loop (Principle I) simply
does not exist yet for this age band. This is the foundation every other story depends on.

**Independent Test**: Can be fully tested by selecting a single baseline exercise module (e.g.
counting-quantities), completing a session, and confirming a mastery percentage for the underlying
competency is computed and persists across sessions.

**Acceptance Scenarios**:

1. **Given** a child profile with no prior baseline activity, **When** the child completes a
   counting-quantities exercise correctly several times across separate sessions, **Then** the
   mastery percentage for that competency increases and is stored against their profile.
2. **Given** a child answers a baseline question incorrectly, **When** the answer is submitted,
   **Then** the system shows that it was incorrect and does not count it toward mastery as if it
   were correct.
3. **Given** a child has been practicing only Grade 1+ competencies, **When** they open the
   practice picker, **Then** baseline modules are also available to start, without needing to
   "finish" anything first.

---

### User Story 2 - Parent sees real baseline progress in existing reports (Priority: P2)

A parent who already uses the progression radar chart and the advancement report table to see
their child's mathematics mastery now sees the baseline skills represented there too, with real
numbers, instead of mathematics being implicitly assumed to start at Grade 1.

**Why this priority**: The reports are where parents actually consume mastery information;
tracking mastery that never reaches those views delivers little visible value. This depends on
User Story 1 existing first (there must be real data to show).

**Independent Test**: Can be fully tested by giving a child profile some baseline practice
history, then opening the progression radar chart and the advancement report table and confirming
baseline competencies/mastery appear alongside Grade 1-5 mathematics entries.

**Acceptance Scenarios**:

1. **Given** a child has practiced one or more baseline competencies, **When** a parent opens the
   advancement report table, **Then** rows for those baseline competencies appear with a mastery
   score, using the same "P" label already shown in the competency reference.
2. **Given** a child has no baseline practice history yet, **When** a parent opens the progression
   radar chart, **Then** the baseline dimension shows zero/no-data rather than being omitted or
   silently merged into Grade 1.

---

### User Story 3 - Child works on baseline and Grade 1+ skills in parallel (Priority: P3)

A child who is already comfortable with some Grade 1 content but still missing a specific baseline
skill (e.g. they can add within 20 but don't yet reliably name the days of the week) can practice
both without the system forcing a strict baseline-before-Grade-1 order.

**Why this priority**: This is a direct application of the product's existing non-linear
progression rule to the new tier; it is lower priority than getting the tier to exist and be
visible at all, but is necessary to avoid a regression on that rule.

**Independent Test**: Can be fully tested by having a child profile with existing Grade 1+ mastery
data, then confirming baseline modules are immediately selectable and produce independent mastery
tracking with no gating or prerequisite-completion requirement.

**Acceptance Scenarios**:

1. **Given** a child already has partial or full mastery of one or more Grade 1 competencies,
   **When** they open a baseline exercise module, **Then** it is available to practice immediately,
   with no prerequisite lock.

---

### Edge Cases

- What happens when a child answers a non-numeric baseline question (e.g. tapping the "triangle"
  shape, or choosing which of two groups has more) — the right/wrong feedback and mastery
  accounting must work the same as for a numeric answer.
- A baseline module, being a single flat difficulty level rather than a 1-5 ramp, must still
  produce a meaningful, non-trivially-saturated mastery signal from repeated varied questions, not
  an automatic 100% after one attempt (Principle II).
- How does the advancement report table distinguish a competency with zero baseline attempts yet
  from one that's genuinely at 0% mastery after attempts, so parents don't misread "not started" as
  "struggling"?
- What happens when the same underlying skill idea appears at both the baseline tier (e.g.
  "adds and subtracts small quantities with objects") and Grade 1 (e.g. "adds and subtracts within
  20 mentally") — the two must remain distinct tracked competencies, not the same competency
  re-used across tiers.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a trackable baseline mathematics tier, positioned before Grade 1
  in the difficulty progression, reusing the existing "P" label already shown in the parent-facing
  competency reference.
- **FR-002**: The baseline tier MUST cover all ten skills currently listed under the mathematics
  "P" entry: counting objects to 20; subitizing quantities to 5; comparing two groups by quantity;
  recognising written digits 0-9; adding/subtracting small quantities with objects present;
  comparing objects directly (length, weight, capacity); ordering the parts of a day; naming the
  days of the week; naming circle/square/triangle/rectangle; and using positional language
  (on/under/behind/between/next to).
- **FR-003**: The ten baseline skills MUST be grouped into exactly six independently practicable
  exercise modules, so a child gets focused practice per module rather than one module per skill:
  1. **counting-quantities** — counting to 20, subitizing to 5, comparing two groups, recognising
     digits 0-9.
  2. **concrete-addition-subtraction** — adding/subtracting small quantities with objects visibly
     present.
  3. **direct-comparison** — longer/shorter, heavier/lighter, holds-more/less.
  4. **calendar-time-basics** — order of the day, days of the week.
  5. **shape-recognition** — circle, square, triangle, rectangle.
  6. **positional-language** — on/under/behind/between/next to.
- **FR-004**: Each baseline exercise module MUST be an independent module a child can select and
  practice on its own, consistent with how existing Grade 1-5 mathematics exercises work.
- **FR-005**: The system MUST compute and persist a mastery score per baseline competency using the
  same sustained-performance mastery rules already applied to Grade 1-5 competencies — a single
  correct answer or one short streak MUST NOT be sufficient to report high mastery.
- **FR-006**: The baseline tier represents the expected skill set for a child's age band and MUST
  be presented as the recommended starting content for a new/young profile, but MUST NOT act as a
  hard gate: a child MUST be able to practice baseline and Grade 1-5 mathematics competencies in
  the same profile, in any order or in parallel, with no requirement to complete baseline before
  starting Grade 1 (mirrors the existing soft, non-blocking prerequisite pattern already used
  between other competencies).
- **FR-007**: Baseline question generation MUST be deterministic for a given competency and seed,
  consistent with how existing exercises generate questions. Unlike Grade 1-5 competencies, each
  baseline competency exposes exactly one difficulty level, not a 1-5 ramp.
- **FR-008**: Baseline exercises MUST support answer formats beyond typed numbers where the skill
  calls for it (e.g. selecting an on-screen object or shape, choosing which of two groups has more),
  while still validating each answer as unambiguously correct or incorrect.
- **FR-009**: The baseline tier MUST be selectable in the same grade-selection control already
  used to view the progression radar chart one tier at a time; selecting it MUST show the radar
  chart for baseline areas' mastery, showing an explicit no-data state when a child has no
  baseline practice history yet (distinct from a genuine 0% mastery after attempts). The
  positional-language skill MUST be represented under the existing "geometry" radar area
  alongside shape-recognition, rather than as a separate area.
- **FR-010**: The advancement report table MUST include rows for baseline competencies alongside
  existing Grade 1-5 mathematics rows, labeled "P", with the same no-data-vs-zero-mastery
  distinction as FR-009.
- **FR-011**: The existing "P"-tier reference text in the parent-facing competency reference MUST
  remain textually consistent with the descriptions of the newly tracked baseline competencies —
  the reference text and the tracked competency set MUST describe the same ten skills, not diverge
  over time.
- **FR-012**: A baseline-tier skill and a same-topic Grade 1 skill (e.g. concrete
  addition/subtraction with objects vs. mental addition/subtraction within 20) MUST be tracked as
  distinct competencies with independent mastery scores, never merged into one.

### Key Entities

- **Baseline Competency**: One of the ten mathematics skills tracked at the "P" tier; has its own
  identity, description, and mastery score, independent of but positioned before the Grade 1-5
  competencies in the progression.
- **Baseline Exercise Module**: One of the six practicable modules (counting-quantities,
  concrete-addition-subtraction, direct-comparison, calendar-time-basics, shape-recognition,
  positional-language); generates questions for the baseline competencies it covers and records
  attempts toward their mastery scores.
- **Mastery Record (baseline)**: The per-child, per-baseline-competency record of attempts and
  computed mastery, consumed by the progression radar chart and the advancement report table the
  same way Grade 1-5 mastery records already are.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child with no prior activity can start and complete a baseline exercise session in
  under 2 minutes without any adult assistance beyond the app's own instructions.
- **SC-002**: After a child has attempted a baseline competency across at least 3 separate
  sessions, its mastery score reflects that sustained history rather than only the most recent
  session (no single session can move mastery from 0% to 100%).
- **SC-003**: 100% of the ten documented baseline skills are covered by exactly one of the six
  exercise modules, with no skill left unpracticeable and no skill duplicated across modules.
- **SC-004**: A parent can find their child's baseline mathematics progress in the advancement
  report table and the progression radar chart without navigating outside those two existing
  views.
- **SC-005**: A child who has partial Grade 1 mastery can begin baseline practice, and a child who
  has partial baseline mastery can begin Grade 1 practice, in both cases with zero additional steps
  beyond selecting the module.

## Assumptions

- The ten baseline skills, their grouping into six modules, and the module-to-skill mapping in
  FR-002/FR-003 are fixed as scoped here; rebalancing which skill belongs to which module is
  out of scope for this feature.
- Non-mathematics domains are unaffected: this feature only adds tracked content for the
  mathematics subject, consistent with the existing mathematics-only scope of real tracked
  competency data.
- "Reusing the existing 'P' label" means the parent-facing reference text and the newly tracked
  competencies are presented under one shared "P" identity; the reference text in
  `apps/web/src/skillsFrameworkSkills.ts` is expected to gain real data behind it rather than
  being replaced by a separately labeled tier.
- The existing progression radar chart and advancement report table are extended to include this
  new data source; neither is redesigned beyond what's needed to add the baseline row/dimension.
- **Constitution dependency (flagged, not resolved by this spec)**: two places in Principle III
  need a wording amendment before this feature can be planned without contradicting the
  constitution, per the Development Workflow rule that "a spec MUST NOT contradict this
  constitution... the conflict MUST be resolved... before implementation starts":
  1. Principle III's "user-facing Grade 1–5 progression" (and the Product Constraints playful-UI
     bullet for "grades 1–5") describes a closed 1-5 range; this feature adds a second real
     tracked tier ("P") below Grade 1, extending that range.
  2. Principle III's "every competency MUST expose multiple difficulty tiers" would be
     contradicted by baseline competencies having exactly one difficulty level each (per the
     Clarifications above). The underlying data model already permits a competency to declare a
     single difficulty level, so this is expected to be a narrow amendment clarifying that the
     multiple-tiers requirement applies to the Grade 1-5 progression, not a redefinition of the
     principle's intent.
  Both are expected to be addressed together in one constitution amendment (via
  `speckit-constitution`) before `/speckit-plan` proceeds.
