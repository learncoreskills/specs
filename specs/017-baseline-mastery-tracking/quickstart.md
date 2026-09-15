# Quickstart: Validating the Baseline (Pre-School) Tracked Mastery Tier

Manual end-to-end validation once implementation lands. Assumes the `../app` workspace's usual dev
setup (`npm install` at the repo root, then the commands below from `../app`).

## Prerequisites

```bash
cd ../app
npm install
npm run typecheck
npm test
```

All existing tests must still pass unmodified — the four existing exercises' behavior is
byte-for-byte preserved (research.md #3).

## 1. Baseline exercises appear and are practicable (User Story 1, FR-001 to FR-008)

```bash
npm run dev --workspace apps/web
```

1. Open the app, create or select a child profile.
2. On the home screen's practice picker, confirm six new checkboxes appear alongside the four
   existing operations: Counting & Quantities, Concrete Addition/Subtraction, Direct Comparison,
   Calendar & Time Basics, Shape Recognition, Positional Language.
3. Check **Shape Recognition** only, start a session.
4. Confirm each question renders as a prompt with 2-4 tappable options (not a numeric keypad),
   answer a few correctly and a few incorrectly, and confirm the right/wrong feedback banner names
   the correct option's label (not a raw id).
5. Check **Concrete Addition/Subtraction** only, start a session, and confirm questions render as
   an emoji-object equation with a numeric input, same interaction as the existing Addition
   exercise.
6. Complete both sessions across at least 3 separate visits (or reset `localStorage` between runs
   to simulate separate sessions) and confirm neither competency's mastery jumps straight to 100%
   after one session (SC-002) — check via the mastery text/report in step 3 below.
7. With some Grade 1 mastery already present (e.g. prior Addition practice), confirm baseline
   modules are still immediately checkable with no unlock step (User Story 3, FR-006).

## 2. Parent sees baseline progress in existing reports (User Story 2, FR-009 to FR-011)

1. Navigate to **Parent Area** → the advancement report.
2. In the grade-selection control, confirm a **"P"** option now appears alongside G1-G5
   (Clarifications: extend the grade selector).
3. Select **P**: confirm the mathematics radar chart renders using the baseline competencies'
   areas (number-sense, comparing-ordering, addition, measurement, time, geometry), with
   positional-language's mastery folded into the geometry spoke alongside shape-recognition
   (Clarifications).
4. With no baseline attempts yet on a fresh profile, confirm the radar shows an explicit no-data
   state, not a false 0%.
5. Scroll to the skill mastery table: confirm rows for the ten baseline competencies appear
   alongside existing Grade 1-5 rows once attempted, labeled "P".

## 3. Determinism (Principle VI)

```bash
npm test --workspace @learncoreskills/baseline-shape-recognition
npm test --workspace @learncoreskills/baseline-counting-quantities
npm test --workspace @learncoreskills/baseline-concrete-addition-subtraction
npm test --workspace @learncoreskills/baseline-direct-comparison
npm test --workspace @learncoreskills/baseline-calendar-time-basics
npm test --workspace @learncoreskills/baseline-positional-language
```

Each package's tests must assert that `generateQuestion(1, seed)` is deep-equal across repeated
calls with the same seed, and throws for any `grade !== 1` (contracts/baseline-plugin.contract.md
rule 1).

## 4. Full workspace check

```bash
npm run typecheck
npm run lint
npm test
```
