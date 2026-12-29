# Brief: preschool-give-n "Give Me Some" (PK.NUM.4, grade p)

Decision: REDESIGN (no NEW rows; PK.NUM.4 has no uncovered sibling; K.NUM.5 take-n is the same action at 5-20).

## Current state
- Plugin `preschool-give-n` via createMultipleChoicePlugin; bank `buildGiveNBank` in
  `subjects/mathematics/packages/syllabus-content-p/src/banks/countingSkills.ts:89`.
- 18 items (L1 n1-3 distractors n+2/n+3; L2 n3-4 off-by-one; L3 n3-5 off-by-one plus n+2).
- No `scene`: the prompt is a text strip of emoji plus "Give me exactly n. Which group is exactly n?";
  options are emoji strips. Child reads and picks a button; never gives anything. Range 1-5 is right.
- Pile shown in the prompt is n+3 objects, strictly decorative.

## Objective
Child hands over exactly n objects from a pile (the real PK.NUM.4 action: count out a quantity, up to 5).

## Target experience
- New answering scene type `give-pile` (add to plugin-engine `Scene`, renderer in
  `app/apps/web/src/activity-engine/scenes/GivePileScene.tsx`); reuse `scene-item`/tray CSS and
  `useReducedMotion`. Fallback: keep the current MC text form for apps that do not know the type.
- Scene: a friendly character (bear/bunny) with an empty plate, a pile of `pile` objects (n+3..n+5, max 10).
  Tap an object: it hops to the plate and is counted aloud/visibly (1, 2, 3). Tap a plate object to return it.
  Big "Here you go" button (>=56px) submits; answer = plate count.
- Ladder: L1 n 1-3, pile 5-6, no confirm until at least one given; L2 n 3-4, pile 6-8, count shown;
  L3 n 4-5, pile 8-10, running count hidden (child tracks it). Seeded layout via `layoutSeed`; vary emoji and character.
- Keep item count >=18 distinct (n x emoji x pile x layoutSeed).

## Misconception feedback
- Gave too few / too many: character shows the plate objects lined up beside the n requested slots
  ("Bear wanted 4, you gave 3: one more!"), never just "wrong".
- Gave the whole pile (said last number but did not stop): feedback `giveStop`.
- Cardinality: after success, recount plate aloud, last number highlighted ("4 means 4 in all").

## Strings (en + fr, all keys, no baked text)
give.prompt (Give {name} {n}.), give.hereYouGo, give.undoHint, give.tooFew ({n} wanted, {got} given: {diff} more),
give.tooMany, give.stopAtN, give.correct (That is {n}!), give.recount, give.charBear, give.charBunny,
give.aria.pile ({count} items in the pile), give.aria.plate ({count} on the plate), give.aria.count.
French ~30% longer: keep one short sentence, icons carry meaning.

## Reduced motion / a11y
- Reduced motion: objects jump to plate with no hop/bounce; count number appears in place.
- Each object a >=48px button with aria-label (item name, in pile / on plate); aria-live region announces count;
  keyboard: Enter/Space moves item; submit button labelled with the target number.

## Acceptance
- Child can complete an item using only taps on objects plus one confirm; no reading beyond <=6 words.
- Bank still validates (coverage test `P.3` in syllabus-coverage.test.ts updated), n never exceeds 5, answers seeded stable.
- en/fr key parity test passes; ActivityStage and scene unit tests added (incl. reduced motion).

## Repos touched
app (plugin-engine Scene type, web scene + css + tests), subjects/mathematics (countingSkills bank,
syllabus-content-p tests, strings), specs (spec note), blog write-up.
