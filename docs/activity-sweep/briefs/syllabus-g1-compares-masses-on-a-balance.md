# Brief: syllabus-g1-compares-masses-on-a-balance

Decision: REDESIGN (G1.MEA.3, K.MEA.2/K.MEA.3 partly). Verdict PARTIAL.

## Current state
- createMultipleChoicePlugin, content.ts:3152; static bank of ~7 text items (grades 1-2), 3 options, correctIndex always 0.
- Child reads a sentence describing a balance and picks a word. No picture, no manipulation, answer is always the first option (guessable).
- Covers heavier/lighter/balances vocabulary. Does NOT cover "measures with uniform non-standard units" (only 2 G2 items state "balances 8 cubes").
- No existing balance scene in app/apps/web/src/activity-engine/scenes/ (Counters, PickGroup, TenFrame, NumberLine, CountPath).

## Objective
Child sees a pan balance that tilts, and acts: compares objects, predicts tilt, and measures an object by adding unit cubes until it levels.

## Target experience
- New scene type `BalanceScene` (reuse CountersScene drag/tap mechanics and token styling). SVG beam that tilts with CSS transform.
- Level 1 (heavier/lighter): two objects on pans, beam tilted; tap the heavier object. Variant: tap the side that will go down BEFORE release, then beam animates to confirm.
- Level 2 (balances): pans fixed; tap/drag cubes onto one pan until beam levels; child sees level = same.
- Level 3 (non-standard unit): object on left, drag unit cubes (1-10) to right until level; answer = cube count. Level 4: compare two objects measured in cubes (e.g. shoe 8, cup 5) which is heavier.
- Seeded variety: object pair from ~12 illustrated items with fixed relative mass class (feather/brick, book/pencil...), cube counts 1-10, random left/right.
- Ladder: big mass gap -> small gap -> equal -> cube counting.
- 3 choices never fixed at index 0; randomize.

## Misconception feedback
- "Bigger is heavier": use a large light item (balloon, pillow) vs small heavy one (stone); feedback shows tilt and says the lighter side goes up.
- Reversing tilt: highlight the side that goes down = heavier.
- Level means equal, not "nothing on it": feedback re-levels animation.
- Counting off by one cubes: show cubes counted one by one.

## Strings (en + fr, keys only, short text)
balance.prompt.heavier, balance.prompt.lighter, balance.prompt.predict, balance.prompt.level, balance.prompt.cubes, balance.prompt.compareCubes, balance.feedback.down.heavier, balance.feedback.up.lighter, balance.feedback.level.same, balance.feedback.bigNotHeavy, balance.feedback.countCubes, balance.obj.{feather,brick,book,pencil,shoe,cup,apple,pear,balloon,stone,...} (all with en+fr names), balance.aria.scene (parameterised: "left pan holds {a}, right pan holds {b}, beam tilts {dir}"), balance.aria.cubeCount.

## Reduced motion / a11y
- prefers-reduced-motion: beam jumps to final angle, no wobble; state also shown by icon arrows (down arrow on heavier pan).
- Targets >=44px; cubes tap-to-add alternative to drag; aria-live announces tilt; aria label for each pan.
- Spoken prompts via existing TTS keys.

## Acceptance
- No prompt over ~8 words in G1 text; every string has en and fr.
- Seeded generator yields >=30 distinct items; answer position randomized.
- Unit tests for generator (tilt direction from masses, cube count equals mass) and scene render with reduced motion.
- Covers heavier/lighter/balances and non-standard unit measuring.

## Repos touched
app (BalanceScene, engine registration, i18n), subjects/mathematics (syllabus-content-g1 plugin + generator), specs (spec note).
