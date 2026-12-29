# Brief: preschool-sort-and-count (grade p, K.DAT.1 = mathematics.P.67)

Decision: REDESIGN (text+emoji quiz -> drag-to-sort manipulation)

## Current state
- createMultipleChoicePlugin, bank `buildSortAndCountBank` in syllabus-content-p/src/banks/dataLanguage.ts (~281).
- 18 items, 3 levels: L1 two fruits scattered as emoji text, "How many X?" (counts 1-4, 6 fixed pairs);
  L2 three kinds, count one kind (<=4); L3 pick the emoji row ordered MOST to FEWEST.
- Child reads a text prompt over an emoji blob and taps a number. Never sorts. No scene, no teaching feedback.
- Distractors: total, count+1, other group's count, count-1 (partly misconception based).
- Sibling preschool-picture-graph covers K.DAT.2 only; nothing else sorts physically.

## Coverage
K.DAT.1 "sorts into categories, counts each, orders categories by count": sort = uncovered, count each = covered
(one group per item), order = partial (L3 picks a row, not builds it). Verdict THIN. UX: flat.

## Objective
Child physically sorts a mixed pile into labelled bins, counts each bin, then orders bins by count.

## Target experience
- Scene: extend existing PickGroupScene/CountersScene family with a SortBinsScene (new scene type only if neither fits).
  Mixed pile of 4-9 objects (fruit, then colour/size attribute); child drags/taps-to-send each into its bin.
  Wrong-bin drops bounce back with a spoken hint ("Apples go with apples").
- Step 2: count tags appear on each bin as child taps items (one-to-one highlight); child picks the numeral.
- Step 3 (L3): drag bins into order MOST to FEWEST; taps targets >=44px (aim 64px for PK).
- Ladder: L1 2 kinds, <=5 items, single attribute (shape/colour); L2 3 kinds, <=9; L3 order bins by count;
  L4 (optional) which has more / how many more. Seeded layouts, >=24 distinct items, no repeated pile within a session.
- Touch-once: tap item then tap bin as alternative to drag.

## Misconception feedback
- Counts total instead of one group: re-highlight only that bin and recount.
- Counts a group twice / skips: item lights up as counted, pointer ring.
- Orders by emoji size or first seen not by count: show bars of equal tiles aligned.
- Reverses order (fewest first): show MOST label arrow.

## String keys (en + fr, no baked text; fr ~30% longer)
sortcount.prompt.sort, sortcount.prompt.count, sortcount.prompt.order, sortcount.bin.label (attribute-parametrised),
sortcount.hint.wrongBin, sortcount.hint.recount, sortcount.hint.mostFirst, sortcount.fb.correct, sortcount.fb.tryAgain,
sortcount.aria.item, sortcount.aria.bin, sortcount.aria.countTag, sortcount.aria.orderSlot. Prompts <=6 words, with audio.

## Reduced motion / a11y
- Replace bounce/fly animations with instant snap plus colour outline; no required motion.
- Each item and bin has aria-label (kind, bin name, count); keyboard: Enter picks up, arrows/Enter place.
- Do not rely on colour alone: bins also carry shape icon.

## Acceptance
- Child completes sort, count, order with no reading beyond short audio-backed prompts.
- Items cover three levels; en/fr key parity test passes; touch targets >=44px; reduced-motion test.
- Competency id and P.67 coverage test mapping unchanged.

## Repos touched
subjects/mathematics (syllabus-content-p bank/plugin + strings), app (activity-engine scene + tests), specs (sweep table).
