# syllabus-g2-time-five-minutes-quarter-hour

Decision: REDESIGN. Ref: G2.TIM.1 (G1.TIM.1 as warm-up level). Coverage THIN.

## Current state
- createMultipleChoicePlugin, bank of 2 fixed items (content.ts:385): "minute hand on 3" (g1) and "on 7" (g2). No seeding, no variety.
- Text-only prompt, 3 buttons. No clock, no scene. Child reads and picks.
- Covered: minute hand to minutes (5-minute skip count) for 2 positions. Uncovered: digital time, hour reading, quarter past/to, half past, a.m./p.m., writing time. No sibling covers G2.TIM.1 (siblings are G2.TIM.2 / TIM.3).

## Objective
Child reads and sets analog clock times to 5 minutes and quarter hours, links to digital, uses a.m./p.m.

## Target experience
- New clock-face scene type (check scenes/ first; CountPathScene is the nearest, reuse its tap and feedback plumbing). Draggable minute and hour hands snapped to 5-min ticks.
- Ladder: L1 o'clock/half past (recall G1); L2 quarter past/quarter to; L3 any 5 minutes, "set the clock to 4:35" (drag hand); L4 read clock, pick matching digital; L5 a.m./p.m. with a day/night picture ("breakfast time" is a.m.).
- Seeded generator: random hour 1-12 and minute in {0,5..55}; 10+ distinct items per level; no repeats in a session.
- Two modes: read (clock shown, choose digital card) and set (digital shown, child drags hands). Alternate.

## Misconception feedback
- Minute hand on 7 answered 7 or 14: show the hand stepping 5,10,...,35 with counting tick labels ("count by 5s").
- Hour/minute hand swapped: highlight the short hand "hour hand" then long hand.
- "Quarter to" read as "quarter past" (45 vs 15): animate hand sweeping to 9 and show 45 = 15 minutes before the hour.
- Hour not advanced after the half hour (3:40 read as 3 vs 4 o'clock hand): show the hour hand nearly at the 4.

## String keys (en + fr, no baked text)
activity.time5.title, .prompt.read, .prompt.set, .prompt.ampm, .hint.countBy5, .hint.hourHand, .hint.minuteHand, .hint.quarterTo, .feedback.correct, .feedback.try, .label.am, .label.pm, .label.quarterPast, .label.quarterTo, .label.halfPast, .a11y.clock (param: time spoken in words), .a11y.hourHand, .a11y.minuteHand. French ~30% longer: "et quart", "moins le quart", "du matin/de l'après-midi"; keep prompts under 8 words.

## Reduced motion / a11y
- Reduced motion: hands jump to position, no sweep; counting hint shown as static numbered ticks.
- Targets >=44px; hand drag handle 48px with tap-a-number alternative (tap the tick to move the hand). Keyboard arrows move hand by 5 min.
- Screen-reader label spells the time, announces state after each move; do not rely on colour alone.

## Acceptance
- Plugin generates seeded items across all 5 levels, with a mastery signal per level.
- Both en and fr complete; i18n key test passes.
- Clock scene unit tests (snapping, correct answer, a11y label); coverage gate holds.
- Old 2-item bank removed.

## Repos touched
app (activity-engine scene + web), subjects/mathematics (syllabus-content-g2 content.ts, index.ts), specs (spec note).
