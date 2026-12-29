# Brief: preschool-order-objects ("Line Them Up", grade P, K.MEA.3 / mathematics.P.54)

Decision: REDESIGN

## Current state
- Plugin `createMultipleChoicePlugin` in syllabus-content-p/src/content.ts:661; bank `buildOrderObjectsBank` in src/banks/measureMore.ts:198.
- 32 items after dedupe (L1 3 objects x6 combos, L2 4 x4, L3 5 x6; each x length/weight, asc/desc alternating).
- Items are a scrambled row of emoji (ORDER_LENGTHS: ant, pencil, chair, bus, train, road; ORDER_WEIGHTS: feather..ship) plus
  the text "Which row goes from SHORTEST to LONGEST?" and 4 emoji-row buttons. Distractors: reverse, swap first two, swap last two.
- Emoji all render at the same size, so "length" is knowledge of the object, not something seen. Child reads text and picks a row.
- No scene, no teaching feedback, no a11y label beyond text. Text too long for PK-K.

## Coverage
- K.MEA.3 covered in range (3-5 objects, length and weight); PK.MEA.3 (seriation of 3) partly shared. Siblings: preschool-measuring-tools (K.MEA.2), preschool-what-to-measure (K.MEA.1).
- Gap is the cognitive action (seriating by perceived size), not the range. Verdict PARTIAL/FULL on range, flat on UX.

## Objective
Child physically orders 3-5 objects by length or weight by dragging/tapping into slots, seeing real size.

## Target experience
- New scene type `SeriationScene` (check engine scenes first: only counters/number-line/ten-frame/pick-group/count-path exist, none fits).
- Length: sticks/ribbons drawn at true proportional lengths, left-aligned start line shown. Weight: objects on a balance
  (tap two to see tilt) with animal emoji sized by weight class and a visible scale tilt on tap.
- Interaction touch-once: tap an object, it flies to the next empty slot (left to right); tap a placed one to return it. Check button auto-fires when all slots filled.
- Ladder: L1 3 objects with big length gaps; L2 4 objects; L3 5 objects with closer gaps. Direction (short-to-long / long-to-short) is shown by an arrow + icons, not text.
- Variants: seeded lengths (random ints within spacing rules) and object skins (sticks, snakes, pencils, ribbons) so items differ; weight variant L2+.

## Misconception feedback
- Reversed order: replay arrow animation "start at the shortest" with the first slot highlighted.
- Neighbour swap: highlight the two swapped items and overlay them side by side to compare.
- Ordering by emoji familiarity or by place in row: wrong slot item shakes (not under reduced-motion) and outline pulses.

## String keys (en + fr, no baked text)
order.prompt.short_to_long, order.prompt.long_to_short, order.prompt.light_to_heavy, order.prompt.heavy_to_light,
order.hint.start_shortest, order.hint.start_longest, order.hint.compare_two, order.feedback.correct, order.feedback.reversed,
order.feedback.swap, order.slot.aria (slot {n} of {total}), order.item.aria ({name}, {size}), order.check.aria. FR ~30% longer; max 6 words per prompt.

## Reduced motion / a11y
- Replace flying and shaking with instant placement and a static outline; keep tilt as 2 static states.
- Targets >=48px, slots >=56px; keyboard: arrow keys move focus, Enter places; aria-live announces placement and result.
- Audio prompt reads the direction key in both languages.

## Acceptance
- Items seeded, >=30 distinct per level; spacing rules guarantee unambiguous order.
- Same competency id mathematics.P.54, three levels, existing mastery hooks unchanged.
- Unit tests for generator ordering and spacing, en/fr key parity test, a11y test, coverage gate green.

## Repos touched
- app (scene + engine registration), subjects/mathematics (bank to scene data, strings), specs (spec + this brief).
