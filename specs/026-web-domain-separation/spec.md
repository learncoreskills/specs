# Feature Specification: Web App Domain/GUI Separation

**Feature Branch**: `026-web-domain-separation`

**Created**: 2026-09-16

**Status**: Draft

**Input**: User description: "Separate GUI from business logic in apps/web: extract the
orchestration/business-logic files currently sitting as loose top-level files beside React
components in apps/web/src (mixedSession.ts, exercises.ts, registry.ts, curriculum.ts,
syllabus.ts, subjectSyllabus.ts, skillsFramework.ts, skillsFrameworkSkills.ts) and the inline
logic embedded directly in components (e.g. PracticeSession.tsx mixes timer/countdown logic,
answer validation, mastery-signal recording, and session-advance logic directly in event
handlers/effects alongside JSX) into a clear, framework-free domain layer (e.g.
apps/web/src/domain/) exposed to components via thin hooks/services (e.g. usePracticeSession).
This is a pure refactor: no behavior change, no new UI, no new persistence format, no i18n work.
Motivation: this is the necessary first step before adding a second UI language (French) and
before business logic could eventually move behind a server-side API or be driven independently
of the GUI (e.g. by a skill/AI analyzing a child's progress).

**Amendment (2026-09-16)**: folded in a follow-up request to make activities more modular —
'all the activities should be some kind of plugin sharing the same template' and 'split shared
components from those specific to one subject, to make it much more modular and maintainable'.
Investigation found the components themselves are already largely generic/shared (see
Assumptions); the concrete gap is that `apps/web/src/exercises.ts` contains one large
hand-written switch mapping each of the 24 exercise plugins' raw question output into the shared
UI presentation shape, so a plugin cannot yet fully self-describe its own UI and a new exercise
requires editing that central switch. This amendment extends this feature's scope to close that
gap by giving each exercise plugin an optional `toPresentation` capability, alongside the
already-planned domain extraction and boundary confirmation — same 'no behavior change' refactor,
just with `packages/exercises/*` (and the `Plugin` contract in `packages/core/plugin-engine`) now
in scope, additively."

**Note — future dependency (2026-09-16):** a later feature will add URL-based locale routing
(`/fr/subjects/mathematics` vs `/en/subjects/mathematics`, the URL prefix being the source of
truth for language) and will encode in-page UI state (e.g. `SubjectPracticePage`'s active
screen/tab, selected grade/topic) into the URL so a link alone fully reproduces what was on
screen. That work is out of scope here and will get its own spec once this feature ships, but it
depends on this feature's session/screen-state extraction (User Story 1) landing first, since it
will touch the same `SubjectPracticePage` state this feature moves into a hook. Recorded here only
so a future spec author knows this feature's output is a prerequisite; no requirement below
reflects it.

## User Scenarios & Testing *(mandatory)*

<!--
  This feature has no new end-user-facing behavior (it is an internal refactor). Its
  "users" are the people who build the next features on top of this codebase: the
  maintainer(s) adding French UI support and, later, any tooling/skill that needs to read
  or drive a child's practice/progress data independently of the React GUI. Each story
  below is independently testable and independently valuable groundwork for those efforts.
-->

### User Story 1 - A practice session's rules live in one place, not in the component (Priority: P1)

As the maintainer adding a second UI language next, I want all the logic that decides what
happens during a practice session (composing the session, timing each question, validating an
answer, recording a mastery signal, advancing to the next question, completing the session) to
live outside `PracticeSession.tsx`, behind a single entry point the component calls — so that
component only renders UI and displays already-decided outcomes.

**Why this priority**: `PracticeSession.tsx` is the file with the most severe mixing today
(timer effects, mastery persistence, and JSX interleaved in one component) and is exactly the
screen a French translation will need to touch first. Untangling it first delivers the largest,
most reusable slice of value and de-risks every later story.

**Independent Test**: Can be fully tested by running the existing `PracticeSession` test suite
unmodified in behavior (assertions unchanged) against the refactored component, and by manually
completing a full 10-question mixed practice session (equation and choice questions, a correct
answer, a wrong answer, and a timeout) and observing identical timer countdown, feedback text,
and mastery recording as before the refactor.

**Acceptance Scenarios**:

1. **Given** a child is mid-practice-session, **When** they submit a correct answer, **Then** the
   same mastery signal is recorded and the same "Correct!" feedback and session-advance timing
   occur as before the refactor, with the deciding logic invoked through one hook/service call
   rather than inline in the component.
2. **Given** a question's timer reaches zero with no answer submitted, **When** the timeout
   fires, **Then** the same "timeout" mastery signal and feedback text are produced as before,
   driven by the same extracted logic used for a normal submission.
3. **Given** the last question of a session is answered, **When** the session completes,
   **Then** the same completion callback fires at the same point as before.

---

### User Story 2 - An exercise plugin declares its own on-screen shape (Priority: P2)

As a maintainer adding a new exercise activity, I want each exercise plugin to declare how its
own questions should be presented on screen (as an equation to fill in, or as a choice among
options), so that adding an activity is a self-contained plugin change and never requires editing
a shared, central mapping switch.

**Why this priority**: This is the specific gap between today's architecture and "every activity
is a plugin sharing the same template" — question *generation* and *validation* are already
plugin-owned, but question *presentation* is not. Ranked above the curriculum consolidation
(Story 3) because it is the part of the "modularity" request with real behavior-preserving code
to move (24 packages), not just reorganization, and because a French translation (planned next)
will be simpler to scope per-plugin once this lands.

**Independent Test**: Can be fully tested by running each exercise package's existing unit test
suite (unmodified in behavior) plus a new test per package asserting `toPresentation` produces
the same shape `apps/web`'s current central switch produces for that plugin today, and by
manually running a full practice session covering a sample of exercises from each presentation
kind (equation and choice) to confirm identical on-screen questions before and after.

**Acceptance Scenarios**:

1. **Given** any of the 24 exercise plugins, **When** it generates a question, **Then** calling
   the plugin's own presentation method yields the exact same on-screen shape (equation text, or
   choice prompt and options) that `apps/web`'s current central mapping produces for that same
   question today.
2. **Given** a developer adding a brand-new exercise plugin after this feature ships, **When**
   they implement the shared plugin contract including its presentation method, **Then** no file
   outside that plugin's own package needs to change for its questions to render correctly.
3. **Given** the refactor is complete, **When** `apps/web/src/exercises.ts` (or its relocated
   successor) is inspected, **Then** it contains no per-exercise presentation-mapping branches —
   only a generic call into whichever plugin produced the question.

---

### User Story 3 - Curriculum/syllabus data has one home, not five top-level siblings of `components/` (Priority: P3)

As a maintainer, I want curriculum, syllabus, subject-syllabus, and skills-framework data and
derivation logic grouped under one clearly-named domain area instead of scattered as individual
top-level files next to `components/`, so that anyone adding a feature (French labels, a new
subject) has one place to look for "what is a topic/skill/grade" logic.

**Why this priority**: Lower risk than Story 1 (this logic is already framework-free, so the
change is organizational rather than extractive), but still required before French labels can be
localized from one place, and before any future subject/topic browsing is scoped independent of
the GUI.

**Independent Test**: Can be fully tested by running the existing curriculum/syllabus test suites
unmodified in behavior after the files move, and by manually browsing the syllabus views for at
least two subjects to confirm identical displayed content and navigation.

**Acceptance Scenarios**:

1. **Given** the syllabus view for a subject, **When** it is opened, **Then** the displayed
   topics, grades, and mastery tags are identical to before the move.
2. **Given** a component that previously imported curriculum/syllabus logic from a top-level
   file, **When** the codebase is inspected after the refactor, **Then** it imports the same
   logic from the new domain location, with no duplicated or forked copy left behind.

---

### User Story 4 - Persistence stays behind the existing storage boundary (Priority: P4)

As a maintainer, I want every new hook/service introduced by Stories 1 and 2 to read/write
progress data only through the existing storage functions (e.g. `appendMasterySignal` and the
other functions already in `apps/web/src/storage/`), never by having a component reach into
storage directly, so the persistence boundary stays the single seam a future server-side API
could sit behind.

**Why this priority**: Lowest priority because it is largely a consequence of doing Stories 1-2
correctly rather than new work of its own, but it is called out separately because it is the
detail most likely to be silently skipped during extraction (e.g. a new hook calling
`localStorage` directly "just this once").

**Independent Test**: Can be fully tested with a repo-wide search confirming no component under
`apps/web/src/components/` imports from `apps/web/src/storage/` directly after the refactor —
only domain hooks/services do — and that all storage-layer tests still pass unmodified.

**Acceptance Scenarios**:

1. **Given** the refactored codebase, **When** all imports of `apps/web/src/storage/*` are
   listed, **Then** every importer is a domain hook/service, not a component.

---

### Edge Cases

- What happens to a component (or test) that today imports directly from one of the loose
  top-level files (e.g. `import { composeMixedSession } from "../mixedSession"`)? It MUST be
  updated to import from the new domain location; no file is left behind as a re-export shim
  unless a specific caller outside `apps/web` (there is none known today) requires it.
- What happens if a moved unit test's import paths break? The test MUST be moved/updated
  alongside its source file in the same change, with its assertions left behavior-unchanged.
- How does the system handle a hook that needs data from two different domain areas (e.g.
  `usePracticeSession` needs both session composition and mastery persistence)? The hook MAY
  compose multiple domain modules/services internally; it is still the component's single entry
  point.
- What happens to an exercise plugin that has not yet been given a `toPresentation`
  implementation partway through the migration? `apps/web`'s generic call site MUST treat the
  method as required by the end of this feature (every one of the 24 packages implements it); the
  method being declared optional on the shared contract is only to avoid a forced big-bang
  cutover during implementation, not to leave any shipped plugin without one.
- What happens if a plugin's ported presentation logic subtly disagrees with what the old central
  switch produced for the same question (e.g. a mislabeled option)? This MUST be caught by the
  per-package equivalence test in User Story 2 before merge, not discovered later — the old
  switch's behavior is the source of truth being preserved, not re-derived from scratch.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The codebase MUST expose one clearly-named domain layer under `apps/web/src/`
  (e.g. `domain/`) that contains all business/orchestration logic currently in
  `mixedSession.ts`, `exercises.ts`, `registry.ts`, `curriculum.ts`, `syllabus.ts`,
  `subjectSyllabus.ts`, `skillsFramework.ts`, and `skillsFrameworkSkills.ts`, plus the
  session-orchestration logic currently inline inside `PracticeSession.tsx`.
- **FR-002**: `PracticeSession.tsx` MUST NOT contain timer/countdown logic, answer-validation
  logic, mastery-signal construction, or session-advance/completion logic inline; it MUST obtain
  all of this through a single hook (e.g. `usePracticeSession`) and MUST be limited to reading
  that hook's returned state and rendering markup.
- **FR-003**: No component under `apps/web/src/components/` MUST import directly from
  `apps/web/src/storage/*`; all persistence reads/writes MUST go through the domain layer's
  hooks/services.
- **FR-004**: The refactor MUST NOT change any observable behavior of the practice session,
  syllabus views, or any other screen touched by the move — no new UI states, no altered timing,
  wording, or mastery-calculation outcomes.
- **FR-005**: The refactor MUST NOT modify any file under `packages/core/*` other than the
  `Plugin` contract in `packages/core/plugin-engine`, and MUST NOT modify any exercise package's
  `generateQuestion`, `validateAnswer`, or `toPrintable` behavior — those remain governed by the
  project's determinism principle and are otherwise out of scope. Adding a new, optional
  presentation capability to the shared `Plugin` contract and implementing it per exercise
  package (FR-009/FR-010) is the one deliberate, additive exception to "no changes to
  `packages/core/*`/`packages/exercises/*`", not a reopening of those packages' other logic.
- **FR-006**: Every existing automated test whose subject file is moved or extracted MUST be
  moved/updated alongside it and MUST continue to assert the same behavior (test assertions are
  not weakened or behavior-changed as part of this feature).
- **FR-007**: The domain layer's modules MUST remain framework-free (no direct React imports)
  except for the thin hooks that adapt domain modules to components; this mirrors the existing
  convention already used by `packages/core/*` and by the app's existing hooks
  (`useProfiles`, `useMastery`, `useChildGrade`, `useLanguagePreference`).
- **FR-008**: No new user-facing strings, UI elements, translations, or persistence formats
  MUST be introduced by this feature.
- **FR-009**: The shared exercise-plugin contract MUST expose an optional presentation-mapping
  capability (e.g. `toPresentation(question)`) that each of the 24 exercise packages implements,
  producing the same `{ kind: "equation" | "choice", ... }` shape the app currently derives via
  its central switch in `exercises.ts`. This MUST follow the same optional-capability pattern
  already established by that contract's existing `toPrintable?` method, so a plugin without it
  simply lacks the capability rather than breaking the contract.
- **FR-010**: Once this feature is complete, `apps/web`'s question-normalization step MUST obtain
  a question's on-screen presentation by calling the originating plugin's own presentation method
  generically, with no remaining per-exercise branch (by exercise key, id, or kind) in that step.
- **FR-011**: This feature MUST NOT introduce any new presentation kind beyond the existing
  `"equation"` and `"choice"` — porting the mapping logic into each plugin MUST preserve the
  exact set of shapes already produced today, not expand or redesign them.
- **FR-012**: This feature MUST confirm and document, per component, that every file under
  `apps/web/src/components/` other than the one identified subject-specific file
  (`MathematicsRadar.tsx`) takes subject/exercise data as input rather than containing
  subject-specific or exercise-specific logic; any file found to violate this during
  implementation MUST be refactored to take that data as a prop/argument instead, consistent with
  the rest of the component layer's existing convention.

### Key Entities

- **Domain layer (`apps/web/src/domain/`)**: The new home for orchestration/business logic
  that is specific to the web app (not general enough to belong in `packages/core`) but not
  itself UI — e.g. session composition, curriculum/syllabus lookups, and the coordination that
  today happens inline in `PracticeSession.tsx`. Organized into sub-areas (e.g. `session/`,
  `curriculum/`) rather than one flat folder.
- **Component hook (e.g. `usePracticeSession`)**: The single, thin adapter a React component
  calls to get everything it needs from the domain layer (current question, feedback state,
  countdown, submit/complete actions) without knowing how any of it is computed or persisted.
- **Plugin presentation capability (e.g. `toPresentation`)**: An optional method on the shared
  exercise-plugin contract that lets a plugin declare how its own question should appear on
  screen (equation or choice, and the specific text/options), replacing the central per-exercise
  mapping that exists today. Mirrors the existing optional `toPrintable` capability on the same
  contract.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of the business/orchestration logic named in FR-001 lives under the new
  domain layer, with zero orchestration logic remaining inline in `PracticeSession.tsx` or as
  loose top-level siblings of `apps/web/src/components/`.
- **SC-002**: The full existing `apps/web` automated test suite passes after the refactor with
  no assertion changes attributable to this feature, and coverage remains at or above the
  project's current enforced threshold (70% lines/branches/functions/statements).
- **SC-003**: A manual run-through of a full practice session (mixed operations, a correct
  answer, a wrong answer, and a timeout) and of at least two subjects' syllabus views shows
  behavior and displayed content identical to before the refactor.
- **SC-004**: A repo-wide search finds zero direct imports of `apps/web/src/storage/*` from
  any file under `apps/web/src/components/`.
- **SC-005**: All 24 exercise packages implement the new presentation capability, and a repo-wide
  search of `apps/web`'s question-normalization step finds zero remaining per-exercise
  presentation branches (by key, id, or kind).
- **SC-006**: Every file under `apps/web/src/components/` is confirmed to take subject/exercise
  data as input rather than embedding subject- or exercise-specific logic, with exactly one
  documented, deliberate exception (`MathematicsRadar.tsx`).

## Assumptions

- This feature is an internal refactor with no new end-user-facing behavior; "user value" is
  expressed as value to the maintainer(s) doing the next two known follow-on efforts (French UI
  translation, and eventually decoupling profile/progress data access from the GUI), consistent
  with the project's Development Workflow expectation that a spec justify why a feature is being
  done.
- No file outside `apps/web` (i.e. nothing in `packages/core/*` beyond the one deliberate
  contract addition in FR-005/FR-009, nothing in `packages/exercises/*` beyond each package's own
  new presentation method, and no other app) currently imports the files being moved; if a future
  audit finds an external importer, this spec's scope would need to be revisited, but none is
  known today.
- "Framework-free" for the domain layer means no direct `react` imports in domain modules
  themselves; the adapter hooks (which necessarily use React, e.g. `useState`/`useEffect`) are
  the intended, thin exception, matching the existing `packages/core` vs. `apps/web/src/hooks`
  convention already in the codebase.
- This feature does not introduce or require any new tooling, library, or build-system change;
  it is a reorganization of existing TypeScript within the existing `apps/web` package, plus one
  additive interface method implemented across the existing exercise packages.
- Investigation as of this amendment found the component layer already largely satisfies "split
  shared from subject-specific" on its own: `PracticeSession.tsx`, `SyllabusView.tsx`,
  `SubjectsList.tsx`, `SubjectPracticePage.tsx`, and everything under `components/parent/` except
  `MathematicsRadar.tsx` are already generic/data-driven, with no per-subject or per-exercise
  branching found. This feature therefore treats that split as something to confirm and preserve
  (FR-012/SC-006) rather than something requiring large new component extraction — the concrete,
  substantial gap is the plugin presentation capability (User Story 2), not the components.
- See the "future dependency" note near the top of this spec: a planned later feature (URL-based
  locale routing and URL-encoded page state) depends on User Story 1's session/screen-state
  extraction, so `usePracticeSession`/the equivalent screen-state hook for `SubjectPracticePage`
  should be designed as a boundary a future router-state layer can sit behind, even though wiring
  that up is not this feature's job.
