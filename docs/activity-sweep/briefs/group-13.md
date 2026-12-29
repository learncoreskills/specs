# Group 13 (g4) briefs
All six are 2-item text banks (one per level), so variety is nil. Reuse existing engine scenes first; en+fr keys mandatory; reduced-motion = no drag animation, tap-to-place fallback; targets >=44px.

## syllabus-g4-reads-scale-with-unlabelled-divisions (REDESIGN, G4.MEA.6)
Objective: read a value off an unlabelled mark on a ruler/jug/thermometer. Scene: existing scale/number-line scene, child taps or drags a pointer to the mark and types value. Ladder: L1 step 1 or 2 with 1 gap; L2 step 5/10/20/25 with 3-4 gaps. Seeded generator, 8+ items. Feedback: tell child to count gaps (value of one division = labelled difference / gaps), not the number of marks (off-by-one). Keys: scale.prompt.read, scale.hint.countGaps, scale.feedback.gapNotMark, scale.label.aria. A11y: aria-label states start, end, gaps.

## syllabus-g4-calculates-durations-crossing-hours-midnight (REDESIGN, G4.TIM.3)
Objective: find elapsed time across the hour and midnight. Current L2 asks for "minutes after midnight" (1365): unnatural, remove. Scene: analog+digital clock with timeline; child moves hands/jumps to next hour then to end (bridge via 00:00). Ladder: L1 within one hour crossing the hour; L2 crossing midnight; L3 end-time answer as HH:MM via time input. Feedback: show jump-to-the-hour split (20 + 15). Distractors: subtracting 23:40-00:15 as 23:25. Keys: duration.prompt.elapsed, duration.prompt.arrive, duration.hint.hourJump, duration.feedback.midnight, duration.aria.clock. French uses 24h "23h40".

## syllabus-g4-uses-calendar-date-weeks-ahead (REDESIGN, G4.TIM.4)
Objective: move N weeks ahead/behind on a calendar. Scene: month grid (G1.TIM.4 sibling style); child taps the start date, hops +7 per week, lands on the date; month rollover handled. Ladder: L1 same month; L2 rolls over month; L3 weeks behind. Seed month/day/weeks. Feedback: +7 per row = same weekday, one row down; wrong answer shows the 7-day jumps. Keys: calendar.prompt.ahead, calendar.prompt.behind, calendar.hint.sevenPerWeek, calendar.feedback.rollover, calendar.aria.day. Month/day names via i18n; correct month length (30/31/28).

## syllabus-g4-measures-draws-angle-with-protractor (REDESIGN, G4.GEO.3)
Objective: really measure and draw angles. Current items just echo 47/132 (no skill). Scene: draggable protractor/ray (angle scene if present, else new thin SVG variant); measure mode and draw mode; tolerance +-2 deg. Ladder: L1 multiples of 10 from 0 baseline; L2 any degree; L3 baseline at right side (inner vs outer scale, 132 vs 48 misconception). Keys: protractor.prompt.measure, protractor.prompt.draw, protractor.hint.baseline, protractor.feedback.wrongScale, protractor.aria.angle. A11y: keyboard arrows move ray 1 deg, aria-live degree readout.

## syllabus-g4-angles-on-line-and-around-point (REDESIGN, G4.GEO.4)
Objective: use 180/360 facts to find missing angles; current TrueFalse is read-and-tap and covers only the sum, not "find missing angle". Scene: straight line / point with rays, a known angle and a "?" wedge; numeric answer or drag-the-sum. Ladder: L1 line, one missing; L2 around point, one missing; L3 two known angles. Feedback: mix up 180 vs 360 -> highlight the half vs full turn. Keys: angles.prompt.line, angles.prompt.point, angles.hint.halfTurn, angles.hint.fullTurn, angles.feedback.wrongTotal, angles.aria.diagram.

## syllabus-g4-triangle-angles-sum-180 (TWEAK, G5.GEO.2 triangle part; G4 pre-skill)
Format is right (NumericAnswer) but text-only and the two items give the same answer (50). Add a triangle diagram with the two angles marked and "?" corner; vary: acute, obtuse (35+95), right-angle, isosceles. Ladder: L1 sums <180 simple; L2 obtuse. Distractor feedback: answer 130 -> "you added; subtract from 180"; answer 120/180 shown corner torn-off model. Keys: triangle.prompt.third, triangle.hint.sum180, triangle.feedback.addedOnly, triangle.aria.diagram. Repos: mathematics (syllabus-content-g4 + template scene), app (scene registry if new).
