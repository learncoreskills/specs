# Brief: preschool-enough-for-all (grade P, K.PSR.2 / mathematics.P.70)

Decision: REDESIGN (range and ladder are right; format is a text quiz).

## Current state
- createMultipleChoicePlugin + buildEnoughForAllBank (syllabus-content-p/src/banks/measureMore.ts:316).
- 6 L1 items (up to 4), 6 L2 (up to 6, incl. equal), 8 L3 "how many more" (up to 8): 20 items.
- Child reads a kids emoji row, an item emoji row and a sentence, then taps a text button
  ("Enough: one for each" / "Not enough" / "More than enough") or a number. No doing.
- Distractors: the other two verdicts; for L3 cups, kids, missing+1. No feedback tied to them.
- Prompt embeds baked en/fr sentences; the plurals ("un {emoji}") are grammatically weak in French.
- Coverage of K.PSR.2 (everyday matching, enough cups for each child): FULL on range.
  Siblings (preschool-one-to-one, preschool-compare-groups) cover counting and comparing, not this action.

## Objective
Child matches items to children one-to-one, sees any child left without (or item left over), then
fixes it by adding the missing items.

## Target experience
- Reuse the counters/drag scene plus PickGroupScene; check app/apps/web/src/activity-engine/scenes/ first. Add a "kids + slots" target variant only if no multi-target mode exists.
- L1-L2: row of kid faces; child drags or taps a cup next to each kid. Empty kid wobbles gently ("no cup yet"), leftover cups glow. Then one big tap: Enough / Not enough / Extra (icon buttons).
- L3: after matching, child taps "+" to add the missing cups; count must equal the gap.
- Ladder: <=4 kids, then <=6 incl. equal, then fix the shortage up to 8. Seeded variety: item type (cup, plate, chair), kid and item counts, order.
- Keep the 20 existing pairs as the seed pool, so the range is unchanged.

## Misconception feedback
- Answered "enough" when fewer: the unmatched kid is highlighted and "This child has no cup."
- Answered "not enough" when more: leftover cups are highlighted: "Everyone has one, and there are extras."
- L3 answered with cups or kids total: replay the matching and count the empty kids aloud.

## Strings (en + fr, keys only)
enoughForAll.prompt.match, enoughForAll.prompt.verdict, enoughForAll.prompt.addMissing,
enoughForAll.btn.enough, enoughForAll.btn.notEnough, enoughForAll.btn.extra,
enoughForAll.fb.noItemYet, enoughForAll.fb.extras, enoughForAll.fb.countEmpty (with count),
enoughForAll.fb.well, enoughForAll.item.cup, enoughForAll.item.plate, enoughForAll.item.chair,
enoughForAll.aria.kid (child number, has/has no item), enoughForAll.aria.pile.
Short sentences; French about 30% longer, check button wrapping. No baked text in the scene.

## Reduced motion / a11y
- Wobble and glow fall back to a static outline plus the text hint.
- Drag has a tap-to-select, tap-to-place alternative; targets >= 44px.
- Each kid slot has a screen-reader label ("Child 3 has no cup"); announce the result.

## Acceptance
- No item needs more than one short sentence; the audio prompt covers it.
- 20 seeded items preserved or exceeded; the L1-L3 ladder works; the syllabus-coverage test for P.70 (tests/syllabus-coverage.test.ts:51, :314) is updated for the new item shape and passes.
- en and fr keys present.

## Repos touched
- app (scene variant, i18n), subjects/mathematics (bank + plugin + test), specs (notes).
