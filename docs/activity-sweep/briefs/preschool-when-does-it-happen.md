# Brief: preschool-when-does-it-happen (grade P)

Decision: REDESIGN. Also NEW:before-now-later (PK.TIM.2 second half).

## Current state
- Plugin in subjects/mathematics/packages/syllabus-content-p/src/content.ts:456, bank src/banks/partsOfDay.ts, template-multiple-choice.
- Competency math.time.preschool-parts-of-day -> mathematics.P.15 -> PK.TIM.2 ("day/night, morning/evening; now, later, before").
- Only 8 hand-written activities (emoji + English/French phrase), ~8 L1 + 6 L2 + 8 L3 = ~22 entries, no seeded generation.
- Prompt is a sentence ("Does this happen when it's sunny or when it's dark?"); child reads and picks a button. L1 options are bare sun/moon emoji (no accessible name). L3 repeats the L2 items, so there is no real "harder scenario". Text is long for PK. No feedback on wrong answers. Night is absent from L2, afternoon is not in the reference.
- Covered: day/night, morning/evening. Uncovered: now/later/before (no sibling activity; yesterday-today-tomorrow is K.TIM.1).

## Objective
Child places a daily-routine picture into the right part of the sky by doing it, with almost no reading.

## Target experience
- Scene: new "DayArc" scene, reusing the PickGroupScene / drag-or-tap-to-place pattern of the engine. Sky strip with sun/moon, sky colour and a ground scene. The activity card (large picture, spoken label) is dragged, or tapped then tapped on a sky zone. Zones >=64px.
- Ladder: L1 two zones (sunny day / dark night), strongly cued items (sleeping, stars, breakfast). L2 three zones (morning/afternoon/evening) with a sun position on an arc. L3 four zones plus ambiguous items (bath, reading a story, brushing teeth), and "which comes first" ordering of two routine cards.
- Variety: widen to >=16 activities with distinct pictures, seeded sampling, no repeats within a session; L3 must use items not in L2.
- Wrong placement: the card gently bounces back and the sky shifts to the right time, with a short audio line ("Stars come out at night"). No penalty text.
- Reuse: add placement targets via config, not a new engine.

## Misconception feedback
- Night activity placed in day: sky darkens, show moon and stars.
- Evening vs night confusion (dinner/bath vs sleep): show the sun low and set versus a dark sky.
- Morning vs afternoon: sun low-left vs high.

## Strings (en + fr keys, no baked text)
time.when.title, time.when.prompt.place, time.when.zone.day, .night, .morning, .afternoon, .evening, time.when.act.<slug> (one per activity), time.when.fb.nightIsDark, .eveningSunLow, .morningSunRises, .afternoonSunHigh, time.when.correct, time.when.a11y.sky, time.when.a11y.card. French is ~30% longer, so labels need wrapping or icon plus short word.

## Reduced motion / a11y
- prefers-reduced-motion: cards snap, no bounce, sky colour changes by crossfade or instant swap.
- Each zone and card has an aria-label from the keys; a tap-tap alternative to dragging; sun/moon emoji marked aria-hidden with a text name.

## NEW:before-now-later (PK.TIM.2)
Two or three routine pictures (brush teeth, wash hands, eat): child taps what happens first, or what is happening now vs later. Ladder: before/after of two cards, then three-card order. Different cognitive action (sequencing), so a separate plugin.

## Acceptance
- Ladder L1-L3 produces distinct seeded items; no text-only quiz screen; en and fr complete.
- Targets >=44px, reduced-motion path tested, a11y labels present.
- Tests in syllabus-content-p/tests/when-does-it-happen.test.ts updated; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-p bank, competency mapping), app (DayArc scene config and i18n), specs (this brief).
