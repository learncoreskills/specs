# Quickstart: Automatic Per-Topic Grade Progression

Validates `deriveTopicGrade`'s adaptation rule, the retired manual grade picker, the new
school-grade profile control, the home-screen tag list, and the in-session indicator, end-to-end
against spec.md's acceptance scenarios.

## Prerequisites

- `learncoreskills/app` repo checked out, npm installed at the workspace root.
- All packages this feature touches already implemented and unchanged in behavior except for the
  additions described here: `mastery-engine` (003, new `deriveTopicGrade`), `profiles` (006,
  `ChildProfile.currentGrade`/`setChildGrade` reused as-is), `competency-model` (001),
  `plugin-engine` (004).

## Setup

```bash
cd app
npm install
```

## Run every touched package's tests

```bash
npm test --workspace packages/core/mastery-engine
npm test --workspace apps/web
```

## Validation scenarios (map to spec.md Acceptance Scenarios)

### Scenario 1 — a topic's first-ever attempt starts at the child's school grade (User Story 2, AS-1; spec SC-002)

```ts
import { deriveTopicGrade } from "@learncoreskills/mastery-engine";
import { mentalAdditionCompetency } from "../apps/web/src/curriculum.js";

const grade = deriveTopicGrade([], mentalAdditionCompetency, /* schoolGradeFloor */ 2);
// Expect: grade === 2 — no prior signals, falls straight through to the school-grade floor.
```

### Scenario 2 — strong performance moves a topic up exactly one grade (User Story 2, AS-2)

```ts
// Build >= 5 signals for mentalAdditionCompetency.id at grade 2, all correct (>= 90%).
const signals = Array.from({ length: 10 }, (_, i) => ({
  competencyId: mentalAdditionCompetency.id,
  grade: 2,
  correct: true,
  timeMs: 1000,
  timestamp: i,
  questionId: `q${i}`,
}));

const grade = deriveTopicGrade(signals, mentalAdditionCompetency, 2);
// Expect: grade === 3
```

### Scenario 3 — weak performance moves a topic down exactly one grade (User Story 2, AS-3)

```ts
// Same shape as Scenario 2, but only 2 of 10 correct (20% < WEAK_THRESHOLD).
const grade = deriveTopicGrade(weakSignals, mentalAdditionCompetency, 2);
// Expect: grade === 1
```

### Scenario 4 — average performance leaves a topic's grade unchanged (User Story 2, AS-4)

```ts
// Same shape, 7 of 10 correct (70%, between WEAK_THRESHOLD and MASTERY_THRESHOLD).
const grade = deriveTopicGrade(averageSignals, mentalAdditionCompetency, 2);
// Expect: grade === 2 (the lastGrade every signal above was recorded at)
```

### Scenario 5 — two topics for the same child drift to different grades independently (User Story 2, AS-5; spec SC-004)

```ts
const additionGrade = deriveTopicGrade(strongAdditionSignals, mentalAdditionCompetency, 2);
const multiplicationGrade = deriveTopicGrade(weakMultiplicationSignals, mentalMultiplicationCompetency, 2);
// Expect: additionGrade > multiplicationGrade (e.g. 5 vs 1) — each call only ever looks at
// signals matching its own competency.id, so mixing both competencies' signals into one shared
// `signals` array (as a real child's full log would be) does not cross-contaminate either result.
```

### Scenario 6 — floor and ceiling hold (User Story 2, AS-6/AS-7)

```ts
// At grade 1 with a weak session: expect deriveTopicGrade(...) === 1, not 0.
// At grade 5 (mentalAdditionCompetency.gradeCount) with a strong session: expect === 5, not 6.
```

### Scenario 7 — a baseline/single-level topic never moves (spec FR-015)

```ts
import { baselineShapesCompetency } from "../apps/web/src/curriculum.js"; // gradeCount: 1

const grade = deriveTopicGrade(anySignals, baselineShapesCompetency, 1);
// Expect: grade === 1, regardless of how strong/weak `anySignals` looks.
```

### Scenario 8 — `GradePicker` shows no grade/level control (User Story 3, AS-1; spec SC-007)

```tsx
render(<GradePicker childId="alex" onStart={onStart} />);
// Expect: screen.queryByLabelText(/grade/i) is null — no <select>/radio/etc. exists for grade,
// only one checkbox per topic.
```

### Scenario 9 — starting a session resolves each checked topic's own derived grade (User Story 3, AS-2/AS-3)

```tsx
// Seed localStorage so "addition" derives to grade 3 and "multiplication" derives to grade 1
// (per Scenario 5's shape), then check both boxes and click "Start session".
fireEvent.click(screen.getByLabelText("Addition"));
fireEvent.click(screen.getByLabelText("Multiplication"));
fireEvent.click(screen.getByText("Start session"));
// Expect: onStart called with
//   [{ exerciseKey: "addition", grade: 3 }, { exerciseKey: "multiplication", grade: 1 }]
// (order per exercises.ts's fixed order, unchanged from today).
```

### Scenario 10 — home screen shows one tag per practiced topic, none for unpracticed ones (User Story 4, AS-1/AS-2/AS-3)

```tsx
// A child with signals for addition and multiplication only (out of all 10 exercises):
render(<TopicMasteryTags childId="alex" />);
// Expect: exactly two tags rendered, labeled "Addition" and "Multiplication", each showing its
// own grade and score — no tag for subtraction, division, or any baseline topic.

// A brand-new child with zero signals:
render(<TopicMasteryTags childId="new-child" />);
// Expect: zero tags rendered, and this is not an error/empty-state message either — just nothing.
```

### Scenario 11 — in-session question indicator matches each question's own topic and grade (User Story 5, AS-1/AS-2; spec SC-006)

```tsx
// A mixed session with addition at grade 3 and multiplication at grade 1:
render(
  <PracticeSession
    childId="alex"
    selections={[{ exerciseKey: "addition", grade: 3 }, { exerciseKey: "multiplication", grade: 1 }]}
    onComplete={onComplete}
  />,
);
// For every question shown across the session: expect the rendered topic name + grade indicator
// to match that specific question's own exercise/grade — verified by comparing against
// composeMixedSession's known output for the same (selections, seed), not just spot-checked.
```

### Scenario 12 — parent sets school grade from profile management, not only Parent Area (User Story 1, AS-1/AS-2)

```tsx
render(<ProfileManager profiles={[child]} activeChildId={child.id} onCreate={onCreate} onSwitch={onSwitch} />);
// Expect: a "School grade" control (GradeSelector) is present and selecting "G3" persists via
// setChildGrade — confirmed by re-rendering and seeing "G3" pre-selected, per useChildGrade's
// existing read-after-write contract (unchanged from 012-progression-radar-chart).
```

## Expected outcome

All scenarios above pass as Vitest unit/component tests, maintaining `mastery-engine`'s existing
95%+ line/branch coverage gate (ADR-0004) and `apps/web`'s 70%+ gate. No pre-existing test
asserting mastery *values* or session-composition behavior (`mixedSession.test.ts`,
`PracticeSession.test.tsx`'s existing scoring/timeout cases) changes its expected numbers — this
feature only changes how a session's `grade` is chosen, never how questions are generated, scored,
or how mastery is computed from the resulting signals.
