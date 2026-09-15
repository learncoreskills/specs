# Quickstart: Validating Number Sense Mastery Tracking (Grades 1-5)

Manual end-to-end validation once implementation lands. Assumes the `../app` workspace's usual
dev setup (`npm install` at the repo root, then the commands below from `../app`).

## Prerequisites

```bash
cd ../app
npm install
npm run typecheck
npm test
```

All existing tests must still pass unmodified — no existing package, component, or type changes
(research.md).

## 1. Number-sense topics appear and are practicable (User Story 1, FR-001 to FR-004)

```bash
npm run dev --workspace apps/web
```

1. Open the app, create or select a child profile with a school grade set.
2. On the home screen's topic picker, confirm eight new checkboxes appear alongside the existing
   topics: counting & number range, skip counting, odd & even, ordinal numbers, negative numbers,
   primes/factors/multiples, square numbers, Roman numerals.
3. Check **Odd & Even** only, start a session, confirm each question renders as a 2-option
   tappable choice (not a numeric keypad), answer a few correctly and a few incorrectly, and
   confirm right/wrong feedback.
4. Check **Counting & Number Range** only, start a session, confirm questions render as a typed
   numeric prompt.
5. Complete both sessions across at least 3 separate visits (or reset `localStorage` between runs)
   and confirm neither competency's mastery jumps straight to 100% after one session (SC-002).

## 2. Difficulty ramps and auto-adapts per topic (User Story 2, FR-005 to FR-006a)

1. With a fresh child profile, practice **Roman Numerals** for several sessions answering
   correctly every time; confirm later sessions present harder numerals (larger range) than the
   first session (SC-006) — same up-progression behavior as the existing Addition topic (spec
   019).
2. Repeat with deliberately wrong answers; confirm the topic's difficulty moves back down rather
   than staying fixed or resetting.
3. Confirm this happens with **zero manual grade/level selection anywhere in the picker or
   session UI** — consistent with spec 019's topic-only picker.

## 3. Parent sees number-sense progress in existing reports (User Story 3, FR-010 to FR-011)

1. Navigate to **Parent Area** → the advancement report.
2. Scroll to the skill mastery table: confirm rows for all eight new competencies appear at their
   correct grade label (G1 for counting-range/skip-counting/odd-even/ordinals, G4 for
   negative-numbers, G5 for primes-factors/squares/roman-numerals) once attempted.
3. In the grade-selection control, select each of G1, G4 and G5 in turn and confirm the
   mathematics radar's "number-sense" area reflects the new competencies' mastery at that grade,
   with an explicit no-data state before any attempts.

## 4. Determinism and difficulty ramp (Principle VI, contracts/number-sense-plugin.contract.md)

```bash
npm test --workspace @learncoreskills/number-sense-counting-range
npm test --workspace @learncoreskills/number-sense-skip-counting
npm test --workspace @learncoreskills/number-sense-odd-even
npm test --workspace @learncoreskills/number-sense-ordinals
npm test --workspace @learncoreskills/number-sense-negative-numbers
npm test --workspace @learncoreskills/number-sense-primes-factors
npm test --workspace @learncoreskills/number-sense-squares
npm test --workspace @learncoreskills/number-sense-roman-numerals
```

Each package's tests must assert that `generateQuestion(grade, seed)` is deep-equal across
repeated calls with the same `(grade, seed)`, throws for any grade outside `1..gradeCount`, and
that a sample generated at its highest grade is measurably harder than a sample at its lowest
(contract rule 2).

## 5. Full workspace check

```bash
npm run typecheck
npm run lint
npm test
```
