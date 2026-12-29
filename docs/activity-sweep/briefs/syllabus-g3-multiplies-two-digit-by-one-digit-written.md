# Brief: syllabus-g3-multiplies-two-digit-by-one-digit-written

Decision: REDESIGN (area-model / partial-products manipulation). Grade G3. Ref: G3.MD.6 (also G3.MD.4 distributive as strategy, G3.MD.5 tens x 1-digit as sub-step).
Date: 2026-10-03

## Current state
- Plugin in subjects/mathematics/packages/syllabus-content-g3/src/content.ts:170, createNumericAnswerPlugin (template-numeric-answer).
- Inline bank of 2 static items: "23 x 4 = ?" (92) and "37 x 6 = ?" (222). No generator, no levels, no seeded variety, no distractors (typed number), no feedback beyond right/wrong.
- Prompt is bare equation text, identical in en/fr; child reads and types. No scene, no teaching of the method.
- Reference G3.MD.6 asks for 2/3-digit x 1-digit via grid, partial products, short multiplication. Only the bare answer is covered: PARTIAL coverage at best, thin in practice. No sibling covers it (G3.MD.5 tens x 1-digit is a different plugin).

## Objective
Child splits a 2-digit number into tens and ones, multiplies each part, then adds the partial products (and later does short multiplication with carrying).

## Target experience
- New engine scene type AreaModelScene (check the 5 existing scenes first: Counters/NumberLine/TenFrame/PickGroup/CountPath do not fit; Counters is a base-ten-block fallback for level 1).
- Level 1 (2-digit tens x 1-digit, no regroup, e.g. 12-24 x 2-4): rectangle split into a tens block and a ones block; child taps/drags to fill the two partial products (e.g. 20 x 4 = 80, 3 x 4 = 12) then sums.
- Level 2 (regrouping in ones, products to 200, e.g. 3x-4x times 5-9): same grid, child enters both partials then total.
- Level 3 (2-digit x 1-digit to 99 x 9, plus 3-digit x 1-digit extension): short multiplication column with carry digit chips to place.
- Seeded generator, >=30 distinct items per level; avoid 2 items with same factors; tens digit 1-9, ones digit 1-9, multiplier 2-9.
- Always show total sum step; tap-once large number chips (>=44px), no free keyboard required.

## Misconception feedback (distractor logic)
- Forgets to multiply tens (23 x 4 -> 20 + 12 = 32 or 80+3): "Both parts get multiplied: 20 x 4 AND 3 x 4."
- Tens x ones place error (2 x 4 = 8 instead of 80): highlight tens value 20 in the model.
- Carry dropped (37 x 6 = 212): show 7 x 6 = 42, the 4 tens move over.
- Adds instead of multiplies partials. Feedback shows the grid with correct partials lit.

## Strings (en + fr, keys, no baked text, fr ~30% longer)
math.g3.mul2x1.prompt, .hint.split, .hint.tens, .hint.ones, .hint.sum, .hint.carry, .feedback.correct, .feedback.forgotTens, .feedback.placeValue, .feedback.droppedCarry, .feedback.addedNotMultiplied, .scene.label, .scene.tensPart, .scene.onesPart, .scene.total, .level1.title/.level2.title/.level3.title. Equations stay as numerals; no sentence for PK-G1 style, short text.

## Reduced motion / a11y
- Splitting and summing animations replaced by instant state change under prefers-reduced-motion.
- Scene has an aria-label (scene.label) describing "rectangle 23 x 4 split into 20 x 4 and 3 x 4"; chips are buttons with aria-labels; partial products announced via live region.

## Acceptance
- Plugin generates seeded items across 3 levels, no repeated item in a 10-question session.
- Child completes partials by tapping/dragging, not typing the final answer only.
- Each wrong-answer pattern above produces the specific feedback.
- en+fr keys complete; targets >=44px; reduced-motion test; scene a11y test; coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g3 content.ts + banks/generator, i18n strings, possibly template-area-model)
- app (apps/web activity-engine/scenes/AreaModelScene.tsx, scene registry)
- specs (this brief; update spec 049/050 scene list)
