# Brief: syllabus-g1-finds-date-on-calendar

Decision: REDESIGN (reading-and-picking text quiz -> tap-the-calendar scene). Grade 1. Reference: G1.TIM.4 (G1.TIM.2 sibling covers day/month order; G2.TIM.2 and G4.TIM.4 are later).

## Current state
- createMultipleChoicePlugin, bank in syllabus-content-g1/src/content.ts:3510. About 10 items: 5 grade-1 "date N is a <day>, what day is date N+1" and 5 grade-2 "+7 / +3 / +10" jumps.
- Text-only prompt with 3 word options, no calendar picture. The child never sees a calendar or finds a date.
- Distractors: day-after or day-before neighbours (fine), but the correct answer is always index 0 in the bank.
- Gaps: no "find date N", no reading a weekday from a column, no "which date is next Monday", no month grid.

## Objective
Child reads a monthly calendar: finds a given date, names its weekday from the column header, and finds the date a day or a week later by moving along the grid.

## Target experience
- New scene type CalendarScene (none exists in activity-engine/scenes; build it on the grid pattern of TenFrameScene). 7-column month grid, weekday header, today marker, 31 or 30 days.
- Touch once: the child taps a date cell or a weekday header. Tapping a cell highlights its row and column. Cells >= 44px, header cells >= 44px.
- Ladder (seeded, month start day and length vary, fixed 2 to 4 distinct variants per level):
  1. "Tap date N" (N <= 14, Monday-start).
  2. "Tap the day the date falls on": tap the weekday header for the highlighted date.
  3. "What date is the day after / before the marked one" (tap the cell).
  4. "One week later": tap the cell directly below (+7), shown as a hop animation.
  5. Month-start varies (not Monday), date range to 31, "the first Saturday", "how many Fridays".
- 12+ seeded items per level so sessions do not repeat.

## Misconception feedback
- Taps the date left or right of the target: "Look along the row. Each step right is one day."
- Taps +1 instead of +7: "A week is 7 days. Go down one row to land on the same weekday."
- Counts across the row end wrongly (wraps incorrectly): highlight the row wrap, "At Saturday the row ends. Sunday starts the next row."
- Wrong weekday: highlight the column from the cell up to the header.
- Hint after 2 misses: animate the column or row path.

## Strings (en + fr, keys only)
activity.findsDateOnCalendar.title, .prompt.tapDate ({n}), .prompt.tapWeekday ({n}), .prompt.dayAfter, .prompt.dayBefore, .prompt.weekLater, .prompt.firstOfDay ({day}), .hint.row, .hint.column, .hint.week, .hint.wrap, .feedback.right, .feedback.tryAgain, .aria.calendar ({month}), .aria.cell ({day},{weekday}), .aria.header ({weekday}). Weekday and month names via existing time keys. French is about 30% longer: allow wrapping, abbreviations "lun." style in headers with full name in aria.

## Reduced motion / a11y
- Hop animation replaced by instant highlight plus a static arrow; no timing dependence.
- Grid is role="grid" with labelled cells (aria.cell), keyboard arrows move focus, Enter selects.
- Short prompts (<= 8 words) with spoken audio via the TTS key for each prompt.

## Acceptance
- Child never reads a paragraph; every item uses the calendar scene.
- All five ladder levels reachable; the mastery signal is unchanged (same competency id).
- Seeded determinism test; en/fr key parity test; >= 44px target test; reduced-motion snapshot.
- Old MC bank retained only as fallback until the scene ships, then removed.

## Repos touched
- app (activity-engine/scenes/CalendarScene.tsx, scene registry), subjects/mathematics (syllabus-content-g1 content.ts plugin switch, i18n en+fr), specs (spec update).
