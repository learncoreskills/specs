# Group 11 (g4) briefs

## syllabus-g4-divides-three-digit-by-one-digit-with-remainder (REDESIGN)
Objective: G4.MD.3/MD.4. Share a 3-digit count by a 1-digit divisor, read the remainder, decide round up/down/keep.
Scene: reuse CountersScene (hundreds/tens/ones counters dealt into N groups; leftovers glow). Child drags/taps to deal, then enters quotient+remainder.
Ladder: 2-digit/1-digit -> 3-digit no regroup -> regroup -> context (buses: round up; boxes: round down). Seeded n in 100..999, d in 2..9.
Misconceptions: remainder >= divisor ("deal one more round"); dropping remainder when buses needed ("one person is still waiting").
Keys (en+fr): div.rem.prompt.share, div.rem.prompt.bus, div.rem.leftover, div.rem.hint.dealMore, div.rem.hint.roundUp, div.rem.aria.groups, div.rem.aria.leftover.
A11y: targets >=44px, counters have text alias, reduced motion = instant placement, no baked text.

## syllabus-g4-rounding-compensation-mentally (TWEAK)
Objective: G4.MM.1. Widen bank to generated +/-9, 99, 98, 101, 199, 999, 2-3 digit; currently 2 fixed items with the strategy already given.
Scene: NumberLineScene: jump +100 then a small back-step -1; child places both hops, then answers. Hint is faded at higher level.
Ladder: +99/-99 -> +98/+199 -> -199/-999 and +101.
Misconception: adding 100 and forgetting to adjust ("you went 1 too far: step back").
Keys: mental.comp.prompt, mental.comp.hint.round, mental.comp.hint.adjust, mental.comp.aria.line.
A11y: reduced motion = no hop animation, label each hop for screen reader.

## syllabus-g4-compares-orders-fractions-different-denominators (REDESIGN)
Objective: G4.FR.2. Text MC with 2 items; the correct answer is always index 0. Replace by placing fractions on a number line.
Scene: NumberLineScene 0-1 with benchmark 1/2; child drags 2-3 fraction cards to order them; the line shows the bars.
Ladder: same numerator -> benchmark 1/2 -> related denominators (1/2,3/4,5/8) -> unrelated (2/3 vs 3/5), order three.
Misconception: bigger denominator = bigger fraction; feedback shows equal-length bars.
Keys: frac.cmp.prompt.order, frac.cmp.hint.benchmark, frac.cmp.hint.bars, frac.cmp.aria.card, frac.cmp.aria.line.
A11y: keyboard/tap-to-place alternative to drag, reduced motion = snap, >=44px cards.

## syllabus-g4-converts-improper-fractions-mixed-numbers (REDESIGN)
Objective: G4.FR.3. Typed "3 1/2" is an unforgiving string answer; two items only, both directions.
Scene: reuse CountersScene (fraction pieces of 1/d); child groups d pieces into wholes, then reads wholes + leftover; reverse direction builds pieces.
Ladder: halves/quarters -> thirds/fifths -> eighths/tenths; improper->mixed then mixed->improper; seeded whole 1-5.
Misconception: writing numerator as wholes (7/2 = 7 1/2); feedback shows the grouping.
Keys: frac.conv.prompt.toMixed, frac.conv.prompt.toImproper, frac.conv.hint.group, frac.conv.aria.piece, frac.conv.aria.whole.
A11y: structured whole/numerator/denominator inputs (no free text), reduced motion = no animation.
