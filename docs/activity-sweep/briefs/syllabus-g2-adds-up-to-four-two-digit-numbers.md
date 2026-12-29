# Brief: syllabus-g2-adds-up-to-four-two-digit-numbers

Decision: REDESIGN (reading-and-picking text equation; thin bank).
Reference: G2.AS.4 (Adds up to four 2-digit numbers). Competency math.addition.adds-up-to-four-two-digit-numbers (G2.13).

## Current state
- createNumericAnswerPlugin with a static 6-item bank (3 labelled grade 1 with three addends, 3 grade 2 with four addends); content.ts:1037.
- Presentation is kind "equation" with plain "a + b + c + d = ?" text, no scene, no generated items, no misconception distractors, sums max 92.
- Three of six items are three-addend (below the G2.AS.4 target); no regrouping control; seeds repeat quickly.

## Objective
Child adds 2-4 two-digit numbers by doing it: group tens and ones, carry, then enter the total. Range sums up to 4 x 2-digit (max 396).

## Target experience
- Reuse engine scenes: CountersScene (tens rods and ones cubes per addend, drag/tap to gather into one tray) then NumberLineScene or typed total.
- Step 1: addends appear as rod+cube cards; child taps to merge the tens column, then ones; 10 ones auto-trade for a rod (visible regroup animation).
- Step 2: child enters the total on a big number pad (targets >= 44px).
- Generated items (seeded, >= 30 distinct): addend count and regrouping by level.
- Ladder: L1 three addends, ones sum < 10; L2 three addends with carry; L3 four addends, ones carry once; L4 four addends, ones sum 20+ and tens sum over 100; L5 find a friendly pair first (make-a-ten pairs highlighted).
- Distractors/feedback: forgot carry (sum - 10 or -20) shows "Did 10 ones become a ten?" with the trade animation replayed; added tens only (ignored ones); dropped one addend (shows the missing card glowing); place-value slip (+10 too many).

## String keys (en + fr, no baked text)
activity.addsUpToFour.prompt (Add them all), .hintCarry, .hintMissingAddend, .hintOnesFirst, .tradeOnes (10 ones make 1 ten), .tensLabel, .onesLabel, .totalLabel, .done, .correct, .tryAgain, .a11y.scene (describes addends), .a11y.tray. French about 30% longer; keep each under 8 words.

## Reduced motion / a11y
- prefers-reduced-motion: trades and merges are instant with a highlight pulse replaced by a border change.
- Screen-reader label lists addends and running tens/ones totals; keyboard operable merge button as alternative to drag.
- Cards and pad keys >= 44px; no colour-only cue.

## Acceptance
- Bank replaced by generator with the five levels, grade 2 range up to 4 addends, sums <= 396.
- >= 30 distinct seeded items; deterministic for a seed.
- Each listed misconception triggers its own feedback; en and fr keys complete.
- Existing mastery signal shape (numeric correctValue) preserved.
- Unit tests for generator levels and distractor detection; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2 content.ts, locale keys), app (activity-engine scene config; possibly a small CountersScene regroup extension), specs (spec note).
