# syllabus-g2-digit-value-in-three-digit-number (G2.PV.2)

Decision: REDESIGN. Coverage THIN. UX flat.

## Current state
- Source: subjects/mathematics/packages/syllabus-content-g2/src/content.ts:150, via createNumericAnswerPlugin.
- Bank has 2 hard-coded items (G1: "digit 5 in 452" = 50; G2: "digit 8 in 809" = 800). The G2 grade has ONE item, so every seed gives the same question.
- Presentation is `{kind:"equation", equation: en.prompt}`: the child reads a sentence and types a number. No scene, no teaching feedback, no French in the presentation (it uses en.prompt).
- Not covered: zero as placeholder (305), digit in tens/ones position, repeated digits (selecting the right "5" in 555), distractors.
- Siblings partitions-three-digit-numbers and partitions-in-non-standard-ways cover G2.PV.1/PV.3, not digit value.

## Objective
The child sees what a digit is worth in a 3-digit number (any digit, including 0 placeholder) by acting on a place-value scene.

## Target experience
- Reuse existing scene types first (CountersScene / PickGroupScene, TenFrameScene); add a place-value-chart variant only if neither fits.
- Scene: three columns (hundreds, tens, ones) of base-ten blocks, with the number shown under them as digits. One digit is highlighted.
- Interaction (touch once): tap the block group that shows the highlighted digit's value (e.g. 5 tens). Rung 3: pick the value chip (5 / 50 / 500).
- Ladder: L1 digit in hundreds (any 100..999); L2 tens or ones; L3 zero placeholder (305, 480) and repeated digits (323, 555), asking about a specific position by highlight; L4 reverse: "make 40 worth in 3 tens" style, tap the digit that is worth 300.
- Seeded generator: 3 distinct digits at random (avoid 000), random target position. At least 60 distinct items per level.
- Distractors by misconception: face value (5 for 50), position-swapped value (500 for 50), digit-sum or neighbour value, 0 for placeholders.
- Feedback: on a wrong tap, animate the blocks of that column into a count ("5 tens = 50") and show the number split 452 = 400 + 50 + 2. Short text, spoken via TTS key.

## String keys (en + fr, no baked text; French ~30% longer)
- activity.digitValue3.prompt.valueOf (digit and place param)
- activity.digitValue3.prompt.which (find the digit worth {value})
- activity.digitValue3.place.hundreds / .tens / .ones
- activity.digitValue3.feedback.faceValue ("The 5 is in the tens place, so it is worth 50")
- activity.digitValue3.feedback.placeholder ("0 holds the tens place")
- activity.digitValue3.feedback.expanded ("452 = 400 + 50 + 2")
- activity.digitValue3.a11y.column (e.g. "{n} {place} blocks")
- activity.digitValue3.a11y.digit (highlighted digit label)

## Reduced motion and a11y
- Block regroup animation replaced by instant highlight plus the text equation.
- Targets >= 44px; each column and chip has an aria-label; digit highlight uses an outline, not colour alone.

## Acceptance
- At least 60 distinct seeded items per level; deterministic per seed; G2 range 100..999.
- Zero-placeholder items present from L3; distractors map to named misconceptions.
- en and fr keys complete; no equation-prompt-only presentation.
- Unit tests for generator, validation and distractors; app coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g2 and plugin or template change; possibly a new template-place-value package)
- app (scene wiring in activity-engine/scenes, i18n keys)
- specs (this brief)
