# Group 5 (G3) briefs
All: en+fr keys mandatory (no baked text, FR ~30% longer), targets >=44px, reduced-motion = no animation, state change shown instantly, aria-label on every scene element. Reuse existing engine scene types in app/apps/web/src/activity-engine/scenes/ first.

## syllabus-g3-recalls-table-facts-quickly (TWEAK)
Objective: G3.MM.3 instant recall to 10x10. Now 7 typed items, "Quick!" text only, no timer or feedback; tables 3,4,6,7,9 thin.
Change: widen seeded pool to all 2-10 tables (>=30 generated facts, level 1 = 2,5,10,3,4; level 2 = 6-9 and division inverses). Show a small array/grid of dots on a wrong answer (rows x cols) as teaching feedback; optional untimed "streak" star, no pressure countdown.
Misconceptions: adjacent-fact (7x8=54 vs 56), add instead of multiply. Feedback names the neighbour fact.
Keys: tableFacts.prompt, tableFacts.arrayHint, tableFacts.streak, tableFacts.divInverse. a11y: array described as "N rows of M".

## syllabus-g3-multiplies-by-10-100-mentally (REDESIGN)
Objective: G3.MM.4 see x10/x100 as a place-value shift, not "add zeros". Now typed numbers only.
Scene: place-value chart (H/T/O) with digit tiles; child slides tiles left one/two columns, answer reads from chart. Reuse place-value scene if present.
Ladder: 1-digit x10, 2-digit x10, x100, multiples of 10 (30x20), x200. Seeded generator, not 7 fixed items.
Misconception: "add a zero" on 0.. fine, but 30x20=60 or 6000 -> feedback shows 3x2=6 then two shifts.
Keys: placeValue.shiftLeft, placeValue.shiftHint, placeValue.col.h/t/o. a11y: tiles announce column on move; keyboard arrows move.

## syllabus-g3-estimates-by-rounding (REDESIGN)
Objective: G3.MM.5 round each number then compute. Now MC text, 3 options, only 6 items; options 70/90 are arbitrary.
Scene: number line per operand; child taps/snaps each number to nearest 10/100, then types or picks estimate. Reuse number-line scene.
Ladder: 2-digit +/- (tens), 3-digit +/- (hundreds), x with one rounded factor. Add midpoint cases (35, 250).
Distractors: not rounded (exact answer), rounded wrong direction, rounded to wrong place (10 vs 100).
Keys: estimate.roundTo10, estimate.roundTo100, estimate.hintSnap, estimate.compare. a11y: line labelled with both ticks.

## syllabus-g3-understands-unit-and-non-unit-fractions (REDESIGN)
Objective: G3.FR.1 1/b and a/b, denominators 2,3,4,6,8,10 (2 missing now). Now story text + 3 buttons.
Scene: fraction bar/circle; child taps parts to shade a/b, or names the shaded fraction from picture. Reuse shape-split scene.
Ladder: unit fractions, then non-unit, then "5/6 is how many 1/6s" with bar counting.
Misconceptions: b/a flipped, counts shaded vs unshaded as denominator, unequal parts accepted. Feedback highlights the whole count.
Keys: fraction.shadePrompt, fraction.namePrompt, fraction.partsHint, fraction.unequal. a11y: parts are buttons with "part N of b, shaded/unshaded".

## syllabus-g3-compares-fractions-same-numerator-denominator (REDESIGN)
Objective: G3.FR.4 compare with same denominator or same numerator, justify. Now text MC; no picture.
Scene: two aligned fraction bars drawn from the numbers; child taps the greater/smaller bar. Same bar reuse as above.
Ladder: same denominator, then same numerator, mixed with "equal" cases (4/4 vs 4/4 not only text).
Misconception: bigger denominator = bigger fraction; feedback overlays bars to show part size.
Keys: compare.greater, compare.smaller, compare.equal, compare.sameTopHint, compare.sameBottomHint. a11y: bars announce "3 of 8 shaded".

## syllabus-g3-counts-in-tenths (REDESIGN)
Objective: G3.FR.5 count up/down in tenths, tenths from dividing by 10. Now typed fill-in; mixes fraction and decimal notation and goes past 1 (11/10).
Scene: 0-1 number line in 10 hops; child taps next tick/hops frog; counts up and down, then link to 0.1 notation. Reuse number-line scene.
Ladder: forward from 1/10, backward, start mid-line, decimals (0,3 in FR), cross 1.
Misconception: 9/10 then 10/10 written 1/10; feedback shows full line = 1.
Keys: tenths.hopNext, tenths.hopBack, tenths.eachPart, tenths.decimalLabel. a11y: ticks focusable, announce "n tenths".
