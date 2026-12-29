# Group 4 (G3) briefs. All six are NumericAnswer bare-equation typing; no scene, no teaching feedback.
Shared: prefer generated items (seeded) over fixed banks; en+fr keys for every child-visible string; targets >=44px; reduced-motion = no animation, static end state; aria-label on scene ("6 groups of 4 dots").

## syllabus-g3-adds-subtracts-1-10-100-1000 (G3.PV.2) TWEAK
Objective: instant +/-1,10,100,1000 by seeing which digit changes. Reuse place-value/odometer scene if present, else base-ten column scene; child taps a column arrow then types result.
Ladder: no regrouping (4,356+10) -> across zero/9s (7,050-100, 8,997+10) -> 1,000 with crossing (9,500+1,000 to 10,500). Grow 8 -> generated >=24, range 1,000-10,000.
Misconception: changes wrong digit (+100 gives 4,466): highlight the hundreds column; carry (8,997+10=9,007).
Keys: g3.pv2.prompt, g3.pv2.hint.column, g3.pv2.fb.wrongDigit, g3.pv2.fb.carry, g3.pv2.aria. a11y: column labels read aloud.

## syllabus-g3-times-tables-6-7-9 (G3.MD.2) TWEAK
Objective: recall 6/7/9 facts and division facts; bank misses 6x6,7x7,9x9, 6x7 etc. Generate all 6/7/9 x 1-10 plus division inverses (~40 items).
Template: keep NumericAnswer, add array/dot-groups visual (existing array scene) on first wrong try; 9s finger/digit-sum hint.
Ladder: x/÷ with 6 -> 7 -> 9 -> mixed. Distractors/feedback: neighbour table (7x8=54/58), +/- one group, 9x7=62 slip.
Keys: g3.mt679.prompt.mul, g3.mt679.prompt.div, g3.mt679.fb.array, g3.mt679.fb.nearFact. a11y: array described textually.

## syllabus-g3-all-facts-to-10-x-10 (G3.MD.3, G3.MD.4 partial) THIN, TWEAK
Objective: 100 facts need generated pool, not 10 items. Seed from full 2-10 grid plus division inverses, weight by miss history.
Add decomposition feedback (8x7 = 8x5 + 8x2) shown as split array: covers part of MD.4. x0/x1/commutative uncovered here (siblings not checked).
Ladder: easy tables -> 6-9 -> hardest (6x7,7x8,8x8,7x9). Misconception: adding instead of multiplying; neighbour fact.
Keys: g3.facts.prompt, g3.facts.fb.split, g3.facts.fb.neighbour. a11y: split array aria summary.

## syllabus-g3-multiplies-by-multiple-of-10 (G3.MD.5, G3.PV.4 partial) REDESIGN
Current: "3 x 20 = ?" typed. Objective: see 4 x 60 as 4 x 6 tens. Scene: base-ten rods, child groups N sets of M tens, shifts digit, then types answer.
Ladder: 1-digit x 20/30/40/50 -> x 60-90 with product over 100 -> mixed with x10/x100 shift. Generate (a 2-9, b 10-90), >=20 items.
Misconception: drops/adds zero (4x60=24 or 2400): show 24 tens regrouped to 240.
Keys: g3.mult10.prompt, g3.mult10.tensLabel, g3.mult10.fb.zero, g3.mult10.fb.regroup. a11y: rods have count labels; reduced motion = static grouped rods.

## syllabus-g3-divides-with-remainder (G3.MD.7) REDESIGN
Current: "17 / 5 = 3 remainder ?" with quotient given, text word-problem items. Objective: sharing/grouping scene, child drags items into equal groups and sees leftovers, then enters quotient and remainder.
Ladder: <30 dividers 2-5 (scene) -> <100 dividers to 9 -> 3-digit by 1-digit (scene collapses to partial quotients; keep typed). Generate seeded.
Misconception: remainder >= divisor (5 groups of 4 with 5 left): prompt to make another group; remainder given as quotient.
Keys: g3.rem.prompt, g3.rem.group.label, g3.rem.leftover.label, g3.rem.fb.tooBig, g3.rem.fb.swap. a11y: counts announced; tap-to-place alternative to drag; reduced motion = no fly animation.

## syllabus-g3-divides-by-thinking-multiplication (G3.MD.8) TWEAK
Format fits (missing factor) but is text only. Add array with hidden columns (reuse array scene): "8 x ? = 32" shows 8 rows, child finds columns. Prompt text shorter, drop duplicate "(so 32 / 8 = ?)" inline.
Ladder: tables 2-5 -> 6-9 -> mixed with and without hint. Generate >=20 items.
Misconception: answers the product or divisor-swap; feedback shows array filling.
Keys: g3.divmul.prompt.missing, g3.divmul.prompt.div, g3.divmul.fb.array, g3.divmul.fb.inverse. a11y: array aria; reduced motion = static array.
