# Brief: syllabus-g3-finds-equivalent-fractions-simplifies

Decision: REDESIGN. Reference row: G3.FR.3 (mathematics.G3.25). Coverage THIN. UX flat.

## Current state
- createFillInBlankPlugin, static bank of 2 items (2/4 -> 1/2, 6/8 -> 3/4), tagged grade 1 and 2, no seeding.
- Text only, typed answer. No model, so "with models" (the reference wording) is not done.
- It teaches simplifying, which is G4.FR.1. The G3 row is simple equivalents (1/2 = 2/4 = 3/6) and whole numbers as fractions (3 = 3/1, 4/4 = 1). Those are uncovered.
- Siblings (number line, read/write fractions) do not cover equivalence.

## Objective
The child sees two identical bars or circles, shades one as a/b, then splits or matches the other to show the same amount with a different denominator. Denominators 2, 3, 4, 6, 8. Also 4/4 = 1 and 3 = 3/1 with bars.

## Target experience
- Reuse FractionShapeScene (proposed in the g2 reads-writes-fractions brief); add a stacked-bars mode (two aligned bars, tap parts to shade, a dashed line shows the matching edge). Reuse PickGroupScene for choice rounds.
- Round A, build: top bar shows 1/2. The bottom bar has 4 parts. The child shades parts until the bars line up, then the fraction "2/4" appears.
- Round B, match: choose the card (each with a mini bar) that shows the same amount as the shown fraction.
- Round C, whole numbers: 4/4 bar fills a whole bar. Pick 3 = 3/1 or 4/4 = 1 with pictures.
- Ladder: L1 1/2 = 2/4, 1/2 = 3/6 (double and triple). L2 1/3 = 2/6, 3/4 = 6/8, 2/4 = 1/2 (a simplify step, with a picture). L3 mixed, missing numerator ("2/3 = ?/6" with a bar), whole-number forms.
- Seeded generator picks a base fraction, a factor, a shape and a mode: well over 30 distinct items. Drop typed answers for PK-G3 pace; keep an optional numeric keypad only on L3.

## Misconception feedback
- Adding the same number (1/2 -> 2/3): overlay the bars and show the mismatch in size.
- Only the denominator changes (1/2 -> 1/4): show the shaded size shrinking.
- Treating 4/4 as bigger than 1: fill the whole bar and mark it equal.
- Distractors: a/b with b doubled only, (a+k)/(b+k), a/(b*k), (a*k)/b. No nonsense options.
- On a wrong answer, slide the bars into alignment and show the two fractions side by side, then try once.

## String keys (en and fr both required, no baked text)
equivFractions.prompt.build, equivFractions.prompt.match, equivFractions.prompt.whole, equivFractions.bar.label (X of Y parts shaded), equivFractions.check, equivFractions.hint.sameSize, equivFractions.hint.bothChange, equivFractions.hint.overlay, equivFractions.hint.wholeIsAll, equivFractions.correct.feedback, equivFractions.equals.label. French runs about 30% longer.

## Reduced motion and a11y
- Parts are buttons of at least 44px tall (vertical stacked layout on narrow screens).
- Each part has aria-pressed and a label such as "part 2 of 4, shaded". Each bar has an aria-label such as "bar split into 4 parts, 2 shaded".
- Reduced motion: replace the slide with a static overlay line and a text comparison.
- TTS reads both fractions in the active language.

## Acceptance
- No item is text only. Row G3.FR.3 is covered, including whole numbers as fractions.
- 3 levels reachable, at least 30 seeded variants in en and fr, reproducible seed.
- Distractor logic is unit tested. en and fr key parity check passes.
- Grade tags corrected (no grade 1 items).

## Repos touched
app (FractionShapeScene stacked-bars mode, engine registration), subjects/mathematics (content-g3 plugin and keys), specs.
