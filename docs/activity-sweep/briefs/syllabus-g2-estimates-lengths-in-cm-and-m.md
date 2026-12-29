# Brief: syllabus-g2-estimates-lengths-in-cm-and-m

Decision: REDESIGN. Ref G2.MEA.2 (framework mathematics.G2.35). Grade 2.

## Current state
- createMultipleChoicePlugin, static bank of 6 hand-written text items (content.ts:1995), 3 tagged grade 1, 3 grade 2.
- Same 3-option shape every time (value in cm / m / 10x m); no seeding, so repeats after 6 items.
- Last item ("how far off was her estimate?") is subtraction, not estimation. It duplicates findsHowMuchLongerInStandardUnits.
- No visual, no checking by measuring (the "and checks by measuring" half of G2.MEA.2 is uncovered here). Siblings measuresLengthsChoosesToolAndUnit and findsHowMuchLongerInStandardUnits are also text MCQ.
- No reference-length anchors, no teaching feedback. Rating: flat.

## Objective
Child builds a benchmark sense of cm and m (finger ~1 cm, hand ~10 cm, door ~2 m, step ~50 cm) and estimates a length, then checks it.

## Target experience
- Reuse NumberLineScene (a ruler/metre-stick strip, 0 to 100 cm or 0 to 3 m) with a picture object (pencil, door, giraffe, bed) drawn alongside.
- Mode A (estimate): child drags a marker to where the object ends on the ruler; accept within a tolerance band (+/-20%, tightened per level). Mode B (pick unit then size): 3 picture chips (cm size / m size / wrong magnitude) tapped on the scene.
- Reveal: ruler snaps to the true length, gap shown as a coloured segment, "Close! It is 34 cm" with benchmark (hand = 10 cm).
- Ladder: L1 pick cm or m for a pictured object; L2 choose among 3 magnitudes (x1, x10, /10); L3 drag-estimate within 20 cm / 1 m (round values); L4 estimate with a given benchmark (use 10 cm hand to guess the book), then check.
- Seeded generator from an object table (name key, true length, unit, icon), 20+ objects, 6 items per session, no repeat in a session.
- Drop the Mia subtraction item (belongs to how-much-longer).

## Misconception feedback
- Unit mix-up (cm vs m): show the object next to a metre stick and the ruler tick, "A door is taller than you, so metres."
- Magnitude x10 slip (15 cm vs 150 cm): compare to a hand span benchmark.
- Underestimating tall things, overestimating small: show over/under arrow after the reveal.

## String keys (en + fr; French ~30% longer, no baked text)
estimate.lengths.prompt.unit, .prompt.size, .prompt.drag, .object.<slug> (pencil, paperClip, door, giraffe, bed, desk, classroom, hand, book, bus), .feedback.close, .feedback.over, .feedback.under, .feedback.unitCm, .feedback.unitM, .benchmark.finger, .benchmark.hand, .benchmark.step, .benchmark.door, .reveal.actual, .aria.ruler, .aria.marker, .aria.object.

## Reduced motion / a11y
- Marker snap and reveal are instant fades under prefers-reduced-motion. Marker is keyboard-operable (arrows step 1 cm / 10 cm), targets >=44px, aria-label announces current value and unit, every object icon has an alt label. Text <=8 words per prompt, audio read-aloud keys.

## Acceptance
- No two identical items in one session; 20+ objects; both languages complete; scene works at 360px width.
- Tolerance and distractors derived from true value (not hand-typed).
- Unit tests for generator ranges/tolerance; reduced-motion and a11y checks pass; validate.ps1 ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2 content.ts, competency strings, new generator), app (NumberLineScene ruler variant / object icons), specs (this brief, activity table).
