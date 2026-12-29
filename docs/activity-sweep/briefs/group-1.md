# Group 1 (G3) briefs
All six: 2 text items each, typed/picked from a sentence. Reuse existing engine scenes (activity-engine/scenes) first; en+fr keys mandatory, no baked text.

## syllabus-g3-converts-between-adjacent-metric-units (G3.MEA.2) REDESIGN
Objective: slide/read a ruler or scale and see cm<->m, mm, g<->kg, ml<->l, "1 m 25 cm". Scene: measuring scale/ruler with draggable marker, unit-chip toggle. Ladder: 1 unit step (x10/100/1000) -> decimals -> compound. 3+ seeded generators per unit pair. Feedback: wrong x/÷ direction ("more small units fit in one big unit"). Keys: measure.convert.{prompt,hintBigToSmall,hintSmallToBig,unit.*}. a11y: marker keyboard-steppable, aria-label with value+unit, reduced-motion = no slide animation.

## syllabus-g3-measures-perimeter-rectangle-compound (G3.MEA.4) REDESIGN
Objective: walk the outline of a grid shape, label sides, add; later find missing side. Scene: grid/shape tracing (tap each edge to count, running sum). Ladder: rectangle -> L-shape (compound) -> unknown side. Seeded dimensions. Current L item gives the answer in the prompt. Feedback: area-vs-perimeter confusion, forgetting hidden edges. Keys: perimeter.{trace,sum,unknownSide,hintAreaConfusion}. a11y: edges >=44px, SR reads side lengths.

## syllabus-g3-tells-time-to-minute-converts-12-24 (G3.TIM.1) REDESIGN
Objective: set clock hands / read analogue and match digital, 12h<->24h. Scene: analogue clock with draggable hands + digital readout. Ladder: o'clock/5-min -> to the minute -> 24h conversion (sliding am/pm band). Distractors: swapped hour/minute hands (3:47 vs 4:37 already), +12 errors. Keys: time.{setClock,hourHand,minuteHand,am,pm,hint24h}. French uses 4 h 37 format. a11y: hands keyboard-adjustable, SR announces time, reduced-motion = no hand sweep.

## syllabus-g3-calculates-duration-within-hour (G3.TIM.2) REDESIGN
Objective: jump along a number line / clock arc from start to end. Scene: time number line with tap jumps (+5/+10). Ladder: within hour -> across hour -> find end/start. Fix: EN "2:10" vs FR "14h10" mismatch. Feedback: subtracting digits as decimals (2:45-2:10), counting minutes wrongly across 60. Keys: duration.{start,end,jump,total,hintAcrossHour}. a11y: jump buttons >=44px, labelled.

## syllabus-g3-classifies-triangles (no G3 reference row; likely G2/G4 geometry) REDESIGN
Objective: sort drawn triangles by sides/right angle. Scene: shape-sort with SVG triangles (tick marks for equal sides, right-angle square). Ladder: equilateral/scalene -> isosceles -> right-angled overlap. Matching currently pairs word to long sentence. Feedback: "equal marks show equal sides". Keys: triangle.{equilateral,isosceles,scalene,right,sortPrompt,hint*}. a11y: SR describes sides/angles.

## syllabus-g3-classifies-quadrilaterals (G3.GEO.1) REDESIGN
Objective: sort drawn quadrilaterals into square/rectangle/rhombus/parallelogram/trapezium/kite with overlapping membership. Scene: shape-sort with Venn-style bins. Ladder: rectangle/square -> rhombus/parallelogram -> kite/trapezium. Feedback: "square is also rectangle AND rhombus", rhombus != right angles. Keys: quad.{sortPrompt,square,rectangle,rhombus,parallelogram,trapezium,kite,hint*}. a11y: drag alternative via tap-then-bin.
