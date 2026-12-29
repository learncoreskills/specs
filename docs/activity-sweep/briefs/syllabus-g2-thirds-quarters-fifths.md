# Brief: syllabus-g2-thirds-quarters-fifths (G2)

Decision: REDESIGN. Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:301.

## Current state
- createMultipleChoicePlugin with a static bank of 2 items (one G1, one G2); no generation, no seeds.
- G1 item: "A cake is cut into 3 equal pieces. What is one piece called?" (third/quarter/fifth, text only).
- G2 item: "Which fraction is the same amount as 2/4?" (1/2, 1/3, 1/5, text only).
- No visual, so the child reads and picks a button. Repeats after 2 questions.
- Competency math.fractions.thirds-quarters-fifths = mathematics.G2.29 (frameworkSkillId). Name says "fifths", but no G2 reference row covers fifths.
- Reference rows: G2.FR.1 (equal shares, halves/thirds/quarters) is partial. G2.FR.4 (2/4 = 1/2) is partial, one item. G2.FR.5 (count in halves and quarters) is uncovered.
- G2.FR.2 (notation) and G2.FR.3 (fraction of a quantity) belong to siblings: reads-writes-fractions-and-matches-pictures and finds-fraction-of-a-quantity.

## Objective
The child splits and recognises equal shares in 2, 3 and 4 parts, and sees 2/4 = 1/2. Fifths appear only as a distractor or an optional stretch.

## Target experience
- Reuse an existing scene type first (PickGroupScene or CountersScene). If neither fits, add one new "ShareScene" in the activity-engine/scenes folder.
- Level 1: a whole shape (circle, rectangle) with cut lines. The child taps the shape that is cut into equal parts (halves, thirds or quarters). Unequal splits are distractors.
- Level 2: the child drags or taps cut lines to split the shape into 2, 3 or 4 equal shares. The shares are shaded and named with a short label.
- Level 3: a shape divided into quarters. The child taps 2 quarters, and the matching half is overlaid to show 2/4 = 1/2.
- Level 4 (G2.FR.5): a number line or strip where the child taps to count by halves and quarters (1/4, 1/2, 3/4, 1, 1 1/4).
- Variety: seeded generation across shape (circle, rectangle, bar), fraction (2, 3 or 4 parts) and cut layout. Do not store fixed items.
- Wording stays tiny for G2: a few words plus the picture.

## Misconception feedback
- Unequal pieces: overlay the pieces to show different sizes ("These pieces are not the same size").
- "More parts = bigger pieces": show 1/3 next to 1/4 on the same whole.
- "2/4 is not 1/2": animate two quarters merging into a half.
- A third read as 1/2, or 3 parts read as "3rds of anything": highlight the number of equal parts.

## String keys (en + fr required, short; French about 30% longer)
- fractions.shares.prompt.pickEqual, .prompt.cutInto, .prompt.tapQuarters, .prompt.countBy
- fractions.shares.name.half / third / quarter (plural variants too)
- fractions.shares.hint.equalSize, .hint.moreParts, .hint.twoQuartersHalf
- fractions.shares.feedback.correct, .feedback.tryAgain
- fractions.shares.aria.shape, .aria.part (for example "Part 2 of 4")
- Remove baked text from bank prompts.

## Reduced-motion / a11y
- Without animation, merging and overlay show the end state (static outline plus label).
- Targets are at least 44px. Every part is a button with an aria-label ("Part 2 of 4, shaded").
- Never use colour alone to mark a part. Add a pattern or outline.

## Acceptance
- At least 4 levels and at least 20 distinct seeded items per level, with no immediate repeat.
- Covers G2.FR.1, FR.4 and FR.5. Fifths removed from the G2 range, or limited to a distractor or stretch that is explicitly labelled.
- Competency description/name updated (fifths is not G2 reference content).
- Tests and en/fr string parity pass (scripts/validate.ps1).

## Repos touched
- subjects/mathematics (bank, template, competency strings)
- app (scene, if new)
- specs (spec note)
