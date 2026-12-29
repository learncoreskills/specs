# Brief: syllabus-g1-one-more-less-ten-more-less

Decision: REDESIGN. Reference: G1.NUM.5 (1 more/less, 10 more/less to 100). Coverage FULL on range, but format is flat.

## Current state
- content.ts:1196 createNumericAnswerPlugin, static bank (~12 items, hand-written, no seeding).
- G1 items: only "1 more/less than N" (24..90). Grade-2 items: only "10 more/less than N".
- Child reads a sentence ("What is 1 more than 24?") and types a number. No scene, no teaching feedback.
- No misconception distractors (numeric entry). Few items so repeats are quick.
- Siblings (counting, compare, order) do not cover this row.

## Objective
Child sees that 1 more/less moves one step and 10 more/less moves one row/ten, and builds the answer by acting.

## Target experience
- Template/scene: reuse NumberLineScene for 1 more/less (hop one tick, window of ~10 numbers around N, crossing tens like 59->60 appears often). Use TenFrameScene or a new tens-and-ones strip only if a hundred-chart scene is not available; propose a HundredChartScene as a later engine addition (10 more = move down one row).
- Interaction: touch once. Child taps/drags the marker to the target number; the start number is highlighted. Arrows/icons (up/down, +1/-1/+10/-10) instead of long text.
- Seeded generation: N in 1..99 (10-more/less keeps result in 0..100), op in {+1,-1,+10,-10}; at least 40 distinct seeded items.
- Ladder: L1 within 20, 1 more/less; L2 to 100 no tens-crossing; L3 crossing tens (39->40, 70->69); L4 10 more/less (same ones digit); L5 mixed, with "which is 10 less?" choice.
- Level range stays G1 (1-2).

## Misconception feedback
- Taps +10 when asked +1 (or reverse): show the hop count, say "1 more is one step".
- 10 more changes the ones digit (34 -> 35 or 44 vs 43): highlight that the tens digit grows, ones stay.
- Crossing tens error (59 + 1 = 50 or 69): animate the carry to 60.
- Direction swap (more vs less): marker moves opposite arrow; show the arrow.

## String keys (en + fr, no baked text)
activity.oneMoreLess.prompt.oneMore / oneLess / tenMore / tenLess (short, <=6 words; fr ~30% longer)
activity.oneMoreLess.start (e.g. "Start here" / "Départ")
activity.oneMoreLess.feedback.stepOne / tensStay / crossTen / wrongDirection / correct
activity.oneMoreLess.aria.marker, aria.target, aria.start (with {n} placeholders)

## Reduced motion / a11y
- Marker jump replaced by instant move plus highlight when reduced motion is set; no essential animation.
- Targets >=44px; keyboard arrows move marker; aria-live announces the current number; scene label states the task.

## Acceptance
- No typed-number-from-sentence items remain; en and fr keys complete; seeded items distinct; ladder levels tested; reduced-motion test; coverage gate passes.

## Repos touched
subjects/mathematics (syllabus-content-g1 bank/plugin, i18n), app (scene config; HundredChartScene optional), specs.
