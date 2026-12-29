# Brief: preschool-pairs (grade P, K.ALG.3 via mathematics.P.51)

Decision: REDESIGN. No NEW rows.

## Current state
- Bank: `syllabus-content-p/src/banks/numberFacts.ts` `buildPairsBank`. Template: multiple choice.
- Range: 2-10. L1 n=2-5, L2 n=6-10, L3 "which number makes pairs" (even 2-10 vs odd distractors).
- Items: 18 yes/no (9 sizes x 2 emoji) plus 6 L3 items. Only about 9 distinct facts, so variety is thin.
- Emoji are pre-grouped in pairs by `pairsView`, so the child never makes the pairs. The answer is visible
  in the picture. Child reads "Can you make pairs with none left over?" and taps Yes or No.
- No sibling covers this row. The row is covered in range (sees which numbers up to 10 pair up), but the cognitive action is missing.
- Coverage: PARTIAL (understanding of "none left over" is not exercised by doing).

## Objective
The child pairs objects up by hand (socks, mittens, shoes) and sees whether one is left over. Then they predict which
numbers always pair up.

## Target experience
- Reuse `CountersScene` (pair mode). Loose items sit on a table. Dropping two together makes a pair (touch once: tap
  one item, then another, or drag).
- L1: n=2-5. The child pairs everything up. A leftover item wobbles gently and the child answers "None left" or "One left" with two big icon buttons.
- L2: n=6-10, same action, and a partner animal picture ("each sock needs a friend").
- L3: pick the bag/number that pairs with none left (`PickGroupScene`, groups shown unpaired, the child can tap to try pairing first).
- L4 (EXTEND, same skill, optional): predict first, then pair to check.
- Seeds vary n, emoji set, arrangement (scattered vs row) and the odd distractor. Target at least 12 distinct n/layout/emoji combos per level.

## Misconception feedback
- Child says "none left" for an odd n: replay pairing, highlight the lone item, say "This one has no friend."
- Child says "one left" for an even n: replay with the pairs glowing, say "Every one has a friend."
- Child picks an odd number at L3 after a pairing try: show the leftover item.
- Child pairs mismatched items (if emoji differ): accept, since any two form a pair.

## Strings (en + fr, keys only; French about 30% longer)
pairs.prompt.makePairs, .noneOrOne, .pickPairable, .btn.noneLeft, .btn.oneLeft, .fb.lonely, .fb.allPaired, .fb.correct,
.fb.tryPairing, .a11y.scene, .a11y.itemPaired, .a11y.leftover. Spoken: "{n} make {p} pairs, none left" / "one left over".
No baked text in images.

## Reduced motion and a11y
- With reduced motion, pairs snap with no flight and the leftover shows a static outline instead of a wobble.
- Tap-tap alternative to drag. Targets at least 44px (items and answer buttons).
- Scene aria-label announces "7 socks, 3 pairs, 1 left". TTS reads prompts.

## Acceptance
- Every level is done by pairing or tapping, without reading.
- At least 12 distinct seeded items per level, with the L3 distractor odd.
- en and fr keys complete.
- Feedback for both misconceptions is tested.
- `syllabus-coverage.test.ts` P.51 entry updated.
- Validate script reports ALL PASS.

## Repos touched
- `subjects/mathematics` (syllabus-content-p bank, plugin, tests)
- `app` (pair mode in `CountersScene`, if missing)
- `specs` (the sweep table)
