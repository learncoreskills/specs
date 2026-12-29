# Brief: preschool-count-to-thirty (K.NUM.1, mathematics.P.25)

Decision: REDESIGN (text quiz -> touch-once scene). No NEW rows.

## Current state
- Multiple choice, bank `buildCountToThirtyBank` in syllabus-content-p/src/banks/countingSkills.ts.
- ~23 items: L1 next number after 12-18, L2 after 22-29 (max 30), L3 by tens 30-90 (to 100).
- Prompt is a text string "a b c / What comes next?" plus number buttons. Distractors: last (repeat) and next+step.
- No scene, no audio, no teaching feedback. Child reads digits and picks a button. Rated flat.
- Reference gap: K.NUM.1 "by ones to 30 and by tens to 100": covered in range, but only as "next number", not counting aloud. K.NUM.2 (count on) has own plugin preschool-count-on (P.26).

## Objective
Child counts a sequence by touching/tapping each step, hearing each number word, and fills the missing step.

## Target experience
- Template/scene: existing CountPathScene (stepping stones / path) with NumberLineScene fallback for tens. Reuse, no new scene type.
- Interaction: path shows stones with the first 2-3 numbers filled; child taps the next stones in order (1-3 taps), each tap speaks the number (TTS en/fr). Final target stone is the answer.
- Ladder: L1 by ones 11-20, next 1 stone; L2 by ones 20-30, next 2-3 stones, cross the decade (29 -> 30); L3 by tens to 100, tap 2 stones (hear "ten, twenty...").
- Variants: seed start number and path theme (frog on lily pads, rocket stops, train); at least 8 distinct seeded items per level.
- Distractor tiles when choosing: repeat of last, skip (+2 on ones, +20 on tens), decade slip (29 -> 40, 19 -> 20 confusion), reversed digits (13/31).

## Misconception feedback
- Repeat last number: "We already said 17. Take one more step."
- Skip: path highlights the skipped stone and counts it aloud.
- Decade slip (29 -> 40 / 20): replay "twenty-nine ... thirty" with the stone glow.
- Tens counted as ones: show 10 more, jump animation of ten dots.

## Strings (en + fr, keys not baked text)
- count.thirty.prompt.ones, count.thirty.prompt.tens (short, <=6 words)
- count.thirty.feedback.repeat, .skip, .decade, .tensAsOnes, .correct
- count.thirty.aria.stone (number, state), count.thirty.aria.path
- Number words en 11-100 and fr (onze ... soixante-dix, quatre-vingts) for TTS; fr ~30% longer.

## Reduced motion / a11y
- Replace hop animation with instant highlight plus a border change (not colour alone).
- Targets >=44px (stones 56px); path is keyboard focusable, Enter taps next stone.
- aria-live announces spoken number; the scene has a text-free instruction with audio replay button.

## Acceptance
- No prompt text longer than one short line; the child taps stones, not a quiz button.
- Banks produce the same ranges (12-29 by ones, 30-90 by tens) with unique seeded items per level.
- Each misconception distractor has teaching feedback in en and fr.
- Reduced motion verified; tests for the bank and scene mapping; coverage gate passes.

## Repos touched
- subjects/mathematics (bank + plugin config), app (scene config, strings, maybe TTS number words), specs (this brief).
