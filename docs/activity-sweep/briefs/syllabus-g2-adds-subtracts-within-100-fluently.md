# syllabus-g2-adds-subtracts-within-100-fluently (G2, refs G2.AS.2; sibling G2.AS.3, G2.AS.4, G2.AS.6)

Decision: REDESIGN

## Current state
- Plugin built with `createNumericAnswerPlugin` (template-numeric-answer), `syllabus-content-g2/src/content.ts:994`.
- Bank is 6 fixed items: 3 at grade 1 and 3 at grade 2 (34+25, 78-23, 40+37; 47+38, 91-36, 56+29). No generator.
- A seed picks 1 of 3 items per grade, so a 10-question session repeats heavily.
- Presentation is the bare equation text `"a + b = ?"` with a typed number. The same string is stored for en and fr.
- No distractors, no misconception feedback, no scene, and no strategy teaching.
- Only 2 of the 6 items subtract and regroup. The grade-2 range stops at 91.

## Objective
The child adds and subtracts within 100 by splitting numbers by place value (tens then ones), with and without bridging a ten.

## Target experience
- Reuse `NumberLineScene` (open number line) with tens and ones jumps. Optionally add `CountersScene` with tens rods and ones cubes.
- The child drags or taps jumps: for 47+38, +30 lands on 77, then +8 lands on 85. The final number is chosen from big tap targets (>=44px) or a number pad.
- Ladder, generated from the seed (not a fixed bank):
  1. No regrouping: 34+25, 78-23.
  2. Tens plus a ones bridge: 47+38.
  3. Subtract with a borrow: 91-36.
  4. Missing addend: 36+?=91.
  5. Mixed set. Check a subtraction by addition.
- Range 10..100. Grade 1 is not needed (G1 is within 20) or maps to easy no-regroup items only.
- At least 20 distinct seeded items per level.
- Distractors:
  - ones-digit swap (91-36 giving 65, from 6-1 reversed)
  - forgot the carry (47+38 giving 75)
  - added the tens only
  - off by 10
- Feedback names the slip: "Did the 10 from 7+8 get added? 7+8 = 15."

## Misconception feedback
- Forgot carry: show the ones making a ten and the ten hopping into the tens column.
- Smaller-from-larger: replay the borrow, break one ten into 10 ones.
- Correct answers replay the jumps in 1 line.

## Strings (en + fr, keys only, no baked text)
- `g2.as100.prompt.add` / `.sub` / `.missing`
- `g2.as100.hint.splitTens`
- `g2.as100.hint.bridgeTen`
- `g2.as100.fb.forgotCarry`
- `g2.as100.fb.noBorrow`
- `g2.as100.fb.offByTen`
- `g2.as100.fb.correct`
- `g2.as100.sr.jumps` (screen-reader summary of the jumps so far)
- French runs ~30% longer; keep each string <=8 words for G2.

## Reduced motion and a11y
- Jumps appear without animation under `prefers-reduced-motion`, with the arc drawn static and the landing number highlighted.
- Each jump button has an aria-label ("add 30, now 77").
- Targets >=44px. Colour is not the only cue (tens vs ones use shapes and labels).

## Acceptance
- Seeded determinism test. >=20 distinct items per level.
- Distractor set contains the 3 misconception answers, none equal to the correct value.
- Both locales complete; no hard-coded prompt text.
- Mastery signal is unchanged (same competency id).
- `validate.ps1` passes.

## Repos touched
- `subjects/mathematics` (template or a new generator for this plugin, syllabus-content-g2 content.ts)
- `app` (scene wiring only if a tens/ones jump mode is added to NumberLineScene)
- `specs` (spec note)
