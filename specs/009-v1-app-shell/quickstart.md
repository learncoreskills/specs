# Quickstart: V1 App Shell (Practice Loop Integration)

Validates the feature end-to-end against the spec's acceptance scenarios. Unlike the five
dependency packages, this is an app, not a library — validation is a mix of automated tests and a
manual run-through in a real browser.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- All five dependency packages already implemented (they are): `competency-model`, `plugin-engine`,
  `mental-addition`, `mastery-engine`, `profiles`.

## Setup

```bash
cd app
npm install
```

## Run automated tests

```bash
npm test --workspace apps/web
npm run coverage --workspace apps/web   # tracked at 70%+ per ADR-0004, not hard-blocking
npm run typecheck --workspace apps/web
```

## Manual run-through (map to spec.md Acceptance Scenarios)

```bash
npm run dev --workspace apps/web
# open the printed local URL in a browser
```

### Scenario 1 — first-time use, zero profiles (User Story 2, AS-1; SC-001)

1. Open the app with an empty `localStorage` (a fresh/incognito browser profile, or manually clear
   site data).
2. Expect: a profile-creation prompt, no tier picker or session UI visible yet (FR-001).
3. Create a child profile with an alias.
4. Expect: the app moves straight to the tier picker / home screen — no payment/upgrade prompt
   appeared at any point (FR-002, AS-2 of User Story 2).

### Scenario 2 — a full practice session (User Story 1, AS-1 through AS-3)

1. From the home screen, pick a tier (e.g. Tier 1) and start a session.
2. Expect: the first question appears, no visible timer/countdown anywhere (FR-006).
3. Answer several questions, mixing correct and incorrect answers.
4. Expect: after each submission, correct/incorrect feedback appears immediately; when wrong, the
   correct answer is shown; the app then auto-advances to the next question with no extra click
   needed (FR-005).
5. Answer all 10 questions.
6. Expect: a session summary appears showing the child's current mastery percentage for mental
   addition, as a plain number — no chart, no badge (FR-008).

### Scenario 3 — persistence across a reload (AS-4 of User Story 1; SC-003)

1. After Scenario 2, reload the browser tab (full page reload, not just React re-render).
2. Expect: the same mastery percentage from the end of Scenario 2 is still shown for the active
   child — proving it was read back from `localStorage`, not held only in memory.

### Scenario 4 — two children stay fully separate (User Story 2, AS-3; SC-002)

1. From the home screen, create a second child profile.
2. Expect: the newly created child becomes active or is selectable; the first child's mastery
   percentage is not shown.
3. Run a short session as the second child (a few questions is enough).
4. Switch back to the first child.
5. Expect: the first child's mastery percentage is exactly what it was at the end of Scenario 3,
   unaffected by anything done as the second child.

### Edge case — abandoning a session partway through

1. Start a new session and answer 3 of the 10 questions.
2. Navigate away (e.g. reload the page) before finishing.
3. Expect: returning to the home screen, the mastery percentage reflects those 3 answered
   questions (via `computeCompetencyMastery` over whatever signals were recorded) — nothing was
   lost, and nothing forced the session to "complete."

### Edge case — a child with zero sessions ever played

1. Create a brand-new third child profile and do not start any session.
2. Expect: their mastery percentage displays as 0% (or an equivalent "not started" presentation),
   never blank or an error (matches `003-mastery-engine`'s zero-attempts behavior).

## Expected outcome

All four scenarios and both edge cases hold exactly as described, and the automated test suite
(component/hook-level tests for the new `apps/web` code) passes with `apps/web` at or above
ADR-0004's 70% tracked coverage bar.
