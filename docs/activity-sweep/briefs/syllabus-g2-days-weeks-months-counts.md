# Brief: syllabus-g2-days-weeks-months-counts (G2.TIM.2)

Decision: REDESIGN (+ NEW:days-in-each-month)

## Current state
- subjects/mathematics/packages/syllabus-content-g2/src/content.ts:419, createNumericAnswerPlugin, bank of 2 items (competency math.time.days-weeks-months-counts, mathematics.G2.41).
- Item A (tagged G1): "How many days are in one week?" = 7. Item B (G2): "How many weeks are in one year?" = 52.
- Child reads a one-line prompt and types a number. No generation (randInt picks 1 of 1 entry per grade), no ladder, no distractors, no scene, no feedback. toPresentation is a plain "equation" string. Prompt text is English-only in presentation.
- G2.TIM.2 asks: 60 min=1 h, 24 h=1 day, 7 days=1 week, 12 months=1 year, days in each month. Covered: 7 days/week (partial), weeks/year (extra, not in row). Uncovered: 12 months, 24 h, 60 min, days per month. Sibling five-minutes-quarter-hour is G2.TIM.1 only. Verdict THIN.

## Objective
Child knows and uses calendar and clock unit facts by manipulating a calendar, not by typing recalled numbers.

## Target experience
- Reuse a strip/ring scene (CountPathScene / NumberLineScene style, tap or drag to count along); add a small CalendarScene only if none fits.
- Level 1: week strip of 7 day cards; tap each day to count, answer "how many days in a week" by tapping the numeral among 3 big buttons. Year strip: tap months to count to 12.
- Level 2: unit bridges, pick the unit: "1 day = ? hours" with a 24-hour dial, "1 hour = ? minutes" with a clock face; tap the number choice (3 options).
- Level 3: month grid, seeded month shown as a calendar; child taps the last date to say how many days (28/30/31); knuckle-mountain hint image. Sort month cards into 30 / 31 / 28 bins.
- Seeded generation: pick fact family and month at random, >=20 distinct items per session. Drop 52 weeks (outside row) or keep as level-4 stretch.

## Misconception feedback
- Says 30 for February/31 for April: calendar grid animates to the real last date, "April stops at 30".
- Confuses 12 hours with 24: dial wraps twice, highlight AM and PM halves.
- Says 60 days/hours: show 60 minute ticks on the clock vs 7 day cards.

## Strings (en + fr, keys only)
timefacts.prompt.daysInWeek, .monthsInYear, .hoursInDay, .minutesInHour, .daysInMonth, .sortMonths, timefacts.bin.28/30/31, timefacts.hint.february, .knuckles, .dial, timefacts.feedback.correct/tryAgain, timefacts.name.month.01..12, timefacts.name.day.mon..sun, timefacts.aria.card/slot/dial/grid. French ~30% longer (e.g. "septembre", "mercredi"); cards wrap with full aria-label.

## Reduced motion / a11y
- No animated wrap or bounce; show static highlighted outline and text hint instead.
- Targets >=44px (aim 56px), aria-label per day/month/date, keyboard-reachable grid, live region for result, never colour alone.

## NEW:days-in-each-month
- Same row G2.TIM.2, uncovered by this activity and siblings. Action: classify and count month lengths on a calendar grid / knuckle model. Own plugin and strings; may be Level 3 here if the scope stays small.

## Acceptance
- No typed input. >=44px targets. en+fr keys complete, no baked text. Seeded items cover all four fact families and all 12 months. Reduced-motion path tested. Generator and distractor unit tests; coverage gate passes.

## Repos touched
subjects/mathematics (syllabus-content-g2 bank/generator), app (scene reuse or CalendarScene, i18n), specs (this brief, NEW spec if approved).
