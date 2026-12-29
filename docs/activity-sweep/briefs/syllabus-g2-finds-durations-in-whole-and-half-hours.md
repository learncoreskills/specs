# Brief: syllabus-g2-finds-durations-in-whole-and-half-hours

Decision: REDESIGN. Reference: G2.TIM.3 (competency math.time.finds-durations-in-whole-and-half-hours, G2.42).

## Current state
- createMultipleChoicePlugin, fixed bank of 6 text items (3 are grade 1, 3 are grade 2), 3 options each.
- Prompt is "starts at 3:00 and ends at 5:30. How long?" The child reads and taps a button. No clock, no scene, no feedback, no seeded variety.
- Half-hour durations: only 3 items. No 30-minute-only durations (1:00 to 1:30) and no mixed starts like 2:30 to 4:00.

## Objective
Child finds elapsed time in whole and half hours by moving along a clock or timeline. Full range: starts on :00 or :30, durations 0:30 to 5:00 in 30-minute steps, no crossing noon.

## Target experience
- Reuse NumberLineScene as an hour-line (ticks every 30 min, labelled on the hour). Optionally pair it with an analog clock face showing start and end.
- Interaction: start flag and end flag are shown. The child hops a marker forward in half-hour jumps from start to end. A running counter shows "2 h 30". A Check button confirms (touch-once).
- Ladder:
  1. Whole hours, start on :00, 1 to 3 h.
  2. Whole hours from :30 starts, 1 to 4 h.
  3. Add a half hour (:00 to :30 end).
  4. Start and end on different halves (2:30 to 5:00), up to 5 h.
- Variants: seeded generator for start and duration (at least 20 distinct items per level). Context pictures: recess, a movie, a swim class, a bus ride.
- Low-text prompt: "Start" and "End" flags plus the icon. Spoken prompt is available as audio (TTS).

## Misconception feedback
- Adds the two times (3 + 5 = 8): show the jumps and say "Count the hops between the flags."
- Reads the end time as the duration: replay the hops.
- Drops the half hour (answers 2 h for 2 h 30): highlight the extra half-hop.
- Off-by-one on tick counting: count hops, not ticks.
- Wrong-answer feedback replays the hops once and states the duration.

## String keys (en and fr both required)
- time.duration.prompt.start / .end / .howLong
- time.duration.unit.hour / .hours / .halfHour (fr: "heure", "heures", "demi-heure")
- time.duration.format.hm (for example "{h} h {m}")
- time.duration.hint.countHops / .addHalf / .notEndTime
- time.duration.feedback.correct / .replay
- time.duration.ctx.recess / .movie / .swim / .bus
- time.duration.aria.hourLine / .startFlag / .endFlag / .hopButton / .counter
- French strings are about 30% longer. Use "3 h 30" digits rather than words so they fit.

## Reduced motion and accessibility
- With reduced motion, the hops appear instantly with the counter updating. There is no animation.
- Targets are at least 44px. Each hop button has an aria-label that says "Add a half hour, now 1 h 30".
- The counter is an aria-live region. The line is keyboard operable (arrow keys add or remove a half hour).

## Acceptance
- Seeded generator produces all 4 ladder levels with no duplicate items in a session.
- Every child-visible string comes from an en and fr key. Tests cover that.
- Correct answers are checked against the minute arithmetic, not the options.
- G1-level items are removed (they belong to G1.TIM.3 siblings).
- The existing plugin id and competency scoring are unchanged.

## Repos touched
- app (the NumberLineScene hour-line variant, if needed)
- subjects/mathematics (syllabus-content-g2 content.ts and the generator)
- specs (the activity sweep table)
