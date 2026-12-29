# Brief: syllabus-g2-doubles-halves-to-50

Decision: REDESIGN. Grade 2. Ref: G2.MM.3 (frameworkSkillId mathematics.G2.23); related G1.MD.3, G2.NUM.6, G4.MM.3.
Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:281 (createNumericAnswerPlugin).

## Current state
- Numeric-answer template with a hard-coded bank of 2 items: g1 "Double 14" (=28), g2 "Half of 46" (=23).
- Grade 2 has ONE item, so every 10-question session is the identical question. No seeded variety.
- Presentation is `equation` kind with the English prompt (en prompt used, no scene). Text-read-and-type.
- No distractors, no misconception feedback, no visual, no ladder.
- Range: doubles to 50 and halves to 100 are not generated; only 14 and 46 appear.

## Objective
Child doubles any number to 50 and halves any even number to 100 mentally, with a visual model that shows why.

## Target experience
- Reuse existing scenes first: CountersScene (two mirrored groups for doubling; split a group into two equal rows for halving) with tens-and-ones chunks, and PickGroupScene as the answer step.
- Interaction: doubling, child drags/taps counters or tens-sticks to fill a mirror box, then types or picks the total. Halving, child taps to share a tens/ones pile into two equal boxes, then answers one box.
- Generated, seeded (no static bank): doubles n in 6..50, halves even n in 12..100.
- Ladder (per session of 10): 1) doubles to 10 and halves to 20 warm-up; 2) doubles of multiples of 10 and halves of tens (40, 80); 3) doubles 11..25 and halves of 24..60; 4) doubles 26..50 with a regroup (38 -> 76) and halves 62..100 with a regroup (84 -> 42).
- Distinct seeded items: at least 30 distinct items; no repeat within a session.
- Remove the g1 item from the g2 pack (or map to G1 pack).

## Misconception feedback (distractors)
- Tens-only double: 38 -> 66 (forgot to carry the ones); feedback "Double the ones too: 8 + 8 = 16".
- Half as a third or off by ten: 46 -> 26 (halved only the ones) or 32; feedback shows tens 40 -> 20 and ones 6 -> 3.
- Added instead of doubled: 14 -> 15; halved confused with subtract 2: 46 -> 44.
- Feedback animation shows the split into tens and ones then recombines.

## Strings (en + fr, keys, no baked text)
activity.doublesHalves.prompt.double, .prompt.half, .hint.tens, .hint.ones, .hint.carry, .feedback.correct, .feedback.forgotOnes, .feedback.halfedOnesOnly, .feedback.addedInstead, .a11y.mirrorBox, .a11y.shareBox, .a11y.counterGroup, .button.check, .button.share. Prompts max about 6 words; French is longer, so prompts must fit two lines at 44px+ targets.

## Reduced motion / a11y
- Sharing and mirror animations replaced by instant placement and a static highlight when prefers-reduced-motion.
- Each box and counter group has an aria-label with the count (e.g. "left box: 3 tens, 2 ones"); the result is announced via live region.
- Targets at least 44px; keyboard alternative to drag (tap/Enter to add or share).

## Acceptance
- Seeded generator covers the full range (doubles to 50, halves to 100) and four ladder levels; 30+ distinct items; deterministic by seed.
- Every wrong distractor above maps to specific feedback; both locales verified; no hard-coded English in toPresentation.
- Scene shown, no text-only question; unit tests for generator, validation and mastery signals; coverage gate passes.

## Repos touched
subjects/mathematics (syllabus-content-g2, possibly template-numeric-answer or a new doubling-halving template), app (activity-engine scene config, i18n en/fr), specs (this brief).
