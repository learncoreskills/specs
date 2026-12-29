# preschool-pick-the-right-way (P, K.NUM.8 / mathematics.P.32)

Decision: TWEAK, plus NEW:trace-the-numeral (writing is uncovered).

## Current state
- Bank `syllabus-content-p/src/banks/numeralFormation.ts`, template-multiple-choice, 21 entries (L1 0,1,2,3,5; L2 0-9; L3 2,3,5,6,7,9), ~3-4 text options each.
- Reversed look is faked with emoji text "🪞2🪞"; it is not a mirrored glyph, so it teaches nothing and reads as noise. 6/9 swap is valid.
- Prompt is a text sentence, same for every item (no target numeral said or shown), so the child only spots the odd glyph. No scene, no teaching feedback.
- Range 0-9 recognition only. Reference row K.NUM.8 is "writes numerals 0-20 with correct formation": recognition of orientation partially covered, writing and 10-20 uncovered. Siblings (numeral-twins, number-hunt) cover identity, not formation.

## Objective
Child recognises the correctly formed numeral vs its mirror image (0-10, then 11-20 digits via 1 reversed and 2 reversed), as a step toward writing.

## Target experience
- Keep multiple choice, but render options as large glyph tiles (>=64px, targets >=44px) with the wrong ones drawn by CSS scaleX(-1) of the real glyph (no emoji). Spoken prompt "Find the 3 that faces the right way" with the numeral shown in a small model card (key-driven, number interpolated), audio via existing TTS.
- Ladder: L1 numerals 1-5 (2 options, one mirrored); L2 0-9 (3 options, 2 mirrored/rotated); L3 6/9 plus 10-20 two-digit (mirrored whole, swapped digit order e.g. 12 vs 21).
- Seeded variants: shuffle position, pick distractor mix per seed; at least 3 distinct items per level.
- Misconception feedback: wrong mirror pick shows the correct glyph beside the mirrored one with a "flip" animation and line "Look, the 3 bumps open to the right"; digit-order swap on 12/21 says "The 1 comes first".

## Strings (en + fr, keys only)
activity.pickRightWay.prompt, .promptNumeral ({n}), .modelCard, .hintMirror, .hintSixNine, .hintDigitOrder, .correct, .tryAgain, .aria.option ({n}, correct-facing unknown to SR so label "numeral {n}"), .aria.model.
French ~30% longer; no baked text in the bank.

## Reduced motion / a11y
Flip animation replaced by side-by-side static comparison under prefers-reduced-motion. Each tile has aria-label "numeral {n}" and a mirrored tile says "numeral {n}, backwards" only in feedback, not before the answer.

## NEW:trace-the-numeral
Tracing canvas with dotted numeral guide and start dot/arrow, stroke-order checkpoints, numerals 0-9 then 10-20. Needs a new engine scene (no tracing scene exists in activity-engine/scenes). Touch targets large, tolerance generous, reduced-motion shows static stroke arrows.

## Acceptance
Bank has no emoji glyph hacks; mirrored rendering via component; en+fr keys present; L3 covers 10-20; tests in tests/pick-the-right-way.test.ts updated; reduced-motion and aria verified.

## Repos touched
mathematics (syllabus-content-p bank, template-multiple-choice glyph option rendering), app (i18n, engine scene for trace), specs.
