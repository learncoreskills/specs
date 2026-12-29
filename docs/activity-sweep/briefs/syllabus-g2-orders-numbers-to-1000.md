# syllabus-g2-orders-numbers-to-1000 (G2) - TWEAK

Refs: G2.NUM.4 (frameworkSkillId mathematics.G2.3). Sibling: places-numbers-on-number-line-0-1000 covers G2.NUM.5.

## Decision
TWEAK. The format (arrange cards in order) is already a doing task; the content is the problem.

## Current state
- createOrderingPlugin (template-ordering) with a hand-written bank of ONE entry per grade.
- G2 entry is always 863, 683, 638, 601 descending, so every seeded item is the same 4 numbers (only the shuffle varies, 10 questions/session are near-identical).
- G1 entry (199, 245, 254 ascending) sits in the G2 bank, not a ladder.
- No <, >, = symbols: the "compares and orders using <, >, =" half of the reference row is uncovered. No misconception feedback, no scene.
- Coverage PARTIAL: ordering covered at one fixed set; comparing with symbols uncovered; 3-digit range not sampled. Kid-friendliness flat.

## Objective
Child orders and compares 3-digit numbers (100-999) by place value, ascending and descending, and uses <, >, = between two numbers.

## Target experience
- Keep template-ordering, but add a generator mode (seeded, `randInt`) in place of the fixed bank. Add template/scene reuse check in app/apps/web/src/activity-engine/scenes/ (card-sort or number-track scene first).
- Ladder: L1 3 numbers differing in hundreds; L2 3 numbers same hundreds, differ in tens; L3 4 numbers, same hundreds+tens differing in units, or digit-permutation sets (863, 836, 683, 638); L4 descending with a "box" 3 vs 4 digit trap avoided (stay in 100-999).
- Direction shown with an arrow icon + "smallest to biggest" ribbon, not a sentence. Cards >=44px (target 64px), tap-to-place or drag with slots.
- Optional second mode "compare": two number cards plus a croc-mouth/greater-than choice (<, =, >) as large buttons; same seeded generator.
- Cap the text: one short instruction, numbers as cards.

## Misconception feedback
- Compares by digit sum or last digit: highlight hundreds column first, "Look at the hundreds first."
- Ascending/descending reversed: replay with arrow, "You put biggest first."
- Permutation sets: show place-value chips (H/T/U colours) under the cards on a wrong answer.

## Strings (en + fr, keys only)
activity.ordersTo1000.instruction.ascending / .descending / .compare
activity.ordersTo1000.hint.hundredsFirst / .tensNext / .unitsLast
activity.ordersTo1000.feedback.reversed / .digitSum / .correct
activity.ordersTo1000.symbol.lessThan / .greaterThan / .equals (screen-reader labels)
activity.ordersTo1000.slot.position (aria "position {n} of {total}")
activity.ordersTo1000.direction.arrowLabel
French about 30% longer: reserve card-row space; numbers carry no baked text.

## Reduced motion / a11y
- Snap and shake animations replaced by a colour outline plus an immediate state change under prefers-reduced-motion.
- Each card has an aria-label (number read as words per locale); slots announce position; non-drag alternative (tap card, then tap slot).

## Acceptance
- >=50 distinct seeded items per level across 100-999; no duplicates in a set; shuffled order never equals the answer.
- Determinism test per seed; fr/en present same order.
- Misconception hint tests for each distractor kind; keys exist in en and fr.
- Plugin competency and grade bank for G1/G2 retained; coverage gate passes.

## Repos touched
subjects/mathematics (template-ordering, syllabus-content-g2, i18n strings), app (scene reuse/wiring only if needed), specs (spec note).
