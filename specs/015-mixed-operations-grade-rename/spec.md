# Feature Specification: Mixed-Operation Practice Sessions & Grade Rename

**Feature Branch**: `015-mixed-operations-grade-rename`

**Created**: 2026-09-15

**Status**: Draft

**Input**: User description: "In the mental addition/subtraction/multiplication/division exercise
picker, replace the single 'Operation' + 'Tier' dropdown pair with a checkbox per operation, so a
child can select one or more operations to practice together in a single session — mastery stays
tracked by operation type (already true today, one competency per operation), but a single session
can now ask questions from several operations. Each operation keeps its own independent difficulty
progression, currently called 'tier'; that concept should be renamed 'grade' throughout, for
consistency with the product's established curriculum-grade vocabulary (P/G1–G5, per
`docs/product/PRIMARY-SKILLS-FRAMEWORK.md`)."

## Clarifications

### Session 2026-09-15

- Q: When multiple operations are checked, how should the session's questions be composed? → A:
  Session length stays fixed at 10 questions total (not 10 per operation); questions are drawn
  proportionally/round-robin across the checked operations.
- Q: Should questions from different operations be interleaved or appear in blocks? → A:
  Interleaved/shuffled throughout the session, not grouped by operation.
- Q: How far should the "tier" → "grade" rename go, given existing children's progress data is
  stored under tier-named fields? → A: Full rename — UI labels, the per-operation difficulty
  concept, and stored data fields — shipped with a data migration so no existing child's saved
  progress is lost or reset.
- Q: The competency model already has an unrelated `level` (1–5) field ("target Level", a fixed
  curriculum grade-band used only by the progression radar chart) that would collide in name with
  the newly-renamed "grade" concept. How should this be resolved? → A: Rename the existing `level`
  field to `targetGrade` at the same time, so "grade" (the per-operation progression a child
  advances through) and "target grade" (the fixed curriculum placement of a competency as a whole)
  are both named consistently with the product's "Grade" vocabulary while remaining clearly
  distinct concepts.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Practice several operations together in one session (Priority: P1) 🎯 MVP

As a child, I want to check off more than one kind of math problem (e.g. addition and
subtraction) before I start practicing, so that one session gives me a mix of question types
instead of forcing me to pick only one operation at a time.

**Why this priority**: This is the core value of the feature — without it, nothing changes from
today's single-operation experience.

**Independent Test**: Can be fully tested by checking two or more operations, starting a session,
and observing that the 10 questions come from more than one of the checked operations, interleaved
rather than grouped in blocks.

**Acceptance Scenarios**:

1. **Given** the practice-session picker, **When** a child checks "Addition" and "Subtraction" and
   starts a session, **Then** the resulting session has exactly 10 questions drawn from both
   addition and subtraction, in a shuffled (not blocked) order.
2. **Given** a child has checked three operations, **When** the session is generated, **Then**
   questions are still drawn from and interleaved across all three checked operations, and the
   session still totals exactly 10 questions.
3. **Given** a mixed session is underway, **When** the child answers each question, **Then**
   feedback, single-attempt-then-reveal, and mastery-signal recording all behave exactly as they do
   in today's single-operation sessions, per question, tagged with that question's own operation.

---

### User Story 2 - Practice a single operation exactly as before (Priority: P2)

As a child who wants focused practice on just one operation, I want checking a single operation to
work the same way starting a session always has, so the new multi-select option doesn't change or
complicate the experience when I only want one kind of problem.

**Why this priority**: Backward compatibility for the existing, already-shipped single-operation
flow — this must not regress while the multi-select capability is added.

**Independent Test**: Can be tested by checking exactly one operation, starting a session, and
confirming it is indistinguishable from today's single-operation session (10 questions, all one
operation, at that operation's own current grade).

**Acceptance Scenarios**:

1. **Given** only "Multiplication" is checked, **When** a session starts, **Then** all 10 questions
   are multiplication questions at the child's current multiplication grade, identical in behavior
   to today's single-operation session.
2. **Given** no operation is checked, **When** the child looks for a way to start a session,
   **Then** the system prevents starting a session (there is no valid zero-operation session).

---

### User Story 3 - See "Grade" consistently, with progress preserved (Priority: P3)

As a parent or child, I want the difficulty progression I see and hear about to be called "Grade"
everywhere, consistently with how the rest of the product already describes a child's level (e.g.
the competency reference's Grade 1–5 curriculum bands), and I want my child's practice history to
still be there after this change, so nothing about their progress looks reset or lost.

**Why this priority**: A terminology and continuity concern layered on top of User Stories 1–2 —
valuable for consistency and trust, but the mixed-session capability (P1/P2) delivers the feature's
core value on its own even before every label is updated.

**Independent Test**: Can be tested by (a) confirming no practice-session screen shows the word
"Tier" anywhere the renamed concept applies, and (b) loading a child profile that has practice
history predating this change and confirming that history's mastery percentages are unchanged
after the change.

**Acceptance Scenarios**:

1. **Given** the practice-session picker after this change, **When** a child views their current
   difficulty for an operation, **Then** it is labeled "Grade", not "Tier".
2. **Given** a child profile with mastery history recorded before this change shipped, **When** the
   profile is opened after the change, **Then** every competency's mastery percentage is identical
   to what it was immediately before the change — no history is lost, reset, or miscounted.
3. **Given** the same pre-change profile, **When** its target-grade curriculum placement (formerly
   "target Level") is displayed (e.g. in the progression radar chart), **Then** that value is also
   unchanged and is visibly a different concept from the per-operation practice "Grade" shown
   elsewhere (i.e. a parent/child is never shown a bare, unlabeled "Grade" number without knowing
   whether it means "what I'm practicing at" or "the fixed curriculum grade this skill belongs to").

---

### Edge Cases

- What happens if a child unchecks every operation? The system MUST prevent starting a session with
  zero operations selected (no valid empty session).
- What happens when checking a single operation? Behaves exactly as today's single-operation
  session — see User Story 2.
- What happens when 10 doesn't divide evenly across the checked operations (e.g. 3 operations
  checked)? The 10-question total MUST still be distributed across all checked operations (no
  operation checked is entirely excluded from a session it was checked for) and MUST still total
  exactly 10 — exact per-operation counts are an implementation-level rounding detail, not a
  contract with the child.
- What happens when a child is at a different grade for each checked operation (e.g. Grade 2 for
  addition, Grade 4 for multiplication)? Each operation's questions MUST be generated at that
  operation's own current grade, independent of the other checked operations' grades — there is no
  single shared grade/level control across a mixed session.
- What happens to a child's saved progress recorded before this change (under the old "tier"/
  "level" field names)? It MUST be migrated automatically and transparently (no visible error, no
  required user action) so mastery percentages and history are unchanged, per User Story 3.
- What happens if the migration runs more than once (e.g. app reloaded)? It MUST be safe to run
  repeatedly without further altering already-migrated data (idempotent).
- Does this change how mastery is calculated or how sessions are scored? No — the mastery formula
  (`specs/003-mastery-engine/spec.md`) and per-question feedback/scoring rules
  (`specs/002-mental-addition-exercise/spec.md`, `specs/014-mental-subtraction-multiplication-division-exercise/spec.md`)
  are unchanged; only session composition (which operations' questions appear together) and
  terminology change.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST let a child select one or more operations (addition, subtraction,
  multiplication, division) via an independent checkbox per operation, replacing the existing
  single-select operation control.
- **FR-002**: System MUST require at least one operation to be checked before a session can be
  started; it MUST NOT be possible to start a session with zero operations selected.
- **FR-003**: A session MUST contain exactly 10 questions in total, regardless of how many
  operations are checked (1 through 4).
- **FR-004**: When more than one operation is checked, the 10 questions MUST be drawn from all
  checked operations (proportionally/round-robin, no checked operation excluded) and MUST be
  interleaved/shuffled together rather than grouped into per-operation blocks.
- **FR-005**: When exactly one operation is checked, the resulting session MUST be behaviorally
  identical to today's single-operation session (FR-003/FR-004 of
  `specs/014-mental-subtraction-multiplication-division-exercise/spec.md` and the equivalent in
  `specs/002-mental-addition-exercise/spec.md`), superseding only those two specs' prior
  restriction that "a single session MUST NOT mix questions from more than one operation" — that
  restriction is now scoped to apply only when a single operation is checked, not as a hard system
  limit.
- **FR-006**: Each checked operation's questions MUST be generated at that operation's own current
  recommended grade (1–5), independent of every other checked operation's grade — there is no
  single, shared difficulty control across a mixed session.
- **FR-007**: Each answered question MUST continue to emit one mastery signal exactly as today
  (per `specs/004-exercise-plugin-engine/spec.md`), tagged with that question's own competency id,
  regardless of which other operations were checked in the same session — mixing operations in a
  session MUST NOT merge, average, or otherwise conflate their mastery signals.
- **FR-008**: System MUST rename the per-operation difficulty progression (1–5) — previously called
  "tier" — to "Grade" everywhere it is exposed: UI labels/controls, and the corresponding language
  in `specs/001-competency-model/spec.md`, `specs/002-mental-addition-exercise/spec.md`,
  `specs/003-mastery-engine/spec.md`, `specs/004-exercise-plugin-engine/spec.md`,
  `specs/005-daily-practice/spec.md`, and
  `specs/014-mental-subtraction-multiplication-division-exercise/spec.md`. The renamed concept's
  meaning and rules (5-rung scale, per-competency, progression logic, mastery-threshold behavior)
  are unchanged — only its name changes.
- **FR-009**: System MUST rename the existing, unrelated competency field previously called "target
  Level" (a fixed 1–5 curriculum grade-band assigned to a competency as a whole, defined in
  `specs/001-competency-model/spec.md` FR-004 and consumed by
  `specs/012-progression-radar-chart/spec.md`) to "target Grade", so it does not share a name with
  the per-operation progression renamed in FR-008 while both align with the product's established
  "Grade" vocabulary (`docs/product/PRIMARY-SKILLS-FRAMEWORK.md`'s P/G1–G5 bands).
- **FR-010**: "Grade" (FR-008, the per-operation practice progression a child advances through) and
  "target Grade" (FR-009, a competency's fixed curriculum placement) MUST remain distinguishable,
  clearly-labeled, separate concepts in every screen/spec where both could appear together — this
  rename MUST NOT merge them into a single number or control.
- **FR-011**: A child's practice history and mastery data recorded before this change MUST be
  migrated automatically (no visible error, no required user action) so that every competency's
  mastery percentage, per-question signal history, and target-grade placement are unchanged after
  the rename in FR-008/FR-009 takes effect.
- **FR-012**: The migration in FR-011 MUST be idempotent — running it against already-migrated data
  MUST NOT further alter that data or produce errors.

### Key Entities

- **Practice Session Selection**: the set of one or more checked operation ids a child chooses
  before starting a session; replaces the prior single `exerciseKey` selection.
- **Mixed Practice Session**: exactly 10 questions total, drawn from and interleaved across the
  checked operations, each question generated at its own operation's current grade and tagged with
  its own competency id for mastery-signal purposes; when only one operation is checked, this is
  behaviorally identical to today's single-operation session.
- **Grade** *(renamed from "tier")*: the 1–5 difficulty progression a child advances through
  independently for each operation/competency, as a child answers more questions correctly at that
  level.
- **Target Grade** *(renamed from "target Level")*: a competency's fixed 1–5 curriculum grade-band
  classification (unrelated to, and independent from, a child's own practice Grade for that
  competency), used for illustrative/reference purposes (e.g. the progression radar chart).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A child can check 2 or more operations and complete a single session of exactly 10
  interleaved questions drawn from those operations.
- **SC-002**: A child who checks exactly 1 operation gets a session indistinguishable in question
  count, content, and behavior from today's single-operation session.
- **SC-003**: 100% of a child's mastery signals and computed mastery percentages recorded before
  this change match exactly after the change, verified against a pre-change data snapshot.
- **SC-004**: Zero remaining occurrences of the word "Tier" in user-facing practice-session copy
  after the change ships.
- **SC-005**: In every screen where both concepts could appear, a parent/child can tell apart a
  competency's practice "Grade" from its fixed "target Grade" with zero ambiguity (each is
  distinctly labeled).

## Assumptions

- Each operation's own current recommended grade continues to be tracked/derived exactly as tier
  is today (reusing existing per-competency progression/recommendation logic unchanged) — this
  feature only changes how many operations' questions can appear in one session and what the
  progression concept is called, not how a "current grade" is chosen for a given operation.
- 10 questions per session (fixed regardless of operations checked) and single-attempt-then-reveal
  feedback are unchanged from the existing MVP defaults.
- The exact method of splitting 10 questions across N checked operations (e.g. rounding rules for
  counts that don't divide evenly) is an implementation detail, not a product-facing contract,
  as long as every checked operation is represented and the total is exactly 10.
- No new UI is added to view multiple operations' mastery simultaneously — mastery display remains
  per-operation, as today (`specs/003-mastery-engine/spec.md` is unchanged).
- The data migration only needs to handle the local storage shape already shipped in production
  today (per `specs/002-mental-addition-exercise/spec.md` and
  `specs/014-mental-subtraction-multiplication-division-exercise/spec.md`), not arbitrary
  hypothetical past shapes.
- "Grade" and "target Grade" remaining two distinct concepts (rather than being unified into one)
  is a deliberate scope boundary of this feature, not an oversight — see Out of Scope below.

## Execution Architecture

Per `docs/architecture/decisions/0006-client-only-architecture.md`, all of this remains client-only:
session composition (mixing checked operations' questions), the renamed grade/target-grade fields,
and the data migration all run in-browser, touching the existing exercise-picker UI, the four
exercise packages' plugin/session types, the competency model, the mastery engine, and the
per-child local-storage schema — no network call or backend is introduced.

## Out of Scope

- Changing the v1 mastery calculation formula itself (`specs/003-mastery-engine/spec.md`'s
  threshold, minimum-attempts, and averaging rules are unchanged).
- Changing session length away from 10 questions.
- Adding a UI to view more than one operation's mastery at the same time (`MasteryDisplay` stays
  per-operation, as today).
- Adding any operation beyond the existing four (addition, subtraction, multiplication, division).
- Unifying "Grade" (per-operation practice progression) and "target Grade" (fixed curriculum
  placement) into a single concept, field, or number — this feature only aligns their names with
  the product's established vocabulary, not their meaning; they remain independent.
- Letting a child choose a specific grade per operation for a mixed session — each checked
  operation continues to use its own current recommended grade automatically, exactly as a
  single-operation session does today.

## Related

- `specs/001-competency-model/spec.md`
- `specs/002-mental-addition-exercise/spec.md`
- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
- `specs/005-daily-practice/spec.md`
- `specs/012-progression-radar-chart/spec.md`
- `specs/014-mental-subtraction-multiplication-division-exercise/spec.md`
- `.specify/memory/constitution.md` (Principle III wording amended to "Grade" in v1.6.1 as part of
  this feature's groundwork)
