# Brief: syllabus-g2-finds-missing-number-in-equation

Decision: REDESIGN (bank is also THIN). Grade 2. Refs: G2.ALG.1 (also G1.ALG.2 for the g1 entry).

## Current state
- createNumericAnswerPlugin (template-numeric-answer), bank in syllabus-content-g2/src/content.ts:534.
- Bank = ONE item per grade: g1 "7 + ? = 12" (5), g2 "? - 6 = 15" (21). Every seed gives the same question.
- toPresentation returns { kind: "equation", equation: en.prompt }. The child reads a bare equation and types a number. The fr string is a copy of the en string, with no teaching.
- No visual, no feedback and no distractors. No x equations, no unknown in other positions, nothing across 20..100.
- Covered: "? - n = m" within 100, one instance. Uncovered: +, x, unknown in any position, inverse-operation reasoning.
- The only sibling is solves-one-step-word-problem, which is a different skill.

## Objective
The child finds the unknown by acting on a model (jump back or forward, add or remove counters), and sees why the inverse operation works.

## Target experience
- Reuse the NumberLineScene "hidden jump" mode. A frog starts at ?, hops -6 and lands on 15. The child drags the start marker or taps the number. Alternative for + and x: CountersScene with a covered group (a cup hides some counters; the total is shown).
- Show the equation as a big, short box: "[?] - 6 = 15". Use a numeric keypad or pick-from-3 as a fallback.
- Generator (replace the bank with a seeded generator, 10+ distinct items per level):
  - L1 (g1): a + ? = b, ? + a = b, b <= 20.
  - L2: ? - a = b, a - ? = b within 20, plus + within 50.
  - L3 (g2 core): unknown in any position of + and - within 100, both tens-and-ones forms.
  - L4: x with 2, 5, 10 (? x 5 = 30, 4 x ? = 20), counters grouped.
- Same-seed determinism is kept. Avoid repeating the same item in one session of 10.

## Misconception feedback
- Wrong = b + a for "? - a = b" (e.g. 15 + 6 is right, but 15 - 6 = 9 is the error): show the hop going the wrong way, then replay it back. Message: "Undo the subtract: add 6 back."
- Wrong = b - a for "a + ? = b" (adds instead of finding the gap): show the gap on the line.
- Wrong = a + b for "a + ? = b": the frog overshoots b.
- Off-by-ten errors with tens/ones: highlight the place-value blocks.

## String keys (en + fr, no baked text; fr ~30% longer)
activity.missingNumber.prompt (the equation is built from the template, with no text); .hint.undoSubtract; .hint.undoAdd; .hint.gap; .hint.groups; .a11y.equation ("What number goes in the box? {a} minus {b} equals {c}"); .a11y.frog; .feedback.correct; .feedback.tryAgain; .keypad.ok; .keypad.clear.

## Reduced motion and a11y
- With prefers-reduced-motion, the hop animation becomes a static arc with an arrow and an instant landing. Show the numeric label.
- Targets >= 44px. aria-live for feedback. The scene has an aria-label with the equation read out. The keypad is keyboard-operable.
- Text is <= 6 words per screen.

## Acceptance
- >= 10 distinct seeded items per level, with the g1 and g2 ladder above. The determinism test passes.
- Both en and fr keys are present with no hardcoded prompts.
- Distractor and misconception hints are unit-tested. Coverage gate passes.
- Scene: component test with reduced-motion branch.

## Repos touched
mathematics (template-numeric-answer or a new equation-gap template, syllabus-content-g1/g2 content, i18n), app (activity-engine scene mode + presentation kind mapping), specs (spec.md).
