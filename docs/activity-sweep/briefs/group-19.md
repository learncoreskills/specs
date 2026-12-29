# Group 19 (g4 measurement, time, money) briefs
Common: all six are text word problems with a typed/picked answer; no scene. Existing scenes: Counters, NumberLine, TenFrame, PickGroup, CountPath. Every child-visible string needs en+fr keys (fr ~30% longer); targets >=44px; prefers-reduced-motion = no animation, instant snap; each scene has aria-label.

## syllabus-g4-uses-perimeter-and-missing-sides (REDESIGN) G4.MEA.3
Objective: child builds/walks perimeter and finds a missing side, not reading a sentence. New GridRectScene (reuse CountersScene tile snapping): drag rectangle edges on a cm grid, tap each side to add its length, running total shown.
Ladder: L1 given l x w, tap sides, total; L2 missing side from perimeter/area (one side hidden "?"), same-area-different-perimeter compare of two rectangles.
Misconception feedback: counting only 2 sides (l+w), using area for perimeter, halving error on missing side. Show the unfolded boundary line.
Keys: perimeter.prompt.rect, perimeter.prompt.square, perimeter.prompt.missing, perimeter.hint.allSides, perimeter.hint.notArea, perimeter.hint.half, perimeter.fb.correct, scene.label.
A11y: sides announced with lengths; drag has tap alternative.

## syllabus-g4-solves-measurement-problems-four-operations (TWEAK) G4.MEA.4
Keep NumericAnswer; add a visual (jug/bag/ribbon on NumberLine bar) with the amounts drawn, short text. Randomise numbers and units from seeded templates (6 fixed items now). Ladder: whole units -> mixed units -> decimal/fraction.
Misconception: forgetting unit conversion (2 kg - 750 g = 1250 not 1.25), decimal place slips. Feedback shows both amounts in the same unit.
Keys: measure.prompt.<template>, measure.hint.sameUnit, measure.hint.convertFirst, measure.fb.correct.
A11y: text alternative describing the bar.

## syllabus-g4-converts-12-hour-and-24-hour-times (REDESIGN) G4.TIM.1
Objective: set a clock and see both formats. New ClockScene: analog clock plus 24h strip (0-24); child drags the hour hand / strip marker to the time, or picks AM/PM then reads 24h. Replace 3-option text MC.
Ladder: L1 on the hour pm<->24h; L2 minutes, midnight/noon edge (00:30 = 12:30 am, 12:xx pm).
Misconception: add 10 for pm, 12:xx confusion, 0:30 pm. Feedback shows sun/moon day strip with the 12 added.
Keys: time24.prompt.to24, time24.prompt.to12, time24.am, time24.pm, time24.hint.add12, time24.hint.midnight, time24.fb.correct.
A11y: clock exposes time via aria-valuetext; keyboard arrows step 5 min.

## syllabus-g4-reads-timetables-and-plans-journeys (REDESIGN) G4.TIM.2 (also G4.TIM.3 crossing hours)
Objective: read a real timetable and plan a journey. New TimetableScene: table of stops/times, child taps two rows, then a NumberLine of time shows the gap to fill/jump (jump to next hour, then minutes).
Ladder: L1 same hour; L2 crossing the hour, multi-leg with wait.
Misconception: subtracting digits (10:15-08:50), 60 vs 100 minutes. Feedback shows the jump via the hour.
Keys: timetable.header.stop, timetable.header.time, timetable.prompt.gap, timetable.prompt.journey, timetable.hint.viaHour, timetable.fb.correct.
A11y: table with proper headers; row tap is a button; jumps animate only if motion allowed.

## syllabus-g4-solves-multi-step-shopping-problems-decimals (TWEAK) G4.MON.1
Keep NumericAnswer; add price-tag/coin visuals per item (reuse CountersScene for coins), seeded prices. Ladder: 1 step -> 2 steps -> change/share. Add the missing division-in-money case with seeded values.
Misconception: dropping the trailing zero (3.6 vs 3.60 accepted), decimal-place misalignment, forgetting to multiply. Feedback: line-by-line receipt.
Keys: shop.prompt.<template>, shop.hint.alignDecimals, shop.hint.multiplyFirst, shop.fb.receipt, shop.fb.correct.
A11y: receipt is real text; price tags have labels.

## syllabus-g4-estimates-total-cost-and-checks-change (TWEAK) G4.MON.2
Keep MC; add price tags that round on tap (NumberLine to nearest whole) before choosing. Distractors: round-down all, round-up all, wrong rounding of one item (current distractors are weak, often 1 off). Seeded values.
Feedback: show each rounded price and the sum. Keys: estimate.prompt.total, estimate.prompt.change, estimate.about, estimate.hint.roundEach, estimate.hint.nearestWhole, estimate.fb.correct.
A11y: each tag button labels both exact and rounded price.
