# Brief: preschool-count-backward "Countdown" (K.NUM.3, mathematics.P.27)

Decision: REDESIGN (text quiz -> rocket countdown scene). No NEW rows.

## Current state
- Multiple choice, bank `buildCountBackwardBank` in syllabus-content-p/src/banks/countingSkills.ts.
- ~17 items: L1 from 10 (shows 2-4 numbers, icons rocket/balloon), L2 from 10 (shows 5-10), L3 from 20 (shows 3-8). Ends at 0.
- Prompt is text "Countdown: 10 9 8 / What comes next?" plus 3 number buttons. Distractors: next+1 (repeat) and next-1 (skip).
- No scene, no audio, no teaching feedback; child reads digits and picks. Rated flat. Note: L2 shownCount 10 yields answer 0 only, L1 balloon items near-duplicate rocket items.
- Reference K.NUM.3 "backward from 10, then from 20": range covered, action (saying numbers backward) not. No sibling covers it (P.25 count-to-thirty is forward).

## Objective
Child counts down aloud-by-touch: taps each step of a countdown in reverse order and launches the rocket at 0.

## Target experience
- Reuse CountPathScene (or NumberLineScene) with a vertical launch-pad / stones counting down. No new scene type.
- Interaction: stones show start numbers; child taps the next stone(s) in descending order (1-3 taps), each tap speaks the number (TTS en/fr); reaching 0 fires rocket. Optionally pick-the-next fallback for L1.
- Ladder: L1 from 5-10, 1 missing stone; L2 from 10, 2-3 missing, crossing teen to single digits; L3 from 20 (also start 11-19 to avoid only 20), cross 10 (11 -> 10, 20 -> 19).
- Variants: seed start number and theme (rocket, balloons popping, lift floors); >=8 distinct items per level; drop duplicate icon items.
- Distractors: forward number (+1 direction confusion), repeat of last, skip (-2), 10 -> 19 / teens slip (13 vs 31 reversal), 0 vs 1 end confusion.

## Misconception feedback
- Went up instead of down: "Countdown goes down. After 7 comes 6." rocket stone glows, replay 8 7 6.
- Skipped a number: highlight skipped stone and say it.
- Repeated number: "We said 7 already. Take one step down."
- Teen slip (20 -> 18 or 10 -> 19): replay "twenty, nineteen, eighteen" with glow.
- Stops at 1: "One more! Blast off at zero."

## Strings (en + fr, keys not baked text)
- count.back.prompt.next, count.back.prompt.launch (<=5 words)
- count.back.feedback.up, .repeat, .skip, .teenSlip, .stopAtOne, .correct, .liftoff
- count.back.aria.stone (number, state), count.back.aria.path, count.back.replay
- Number words 0-20 en and fr for TTS; fr ~30% longer.

## Reduced motion / a11y
- Rocket launch and hops replaced by instant glow plus border/icon change (not colour only).
- Stones >=44px (56px); keyboard focusable, Enter taps next stone; aria-live announces number spoken.
- Text-free instruction with audio replay button.

## Acceptance
- No prompt longer than one short line; child taps stones in descending order.
- Bank keeps ranges (from 10, from 20, ends at 0) with unique seeded items per level.
- Each misconception distractor has en and fr teaching feedback.
- Reduced motion verified; bank and scene-mapping tests; coverage gate passes (syllabus-coverage.test.ts P.27 still maps).

## Repos touched
- subjects/mathematics (bank + plugin config), app (scene config, strings, TTS number words), specs (this brief).
