# Quickstart: Progression Radar Chart

Validates the feature end-to-end against the spec's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` checked out, npm installed at the workspace root. Builds on
  `specs/011-parent-area-export-import`'s existing `/parent` route — no new sibling-repo
  dependency.

## Setup

```bash
cd app
npm install
```

## Run

```bash
npm run dev --workspace apps/web
# then open http://localhost:5173/, create a child profile, complete a few practice questions
# so at least one mastery signal exists, then open /parent
```

## Run the new/changed unit tests

```bash
npm test --workspace apps/web
npm test --workspace packages/core/profiles
npm test --workspace packages/core/child-export
npm run coverage --workspace apps/web   # ADR-0004's 70% bar
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — grade prompt appears before either chart (User Story 2, AS-1)

Create a fresh child profile, complete at least one practice question (so the "no progress yet"
empty state has already cleared), then open `/parent`. Expect: `GradeSelector` is shown, offering
G1–G5; neither radar chart renders yet.

### Scenario 2 — setting a grade renders both charts (User Story 2, AS-2; User Story 1, AS-1)

Pick a grade in `GradeSelector`. Expect: it persists (reload the page — the same grade is still
selected), and both the mathematics radar and the whole-child radar render immediately, with no
extra action needed.

### Scenario 3 — mathematics radar reflects real mastery (User Story 1, AS-1)

With `math.addition.mental` (level 1) practiced enough to produce a real mastery percentage
(`specs/003-mastery-engine`'s ≥5-attempts threshold) and the child's grade set to G1, open the
mathematics radar. Expect: the "Addition" axis shows that exact percentage as its current value,
with the target shape at 100% on the same axis. Every other mathematics area axis (no competency
content exists for them yet) shows the distinct "not yet applicable at this grade" state, not 0%.

### Scenario 4 — changing grade changes which competencies count (Edge Cases)

With the same child, change the grade from G1 to G2. Expect: the "Addition" axis (whose only
competency is level 1) now shows the "not yet applicable at this grade" state instead of a real
percentage, since no competency targets G2 yet — no mastery data is lost, only what counts toward
the current axis changes (confirm by switching back to G1 and seeing the same percentage as
Scenario 3 again).

### Scenario 5 — whole-child radar shows exactly one real axis (User Story 3, AS-1/AS-2)

Open the whole-child radar. Expect: the "Mathematics" axis shows the same overall value as the
mathematics radar's aggregate; all 19 other domain axes are visibly distinct (muted/placeholder
style) and, per the accessibility contract, expose a text explanation identifying them as "not
tracked yet" rather than a low score — confirm by inspecting the accessible text/label for one
such axis, not only its visual style.

### Scenario 6 — an old export still imports after the schema bump (regression on `specs/011`)

Import a `schemaVersion: 1` fixture export (predating `currentGrade`). Expect: the import
succeeds, the resulting child's `currentGrade` is unset (`GradeSelector` appears), and every other
field (alias, mastery signals) matches the source file exactly — confirms the v1→v2 migration
(research.md) doesn't regress `specs/011`'s existing "old files always import" guarantee.
