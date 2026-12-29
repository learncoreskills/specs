# Brief: preschool-take-n "Take Exactly" (K.NUM.5, grade p)

Decision: REDESIGN (no NEW rows; K.NUM.5 is the same action as give-n at 5-20; share the `give-pile` scene).

## Current state
- Plugin `preschool-take-n` via createMultipleChoicePlugin; bank `buildTakeNBank` in
  `subjects/mathematics/packages/syllabus-content-p/src/banks/countingSkills.ts:122` (competency P.29).
- 20 items: L1 n 5-8 (2 emoji variants each, distractors n-2/n+2), L2 n 9-14 (n+-1), L3 n 15-20 (n+-1, n+-2/3).
- No `scene`: prompt is text "Take exactly n X from the big pile 🧺. Which group is exactly n?" with no pile shown;
  options are emoji strips (strip(n)). Child reads and counts strips, picks a button; never takes anything.
- Range 5-20 matches K.NUM.5 (n <= 20). Distractor logic (near-n counts) is good but only number-based.

## Objective
Child takes exactly n objects from a larger pile into a basket (count out to 20), stopping at n.

## Target experience
- Reuse the `give-pile` scene proposed in preschool-give-n.md (GivePileScene.tsx); add a `basket` variant
  and a grouping aid. If give-pile is not built yet, build it once with both briefs in mind.
- Scene: pile of n+3..n+8 objects (max 24) laid out scattered (seeded `layoutSeed`); empty basket with a counter.
  Tap an object: it hops into the basket, counter ticks. Tap a basket object to return it. "Done" button >=56px.
  Answer = basket count.
- Ladder: L1 n 5-8, pile n+3, counter shown; L2 n 9-14, objects pre-arranged in rows of 5, counter shown;
  L3 n 15-20, pile larger, running counter hidden (child tracks it), scattered layout.
- Keep >=20 distinct items (n x emoji x pile size x layoutSeed). Vary emoji and basket/tray.
- Fallback: keep current MC form for hosts that do not know the scene type.

## Misconception feedback
- Too few / too many: basket objects lined up in fives beside n target slots ("You took 9, need 12: 3 more").
- Overshoot (counted right but did not stop, took the whole pile): `take.stopAtN`, last number highlighted.
- Recounted by rows of 5 after success to model groups-of-five counting ("5, 10, 12").

## Strings (en + fr, keys only, no baked text)
take.prompt (Take {n}.), take.done, take.undoHint, take.tooFew ({n} needed, {got} taken, {diff} more),
take.tooMany, take.stopAtN, take.correct (That is {n}!), take.recount, take.aria.pile ({count} in the pile),
take.aria.basket ({count} in the basket), take.aria.count. French ~30% longer: one short sentence, icons carry meaning.

## Reduced motion / a11y
- Reduced motion: objects jump to the basket with no hop; counter updates in place.
- Each object a >=48px button with aria-label (item, in pile / in basket); aria-live region announces the count;
  Enter/Space moves an item; Done button labelled with the target number.

## Acceptance
- Item completable with taps plus one confirm; prompt <= 4 words plus the numeral.
- Bank validates (coverage test `P.29` in syllabus-coverage.test.ts updated); n never exceeds 20; seeded answers stable.
- en/fr key parity test passes; scene unit tests (incl. reduced motion, undo, overshoot feedback).

## Repos touched
app (plugin-engine Scene type, web scene + css + tests), subjects/mathematics (countingSkills bank,
syllabus-content-p tests, strings), specs (spec note), blog write-up.
