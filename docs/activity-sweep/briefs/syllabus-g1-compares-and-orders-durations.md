# Brief: syllabus-g1-compares-and-orders-durations (G1, ref G1.TIM.3)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, 11 static items (content.ts:3378): 5 grade-1, 6 grade-2 (units, ordering by text).
- All text prompts, no scene, no illustration; every correctIndex is 0 (bias unless engine shuffles; verify).
- Coverage of G1.TIM.3: compare/order durations covered by text only; "rough units" only via G2 items.
  Sibling K activity covers K.TIM.3 only. Verdict PARTIAL. Kid-friendliness flat.
- Long reading load for G1 (e.g. "Which unit would you use to say how long a film lasts?").
- Distractors are absurd extremes (blink vs lunch), not misconception-based; "same time" option rarely correct.

## Objective
Child compares and orders how long everyday events take by acting on pictured events, not reading.

## Target experience
- Reuse PickGroupScene for "which takes longer/shorter" (two or three picture cards, big icons, tap one);
  add an ORDER variant: tap events shortest to longest into 3 slots (new scene type only if no sorting scene
  exists; propose `OrderCardsScene`).
- Optional "race" animation: both events play as bars filling; child predicts first, then sees the result.
- Ladder: L1 two events far apart (blink vs sleep night); L2 two closer (brush teeth vs eat lunch);
  L3 order three events; L4 unit pick by icon (clock face tick = second, sun = day, calendar = week) with 7 days = 1 week.
- Seeded generator from a pool of ~16 illustrated events with rank value; distinct pairs/triples per session.
- Keep G2 unit items in a G2 activity or flag grade-gated tier.

## Misconception feedback
- Same-ness picks: "Both take time, but one is longer: watch the bars."
- Choosing by speed/effort (running is "short") or by size of object: show timeline bars lengths.
- Order reversed: replay bars with shortest highlighted first.

## String keys (en + fr, no baked text)
dur.prompt.longer, dur.prompt.shorter, dur.prompt.longest, dur.prompt.shortest, dur.prompt.order,
dur.event.<id>.label (blink, clap, brushTeeth, lunch, bath, walkSchool, schoolDay, sleep, holiday, shoelace),
dur.unit.second/minute/hour/day/week, dur.opt.same, dur.feedback.correct, dur.feedback.sameNo,
dur.feedback.order, dur.feedback.bars. FR about 30% longer; keep labels 1-3 words.

## Reduced-motion / a11y
- Race animation replaced by static bars with length labels; no timing dependence.
- Cards >=44px (aim 72px), aria-label per event (label + "takes longer than ..." in feedback), keyboard order via tap-to-place.
- Audio read-aloud of prompt via existing TTS keys.

## Acceptance
- No text-only options at L1-L3; icons plus short label.
- Min 12 distinct seeded events, answer position randomised.
- en+fr key parity test passes; reduced-motion test; unit tests for generator and ordering.
- Mastery signal unchanged (competency math.time.compares-and-orders-durations).

## Repos touched
subjects/mathematics (syllabus-content-g1 content.ts, i18n), app (activity-engine scenes), specs (this brief).
