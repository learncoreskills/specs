# Brief: preschool-holds-more (grade P, PK.MEA.2)

Decision: REDESIGN (capacity pick becomes a pour-and-see scene). No NEW rows.

## Current state
- Plugin `preschool-holds-more` = createMultipleChoicePlugin, bank `buildHoldsMoreBank` in
  `subjects/mathematics/packages/syllabus-content-p/src/banks/measurement.ts` (line 80).
- Items: 8 vessel emoji (spoon..pool) ranked by capacity; pairs only 2+ ranks apart.
  L1 gap 4-7, L2 gap 3, L3 gap 2; asks MORE / LESS water, deduped (about 40-50 items, order swapped by index).
- Child reads "Which can hold MORE water?" under two emoji and taps one of two text-emoji buttons.
  No scene, no teaching feedback, 50% guess rate, emoji sizes do not show real relative size.
- Competency `math.measurement.preschool-direct-comparison` = PK.MEA.2 (length, height, weight). Capacity is
  not in the row text; siblings cover length (longer-or-shorter) and weight (heavy-or-light). Row is covered
  at plugin-set level; this activity is a capacity extension.

## Objective
Child judges which container holds more by watching/doing a fill: pour water from the small one into the big one.

## Target experience
- Reuse `PickGroupScene` (pick one of two) with two drawn vessels at true relative scale, not emoji.
  Optional small extension: a "pour test" that animates after the pick showing the full small vessel
  emptying into the big one (fits / overflows).
- Interaction: tap one vessel (target >= 44px, ideally >= 96px). Prompt is one short line plus audio.
- Ladder: L1 spoon/cup vs bath/pool (gap 4+); L2 gap 3; L3 gap 2 and same-height-different-width pairs
  (tall thin vs short wide) as the conservation trap, after L2 introduces them.
- Variants: MORE and LESS alternate; vessel positions swap; seed picks distinct pairs (>= 30 unique).
- Keep the 8-vessel ranking but drop the dedupe-only variety; add the width/height pairs.

## Misconception feedback
- Taller means holds more: after a wrong pick on a tall-thin vs wide pair, pour animation shows the wide one holds more.
- Wrong pick generally: replay pour from picked into other (overflow) with "Look, it spills!"; then the correct one highlights.
- LESS question: feedback restates "less = smaller amount" with the same pour.

## String keys (en + fr, no baked text; fr ~30% longer)
holdsMore.prompt.more, holdsMore.prompt.less, holdsMore.fb.correct, holdsMore.fb.spills,
holdsMore.fb.tallTrap, holdsMore.fb.lessHint, holdsMore.vessel.<spoon|cup|jug|glass|teapot|bucket|bath|pool> (aria labels),
holdsMore.pour.aria.

## Reduced motion / a11y
- Reduced motion: replace pour animation with a static before/after (fill-level bars) and text.
- Each vessel has an aria label (name and size word); prompt is read aloud; no colour-only cues.

## Acceptance
- Child answers by tapping drawn vessels; no reading needed to play with audio on.
- Bank >= 30 distinct seeded items across 3 levels; both MORE/LESS at each level; pairs never ambiguous.
- Wrong answers trigger the pour feedback; en and fr keys complete and tests pass for both.
- Validate with `scripts/validate.ps1 -Repo all`.

## Repos touched
- mathematics (syllabus-content-p bank, plugin wiring, strings), app (PickGroupScene variant / pour visual), specs (status row).
