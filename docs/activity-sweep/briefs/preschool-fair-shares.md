# Brief: preschool-fair-shares (grade P, K.MD.1 / mathematics.P.48)

Decision: REDESIGN (content range is right; format is a text quiz).

## Current state
- createMultipleChoicePlugin + buildFairSharesBank (syllabus-content-p/src/banks/numberFacts.ts:337).
- 6 L1 items (2 kids, 2/4/6 things), 6 L2 (2-3 kids, up to 10), 9 L3 "is this fair?" (word choices).
- Child reads an emoji row plus a sentence and taps a number or a Fair/Not fair button. No doing.
- Distractors: total (n), kids count, answer+1. Reasonable, but no feedback is tied to them.
- Coverage of K.MD.1 ("share a set fairly between 2 or 3 and notice unequal shares"): FULL.

## Objective
Child physically deals items to children, then judges a ready-made share as fair or not.

## Target experience
- Reuse CountersScene (drag/tap counters) plus PickGroupScene; add a "plates" target variant (2-3 child plates) if CountersScene has no multi-target mode. Check the engine before adding a scene type.
- L1: tap/drag each item onto a plate, one at a time; the item count drops. Done when the pile is empty, then auto-check that the plates are equal.
- L2: same with 3 plates and up to 10 items (include remainders-free sets only).
- L3: scene shows plates with unequal piles; child taps "move one" from the big pile to a small one until fair, or taps the unfair plate (keep the Fair / Not fair buttons as a fallback with icons).
- Ladder: 2 plates <=6 items, then 2-3 plates <=10, then judge or repair a share. Seeded variety: object type, counts, plate order.
- Keep the 21 existing items as the seed pool, so the range is unchanged.

## Misconception feedback
- All items piled on one plate: "Everyone needs some. Try giving one to each child."
- Unequal piles: highlight the plate with extra items and the plate with fewer, and say "This plate has more. Move one."
- Answered with the total (n): replay the dealing animation and count each plate aloud.

## Strings (en + fr, keys only)
fairShares.prompt.deal2, fairShares.prompt.deal3, fairShares.prompt.judge, fairShares.prompt.repair,
fairShares.btn.fair, fairShares.btn.notFair, fairShares.fb.everyoneNeeds, fairShares.fb.moreHere,
fairShares.fb.moveOne, fairShares.fb.eachGets (with count), fairShares.aria.plate (with child number and count),
fairShares.aria.pile. Short sentences only. French is about 30% longer, so verify the layout.

## Reduced motion / a11y
- Dealing animation falls back to an instant move plus a highlight.
- Drag has a tap-to-select, tap-to-place alternative; targets are at least 44px.
- Each plate has a screen-reader label "Child 2 has 3 cookies". Announce the result.

## Acceptance
- No item requires reading more than one short sentence; the audio prompt covers it.
- 21 seeded items preserved or exceeded; the L1-L3 ladder works; syllabus-coverage test for P.48 still passes (update its prompt-parsing test).
- en and fr keys are present and no text is baked into the scene.

## Repos touched
- app (scene or plates variant, i18n), subjects/mathematics (bank + plugin), specs (test notes).
