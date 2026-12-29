# Group 24 (g5) briefs
Common: banks have only 2 fixed items, text prompts, no visual. Reuse existing engine scenes (area/bar/100-grid/number line) from app/apps/web/src/activity-engine/scenes/; check before adding. All strings via keys, en+fr (fr ~30% longer). Targets >=44px, reduced-motion = no animation, static end state; each scene has aria-label.

## multiplies-two-digit-by-one-digit-mentally (REDESIGN, MM.1)
Objective: split 2-digit x 1-digit by place value (34x6 = 30x6 + 4x6). Scene: area-model partition; child types the two partial products then the total. Ladder: 12-29 x 2-5; 30-99 x 6-9; 70x300 style multiples of ten. Seeded generator, >=12 distinct items. Misconception: forgets carry/ones product -> show the two boxes with their products. Keys: mm1.prompt, mm1.partTens, mm1.partOnes, mm1.total, mm1.hintSplit, mm1.fb.missingPart, mm1.alt (en+fr). A11y: boxes labelled with value; input labelled.

## finds-common-percentages-mentally (REDESIGN, MM.2)
Objective: 50/25/75/10/1% via halving and tenth. Scene: bar model split into 100-grid/halves; child taps the part to take (half, half again), then types answer. Ladder: 50%, 10%; 25%; 75%, 1%. Distractor feedback: 25% = divide by 25 -> show quarter bar. Keys: mm2.prompt, mm2.tapHalf, mm2.tapQuarter, mm2.fb.dividedBy25, mm2.fb.dividedBy10, mm2.alt. A11y: bar parts tappable buttons with labels.

## estimates-before-calculating (REDESIGN, MM.3)
Objective: round first, spot answers off by 10x. Currently reading a long TF sentence. Scene: number line / magnitude chooser: child rounds numbers (drag/tap) then picks the sensible range among 3 bands. Ladder: round 1 number; 2 numbers; spot x10 error. Feedback: show rounded calc beside the claimed answer. Keys: mm3.prompt, mm3.roundTo, mm3.pickRange, mm3.fb.factorTen, mm3.fb.ok, mm3.alt. Short text only.

## adds-subtracts-fractions-different-denominators (REDESIGN, FR.1)
Objective: common denominator via equal fraction bars. Scene: two fraction bars; child slices both to common parts (tap denominator), then types numerator. Ladder: one denominator multiple of other (1/2+1/4); coprime (1/2+1/3); subtract; mixed numbers. Misconception: adds tops and bottoms (2/5) -> overlay bars show mismatch. Keys: fr1.prompt, fr1.sliceBoth, fr1.numerator, fr1.fb.addedDenominators, fr1.fb.commonParts, fr1.alt. Fill-in answers must accept "5/6" normalized.

## multiplies-fraction-by-whole-or-fraction (REDESIGN, FR.3)
Objective: fraction x whole and fraction x fraction by area model; answer is smaller than start. Scene: unit square, child shades rows then columns; overlap counted. Ladder: 1/n x whole; a/b x whole; 1/2x1/4; a/b x c/d. Answer as fraction (drop decimal-only 0.125). Misconception: adds instead of multiplies / bigger answer -> note "of" means smaller. Keys: fr3.prompt, fr3.shadeRows, fr3.shadeCols, fr3.fb.smaller, fr3.fb.addedFractions, fr3.alt.

## converts-fluently-fractions-decimals-percentages (TWEAK, DEC.2)
Right format (MC) but 2 items, text-only. Add a 100-grid/number-line visual with the fraction shaded and options below; expand bank to 1/2,1/4,3/4,1/5,1/10,1/100 with a seeded generator and both directions. Distractors: 1/4 -> 14% (digit copy), 3/5 -> 0.35 (digit copy) with feedback keys cv.fb.digitCopy, cv.fb.percentOfHundred. Keys: cv.prompt.toPercent, cv.prompt.toDecimal, cv.prompt.toFraction, cv.alt. A11y: grid has text alt "25 of 100 squares shaded".
