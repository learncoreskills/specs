# Group 29 (g5) briefs

Shared: bank = 2 items per TrueFalse (levels 1/2), generic "study-skills" statements, no number or scene. Replace statements with concrete worked cases. All strings en+fr keys, short, no baked text; reduced-motion = no shake/slide, static highlight; targets >=44px; aria-label on every tappable card.

## syllabus-g5-judges-whether-answer-reasonable (G5.PSR.5 / G3.PSR.3 lead-in) REDESIGN
Objective: child rejects an unreasonable answer by estimating. Reuse a scene with a story card + 3 answer chips (or a number-line estimate band). Ladder: L1 absurd magnitude (340 kids in a class); L2 close-but-off (rounded 48x21 ~ 1000 vs 10,080 shown). 8+ seeded cases. Feedback: show the rounded estimate beside the answer; misconception "calculation was done so it is right".
Keys: reasonable.story.N, reasonable.answer.N, reasonable.hint.estimate, reasonable.ok, reasonable.tooBig, reasonable.tooSmall. a11y: read story + answer as one label.

## syllabus-g5-finds-own-mistake-in-wrong-answer (G5.PSR.4) REDESIGN
Objective: tap the step where a worked solution first goes wrong. Scene: 3-4 stacked step cards (column subtraction, fraction add, order of ops); tap the faulty line, it flips to corrected. Ladder: L1 arithmetic slip on 3 steps; L2 method error (add denominators) on 4 steps. Feedback: "steps before were fine, keep them" (counters restart-from-scratch).
Keys: mistake.step.N.text, mistake.prompt, mistake.fixed, mistake.keepEarlier, mistake.hint. a11y: steps are an ordered list, focusable, aria-label "step n".

## syllabus-g5-solves-problem-missing-surplus-info (G5.PSR.3) REDESIGN
Objective: tap facts in a short problem to mark needed / surplus / missing. Scene: problem as tappable fact chips + a question line; drag or tap to "needed", "not needed"; L1 name the missing fact, L2 surplus plus solve. Items: 8+ seeded problems with variable numbers. Feedback: strike the surplus chip, show the equation using only needed facts. FR text ~30% longer: keep 12-word problems at L1.
Keys: info.problem.N.facts, info.bin.needed, info.bin.surplus, info.bin.missing, info.hint, info.ok. a11y: chips tappable with state announced.

## syllabus-g5-tackles-unfamiliar-problem (G5.PSR.1) REDESIGN
Objective: apply a heuristic, not agree with advice. Scene: puzzle (pattern/guess-check) where child tries a guess, sees result, adjusts (e.g. two numbers sum 20 product 96, slider guess-check). Ladder: L1 pattern continue; L2 work backwards. Feedback: show the guess-check table narrowing. Misconception: leaving blank.
Keys: unfamiliar.puzzle.N, unfamiliar.guess, unfamiliar.tooHigh, unfamiliar.tooLow, unfamiliar.solved, unfamiliar.strategy.name. a11y: slider with aria-valuetext, +/- buttons.

## syllabus-g5-uses-calculator-correctly-checks-estimate (G5.PSR.5) REDESIGN
Objective: compare a calculator display to a quick estimate and spot a mistyped result. Scene: on-screen calculator display showing a result; child taps "plausible" or "retype" after rounding both factors (estimate chip). Ladder: L1 decimal-point slip; L2 missing digit / wrong operation. Feedback: estimate beside display. Also a "no calculator needed" case (6x50).
Keys: calc.display.N, calc.estimate.prompt, calc.plausible, calc.retype, calc.hint, calc.noNeed. a11y: display as live text label.

## syllabus-g5-reads-orders-numbers-to-ten-million (G5.NUM.1) TWEAK
Format is right (MC, 6 items) but THIN and BUGGY: fr options use "3 450,200" (comma = decimal in French; reads 3450.2). Use locale formatting with thin-space groups "3 450 200" (also "9 999 999", "10 000 000"). Expand to generated items (seeded 7-8 digit numbers); add place-value chart (reuse existing place-value scene) with digit highlight; ladder L1 compare/value to 1M, L2 to 10M plus billion. Distractors: digit-swap (3,504,200), wrong place (70,000), zero-count (100,000,000). Add write-from-words and order-three items.
Keys: bigNum.compare.largest, bigNum.compare.smallest, bigNum.digitValue, bigNum.words, bigNum.hint.placeValue, bigNum.billion. a11y: number read via formatted aria-label.
Repos: mathematics (content.ts g5, fr strings), app (scene reuse only).
