# Brief: syllabus-g1-time-hour-half-hour (G1, G1.TIM.1)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin in syllabus-content-g1/src/content.ts:598; bank is 2 items (one G1 "3 o'clock", one G2-flagged "half past 7").
- Hands are described in prose ("hour hand is between 7 and 8, minute hand on 6"); no clock is drawn. Child reads and picks one of 3 buttons.
- No seeded generation, no teaching feedback. Hour examples are only 3 and 7. Digital clock never appears, nothing is written.
- No sibling covers G1.TIM.1. No clock scene exists in activity-engine/scenes.

## Objective
Read AND write time to the hour and half hour on analog and digital clocks (G1.TIM.1).

## Target experience
- New engine scene `ClockScene` (SVG analog face, 12 numbers, short hour hand and long minute hand, digital readout next to it).
- Ladder: L1 read o'clock (minute hand on 12, hours 1-12). L2 half past (minute hand on 6, hour hand sits halfway between numbers). L3 mixed. L4 write it: choose or type digital 4:00 / 4:30.
- Tasks, seeded and varied: (a) read the clock and tap the digital time (3 big cards); (b) set the clock: child drags the minute hand, which snaps to 12 or 6, and the hour hand follows, to match a digital time; (c) match analog to digital (pairs).
- Distractors: hour and minute hands swapped (6:00 vs 12:30); half past N given as N+1 or as "N:30" read as N+1; o'clock vs half past confusion; 3:15 style distractors only as a rare far-distractor.
- Misconception feedback: animate the minute hand sweeping to 12 or 6 ("12 = o'clock, 6 = half past"). Show the hour hand halfway between N and N+1 and highlight the smaller number N.
- Targets are at least 44px (hand handle is 56px); a tap-to-snap alternative to dragging.

## String keys (en + fr; no baked text, French ~30% longer)
clock.read.prompt, clock.set.prompt, clock.match.prompt, clock.oclock, clock.halfPast, clock.hourHand, clock.minuteHand, clock.hint.minute12, clock.hint.minute6, clock.hint.hourHalfway, clock.feedback.correct, clock.feedback.swapped, clock.a11y.face (e.g. "Clock showing {h} o'clock"), clock.a11y.digital. FR formats: "3 heures", "3 heures et demie", "3h00", "3h30".

## Reduced motion and a11y
- Under reduced motion the hand sweep is replaced by a static ghost hand plus a text hint. Dragging stays optional because tap-to-snap is available.
- Face has an aria-label giving the time, the digital readout is a live region, hands are keyboard-operable (arrow keys step 12/6 and hour).

## Acceptance
- At least 24 distinct seeded items across L1-L4 with no repeated clock inside a session; both en and fr locales render; the minute hand is always exactly on 12 or 6 and the hour hand is correctly placed for half hours.
- The removed G2-flagged item is not in the G1 pool.
- Unit tests for the item generator and distractors; the scene has a reduced-motion test.

## Repos touched
app (activity-engine scene + tests), subjects/mathematics (syllabus-content-g1 plugin replaced + en/fr strings), specs (spec note).
