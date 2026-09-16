# Feature Specification: Home Page Subjects Navigation

**Feature Branch**: `022-home-subjects-navigation`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "On the home page, show the add-child section and a list of
subjects (Mathematics only for now); selecting a subject navigates to a page dedicated to
that subject where the activity picker and practice session happen."

## Background

Today the home page ("V1 App Shell", spec 009-v1-app-shell) combines child creation/switching,
the activity picker, and the practice session on a single screen, toggled by in-page state
rather than navigation. This feature splits that single screen into a home page and a
subject-specific page. It does not change how child profiles are created or switched
(006-accounts-privacy) or how the activity picker/practice session/mastery tracking behave
(009-v1-app-shell and later specs) — it only changes where each lives.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Home page shows children and subjects, not practice (Priority: P1)

A parent or child opens the app and lands on a home page that shows the existing child
add/switch controls and, once a child is selected, a list of subjects to choose from —
currently just Mathematics. No activity picker or practice questions appear on this page.

**Why this priority**: This is the entry point for every other flow; without a clear
separation between "choose what to do" and "do it," the subjects list has nowhere to live and
every later story is blocked.

**Independent Test**: Can be fully tested by loading the home page with an active child
profile and confirming a "Mathematics" subject entry is visible while no topic checkboxes or
practice questions render anywhere on the page.

**Acceptance Scenarios**:

1. **Given** no child profile exists yet, **When** the home page loads, **Then** the add-child
   form is visible and no subjects list is shown.
2. **Given** a child profile is active, **When** the home page loads, **Then** the add/switch
   child controls and a subjects list showing "Mathematics" are both visible.
3. **Given** a child profile is active on the home page, **When** the page is inspected,
   **Then** no activity picker and no practice-session UI (questions, answer input) is present.

---

### User Story 2 - Selecting a subject opens its own page (Priority: P1)

From the home page, a child or parent selects "Mathematics" and is taken to a page dedicated
to that subject, where they pick an activity and practice — the same activity picker and
practice session that exist today, unchanged in behavior.

**Why this priority**: This is the other half of the split introduced by User Story 1 and is
what makes the home page's subjects list actually useful — without it, selecting a subject
would go nowhere.

**Independent Test**: Can be fully tested by selecting Mathematics from the home page,
confirming the resulting page shows the activity picker, selecting an activity, completing a
practice session, and confirming mastery is recorded exactly as it is today.

**Acceptance Scenarios**:

1. **Given** an active child on the home page, **When** "Mathematics" is selected, **Then** the
   subject's own page opens showing the activity picker for that child.
2. **Given** the Mathematics page's activity picker, **When** an activity is started and
   completed, **Then** the practice session runs exactly as it does today and, on completion,
   the activity picker for that same subject is shown again.
3. **Given** a completed practice session on the Mathematics page, **When** the per-topic
   mastery tags are checked, **Then** they reflect the session's results the same way they do
   today. *(Superseded 2026-09-16: the per-topic mastery tag row was removed from the Mathematics
   page — see 019-per-topic-grade-progression User Story 4. Mastery signals are still recorded
   the same way; only this on-page tag display was dropped.)*

---

### User Story 3 - Returning to the home page from a subject page (Priority: P2)

A parent on a subject's page wants to get back to the home page — for example, to switch to a
different child, or (once more subjects exist) to practice something else.

**Why this priority**: Without a way back, the subjects list would become a one-way trip;
lower priority than Stories 1-2 because it does not block the primary practice flow, only
navigation around it.

**Independent Test**: Can be fully tested by navigating to the Mathematics page and confirming
a control returns to the home page, where the subjects list and child controls are shown
again.

**Acceptance Scenarios**:

1. **Given** the Mathematics page, **When** the "back to home" control is used, **Then** the
   home page is shown again with the subjects list and child controls visible.

---

### Edge Cases

- What happens when a subject's page is opened directly (e.g. via a saved link or page
  refresh) with no active child profile? The system must not show a broken or crashed practice
  page — it must return the user to the home page, where they can create or select a child.
- What happens when a subject's page is opened for a subject that does not exist (e.g. a
  mistyped or stale link, since only Mathematics exists today)? The system must not crash — it
  must return the user to the home page.
- What happens when a child is added or switched while the subjects list is showing with no
  prior active child? The subjects list must appear immediately for the newly active child,
  without requiring a page reload.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The home page MUST display the existing add-child/child-switch controls
  (006-accounts-privacy), unchanged in behavior.
- **FR-002**: The home page MUST display a list of subjects once a child profile is active,
  showing Mathematics as the only entry for V1.
- **FR-003**: The home page MUST NOT display the activity picker or the practice session; both
  MUST only appear on a subject's own page.
- **FR-004**: Selecting a subject from the home page MUST take the user to a page dedicated to
  that subject.
- **FR-005**: A subject's page MUST contain the activity picker and practice-session flow
  currently on the home page (009-v1-app-shell), unchanged in behavior — the same activity
  list, difficulty/grade handling, and mastery-signal recording. *(The "per-topic mastery tags"
  clause of this requirement is superseded 2026-09-16 — see
  019-per-topic-grade-progression User Story 4; that display was removed from the subject page.)*
- **FR-006**: Completing a practice session on a subject's page MUST return to that subject's
  activity picker, not to the home page.
- **FR-007**: A subject's page MUST provide a control that returns the user to the home page.
- **FR-008**: The subjects list and any subject's page MUST NOT show practice content before a
  child profile is active; opening a subject's page with no active child MUST return the user
  to the home page instead.
- **FR-009**: Opening a subject's page for a subject that does not exist MUST NOT crash the
  application and MUST return the user to the home page.
- **FR-010**: The set of subjects offered on the home page MUST be data-driven, so adding a
  future subject requires only registering its data, not structural changes to the home page
  or navigation.

### Key Entities

- **Subject**: An existing concept (already used to group mathematics competencies) that this
  feature makes user-facing and selectable for the first time; represented by an identity and a
  display name, with Mathematics as the only instance for V1. This feature adds no new
  attributes to it.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: From a home page with no active child, a parent can create a child, choose
  Mathematics, and begin a practice session in 3 or fewer selections.
- **SC-002**: The home page never displays practice-session UI (questions or answer input) at
  any point, verified across the empty-state, single-child, and multi-child cases.
- **SC-003**: Every existing practice-loop behavior (activity picking, difficulty handling,
  mastery recording) continues to pass its existing tests once those tests are updated only for
  the new navigation path, with no behavioral regression. *(The "per-topic mastery tags" clause of
  this criterion is superseded 2026-09-16 — see 019-per-topic-grade-progression User Story 4.)*
- **SC-004**: Opening a subject's page with no active child, or for an unknown subject,
  reliably returns the user to a working home page rather than an error or blank page, in 100%
  of attempts.

## Assumptions

- Only Mathematics exists as a subject for V1; the home page's subjects list is built to be
  data-driven so later subjects need no further spec change to this feature, only new subject
  data and a corresponding page.
- This feature is a navigation/structure change only — it does not alter add-child behavior
  (006-accounts-privacy), activity/practice-session behavior, or mastery tracking
  (009-v1-app-shell and later specs).
- "A page dedicated to that subject" is a distinct, navigable location in the app (e.g. reached
  by a URL), consistent with how other areas of the app (Parent Area, Documentation) are
  already separate navigable pages rather than in-page state.
