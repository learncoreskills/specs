# Group 36 briefs (g5)

## syllabus-g5-finds-factors-common-multiples (REDESIGN) refs G5.NUM.3 (G4.NUM.3 lead-in)
- Current: FillInBlank, 2 fixed items (factors of 18, LCM of 4,6); typed text, no scene, no common factors, no variety.
- Objective: child builds factor/multiple sets by action and finds the common ones.
- Scene: reuse the existing array/grid scene (factor rectangles from N tiles) plus a number-line/skip-count hop scene for multiples; two-lane overlap (Venn-style) where child drags numbers into "A only / both / B only".
- Ladder: L1 all factor pairs of N<=36 via rectangles; L2 common factors of two numbers <=24; L3 common multiples/first common multiple (pairs from 2..10, seeded, 12+ distinct pairs).
- Misconceptions: forgetting 1 and N (highlight missing rectangles 1xN); confusing factor with multiple (show hop line vs rectangle); picking product as LCM (show earlier shared landing).
- Keys (en+fr): factors.prompt.list, factors.prompt.common, multiples.prompt.common, zone.a, zone.b, zone.both, hint.missingOne, hint.factorVsMultiple, hint.earlierMatch, feedback.correct, aria.zone, aria.tile.
- a11y: tiles >=44px, tap-to-place alternative to drag, aria-live feedback, reduced-motion = no hop animation (static markers).
- Acceptance: seeded generator, no baked text, fr ~30% longer fits, unit tests for generator ranges.

## syllabus-g5-extends-place-value-right-of-decimal (REDESIGN) refs G5.PV.1
- Current: MultipleChoice, 2 fixed items (4.627 hundredths, 0.359 thousandths); text quiz, THIN, only "name the place"; no expanded form, no value of digit.
- Objective: read what each digit is worth to thousandths and write expanded form.
- Scene: reuse place-value chart/base-ten scene (tenths flats, hundredths rods, thousandths dots); child drops digit cards into a chart and taps the digit asked.
- Ladder: L1 tenths/hundredths identify; L2 thousandths + value of digit (0.006 vs 0.6); L3 expanded form 3.47 = 3 + 4/10 + 7/100, zeros as placeholders (seeded, 15+ numbers).
- Misconceptions: reading right-to-left/ordinals off by one (tens vs tenths: show chart mirror around the point); ignoring zero placeholder; "hundredths = second digit left".
- Keys (en+fr): pv.prompt.findPlace, pv.prompt.valueOf, pv.prompt.expand, place.tenths, place.hundredths, place.thousandths, hint.tensVsTenths, hint.zeroHolds, feedback.correct, aria.chart, aria.digit.
- a11y: >=44px cards, tap alternative, chart read aloud by aria-label, reduced-motion = instant snap.
- Acceptance: distractors = neighbouring places; seeded variety; en/fr keys complete.
