# Quickstart: Validating Place Value Mastery Tracking (Grades 1-5)

Manual end-to-end validation once implementation lands. Assumes the `../app` workspace's usual
dev setup (`npm install` at the repo root, then the commands below from `../app`).

## Prerequisites

```bash
cd ../app
npm install
npm run typecheck
npm test
```

All existing tests must still pass unmodified — no existing package, component, or type changes.

## 1. Place-value topics appear and are practicable (User Story 1)

```bash
npm run dev --workspace apps/web
```

1. Open the app, create or select a child profile with a school grade set.
2. On the home screen's topic picker, confirm four new checkboxes appear: place value
   understanding, add/subtract powers of ten, rounding, multiply/divide by powers of ten.
3. Check **Rounding** only, start a session, confirm each question renders as a tappable choice
   (not a numeric keypad).
4. Check **Add/Subtract Powers of Ten** only, start a session, confirm questions render as a
   typed-numeric equation.
5. Complete both sessions across at least 3 separate visits (or reset `localStorage` between runs)
   and confirm neither competency's mastery jumps straight to 100% after one session.

## 2. Difficulty ramps and auto-adapts per topic (User Story 2)

1. With a fresh child profile, practice **Place Value Understanding** for several sessions
   answering correctly every time; confirm later sessions ask about a larger place-value scope
   (e.g. millions, or decimals) than the first session.
2. Repeat with deliberately wrong answers; confirm the topic's difficulty moves back down.
3. Confirm this happens with zero manual grade/level selection anywhere in the picker or session
   UI.

## 3. Parent sees place-value progress in existing reports (User Story 3)

1. Navigate to **Parent Area** → the advancement report.
2. Scroll to the skill mastery table: confirm rows for all four new competencies appear at their
   correct grade label once attempted.
3. In the grade-selection control, select G1, G3, G4 and G5 in turn and confirm the mathematics
   radar's "place value" area reflects the new competencies' mastery at that grade, with an
   explicit no-data state before any attempts.

## 4. Determinism and difficulty ramp (Principle VI, contracts/place-value-plugin.contract.md)

```bash
npm test --workspace @learncoreskills/place-value-understanding
npm test --workspace @learncoreskills/place-value-powers-of-ten
npm test --workspace @learncoreskills/place-value-rounding
npm test --workspace @learncoreskills/place-value-multiply-divide-ten
```

## 5. Full workspace check

```bash
npm run typecheck
npm run lint
npm test
```
