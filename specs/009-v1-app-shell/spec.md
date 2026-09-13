# Feature Specification: V1 App Shell (Practice Loop Integration)

**Feature Branch**: `009-v1-app-shell`

**Created**: 2026-09-13

**Status**: Draft

**Input**: User description: "Wire the five already-implemented V1 packages (competency-model,
plugin-engine, mental-addition, mastery-engine, profiles) into a real, usable React app screen in
apps/web: a parent can create/switch child profiles, the active child can run a 10-question
mental-addition practice session at a chosen tier with immediate per-question feedback, mastery
signals are recorded to that child's own storage namespace, and the child's current mastery
percentage for math.addition.mental is displayed as a plain percentage (no radar chart, per V1
scope). This is the missing UI layer that makes the already-built V1 core loop (Exercise -> Answer
-> Feedback -> Mastery -> Next Exercise) actually usable end-to-end, per specs/README.md's V1
scope description. No new business logic - this feature only wires apps/web to the five existing
packages' already-published contracts."

## V1 Scope

This feature adds no new business logic — `001-competency-model`, `004-exercise-plugin-engine`,
`002-mental-addition-exercise`, `003-mastery-engine`, and the V1 slice of `006-accounts-privacy`
are all already implemented and verified as independent packages. What's missing, and what this
spec covers, is the app-shell wiring in `apps/web` that turns those five packages into something a
parent or child can actually open in a browser and use — per `specs/README.md`'s V1 description:
"the core loop is Exercise → Answer → Feedback → Mastery → Next Exercise, for a real family with
more than one child." Per that same README, mastery is shown as a plain percentage (the radar
chart and Level 1–5 badge are explicitly deferred past V1), and there is exactly one exercise
(mental addition) and one competency (`math.addition.mental`) to wire up.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Complete a practice session and see the result (Priority: P1)

As a child with a profile already set up, I want to answer a set of addition questions at a
difficulty I choose, see right away whether each answer is correct, and see my mastery percentage
update afterward, so I can practice and track my progress.

**Why this priority**: This is the core loop itself — without it, none of the five already-built
packages are reachable by an actual user. Nothing else in this feature matters if this doesn't
work.

**Independent Test**: With one child profile already active, start a session at a chosen tier,
answer all 10 questions (a mix of correct and incorrect), and confirm feedback appears after each
answer and a mastery percentage is visible once the session ends.

**Acceptance Scenarios**:

1. **Given** an active child profile and a chosen tier, **When** the child starts a session,
   **Then** the first of 10 questions appears with no visible timer/countdown.
2. **Given** a question on screen, **When** the child submits an answer, **Then** the app
   immediately shows whether it was correct, reveals the correct answer if it was not, and then
   advances to the next question automatically.
3. **Given** the 10th question has been answered, **When** the session ends, **Then** the child's
   current mastery percentage for `math.addition.mental` is visible on screen, reflecting the
   session just played.
4. **Given** a child has an existing mastery percentage from a previous session, **When** they
   reload the app in a new browser session (e.g. closing and reopening the tab), **Then** that
   percentage is still shown correctly, proving it was actually persisted and not held only in
   memory.

---

### User Story 2 - Manage more than one child on the same device (Priority: P2)

As a parent, I want to create a profile for each of my children on this device and switch between
them, so every child gets their own practice sessions and mastery tracking without paying extra.

**Why this priority**: Required for V1 per `006-accounts-privacy`'s V1 Scope (mixing two
children's data is a correctness bug), but the single-child loop (User Story 1) has to work first
— a family's second child needs the same working session flow the first child gets, not a
different one.

**Independent Test**: With zero profiles on a fresh browser profile, create two child profiles,
run a session as the first child, switch to the second child, and confirm the second child's
mastery percentage is unaffected by the first child's session.

**Acceptance Scenarios**:

1. **Given** a device with no child profiles yet, **When** the app is opened, **Then** the parent
   is prompted to create at least one child profile before any practice session can start.
2. **Given** one child profile already exists, **When** the parent adds a second, **Then** no
   payment or upgrade prompt appears at any point.
3. **Given** two child profiles exist, **When** the parent switches the active profile, **Then**
   every subsequently displayed mastery percentage and session belongs only to the newly active
   child — the previous child's data is never shown or affected.

---

### Edge Cases

- What happens if a session is closed/navigated away from before all 10 questions are answered?
  Mastery signals already recorded for the questions answered so far remain saved and continue to
  count toward that child's mastery percentage — there is no requirement to force session
  completion (matches `002-mental-addition-exercise`'s abandoned-session edge case).
- What happens if the active child has never played a session at all? Their mastery percentage
  displays as 0% (or an equivalent "not started" presentation), never as blank/undefined/an error.
- What happens if a parent switches the active child while a session is in progress? The
  in-progress session's already-answered questions keep the signals they already recorded (for the
  child who was active when each was answered); the switch does not retroactively reassign them to
  the newly active child, and the practice screen returns to a fresh, not-yet-started state for
  whichever child is now active.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST require at least one child profile to exist before a practice session
  can be started, prompting profile creation otherwise.
- **FR-002**: System MUST let a parent create additional child profiles at any time with no
  payment or upgrade prompt of any kind.
- **FR-003**: System MUST let a parent switch the active child profile, and every practice session
  and displayed mastery value MUST reflect only the currently active profile.
- **FR-004**: System MUST let the active child start a 10-question mental-addition session at a
  tier they choose (1 through 5).
- **FR-005**: System MUST show correct/incorrect feedback immediately after each submitted answer,
  reveal the correct answer when the submission was wrong, and then automatically advance to the
  next question — exactly one attempt per question.
- **FR-006**: System MUST NOT display any visible timer or countdown to the child during a
  session.
- **FR-007**: System MUST record one mastery signal per answered question, persisted under the
  active child's own storage namespace, surviving a page reload/new browser session.
- **FR-008**: System MUST display the active child's current mastery percentage for
  `math.addition.mental` as a plain numeric percentage — no radar/spider chart and no Level 1–5
  badge (both explicitly deferred past V1 per `specs/README.md`).
- **FR-009**: System MUST function with no network calls at any point in this flow (profile
  management, question generation, answer validation, mastery calculation, and persistence are all
  local to the device).

### Key Entities

- **Active practice session (UI-only, ephemeral)**: the in-progress question index and answers
  given so far for the current run-through; not itself a persisted business entity — it exists
  only in the running app and is rebuilt fresh each time a session starts. The durable record of
  what happened is the mastery-signal log (`003-mastery-engine`, `004-exercise-plugin-engine`),
  which this feature persists per child but does not redefine.
- **Persisted per-child mastery-signal log**: the append-only list of `MasterySignal` records for
  one child, stored under that child's namespaced storage key (`006-accounts-privacy`'s
  `childStorageKey`), read back to compute the mastery percentage shown per FR-008.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A parent with zero existing profiles can reach their first practice question in 3 or
  fewer screens/steps (create profile → choose tier → first question), with zero payment prompts
  anywhere in that path.
- **SC-002**: Across repeated testing, two child profiles on the same device never show each
  other's mastery percentage or session progress — 100% separation, matching
  `006-accounts-privacy`'s per-child isolation guarantee.
- **SC-003**: A child's mastery percentage, once earned, survives a full page reload/new browser
  session with no loss or reset — proving persistence rather than in-memory-only state.
- **SC-004**: A completed 10-question session always results in exactly 10 new mastery signals
  recorded for the active child — zero lost, zero duplicated, regardless of how many answers were
  correct.

## Assumptions

- Exactly one exercise (`002-mental-addition-exercise`) and one competency
  (`math.addition.mental`) exist for V1 — the UI does not need an exercise picker, only a tier
  picker, matching `specs/README.md`'s V1 scope.
- Tier selection for V1 is a manual choice made by the child/parent before each session, not an
  automatic recommendation — the adaptive "what tier should this child practice next" logic
  (`005-daily-practice`) is explicitly Phase 2, out of scope here.
- Visual/UX polish (the playful, game-like look described in `docs/product/vision.md` for the
  child-facing practice loop) is not required for this feature to be considered done — a
  functionally correct, usable screen is the bar; visual design is expected to be iterated on
  afterward, not blocked on here.
- A single browser's local storage is the only persistence target for V1 (per
  `006-accounts-privacy`'s V1 scope) — nothing here introduces cross-device sync.

## Execution Architecture

Per `docs/architecture/decisions/0006-client-only-architecture.md`, this feature lives entirely in
`apps/web` (React) and calls the five already-implemented packages directly, in-process — no new
package, no network boundary:

- `@learncoreskills/profiles` — profile creation/listing/switching, using `window.localStorage` as
  the `KeyValueStore`.
- `@learncoreskills/competency-model` — the one V1 `Competency` record (`math.addition.mental`,
  `tierCount: 5`), authored as plain data in `apps/web` (this is the first place curriculum content
  becomes real, loadable data rather than the `docs/product/CURRICULUM.md` placeholder).
- `@learncoreskills/plugin-engine` + `@learncoreskills/mental-addition` — `createRegistry` with the
  one `mentalAdditionPlugin`, then `createSession`/`validateAnswer`/`createMasterySignal` to run a
  session.
- `@learncoreskills/mastery-engine` — `computeCompetencyMastery` over the active child's persisted
  signal log, to render FR-008's percentage.

The one genuinely new piece of glue code this feature introduces is a small, thin
read/append/persist helper for a child's `MasterySignal[]` log under
`childStorageKey(childId, "mastery-signals")` in `window.localStorage` — this is app-level wiring
(FR-007), not new business logic; none of the five packages persist a signal log themselves (each
already documents storage as "the caller's job").

## Out of Scope

- Adaptive/weakness-prioritized daily sessions (`005-daily-practice`).
- Printable worksheets (`007-printable-worksheets`) and teacher mode (`008-teacher-mode`).
- Radar/spider chart mastery visualization and the Level 1–5 badge UI (both explicitly deferred
  past V1 per `specs/README.md`).
- Country/age-band profile fields, profile export/import, and profile deletion
  (`006-accounts-privacy`'s Phase 3 scope).
- Any exercise other than mental addition, and any competency other than `math.addition.mental`.
- Final visual/UX design polish (see Assumptions above).

## Related

- `specs/001-competency-model/spec.md`
- `specs/002-mental-addition-exercise/spec.md`
- `specs/003-mastery-engine/spec.md`
- `specs/004-exercise-plugin-engine/spec.md`
- `specs/006-accounts-privacy/spec.md`
- `specs/README.md` (V1 scope)
