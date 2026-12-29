# Brief: preschool-longer-or-shorter (grade P)

Decision: REDESIGN (reading-and-picking quiz -> tap the object itself). Competency math.measurement.preschool-direct-comparison -> PK.MEA.2 (PK.MEA.1/3 siblings elsewhere).

## Current state
- createMultipleChoicePlugin, bank `buildLongerShorterBank` in syllabus-content-p/src/banks/measurement.ts:103.
- Items: 3 levels, bars of 3-8 emoji squares (length 3..9). L1 gap 3-6 aligned, L2 gap 1-2 staggered, L3 gap 1 staggered. Dedupe of rankedPairs(7) x 2 colour flips; about 40 items.
- Prompt is baked text "Which is LONGER?" plus emoji rows; options are two colour NAMES ("Red"/"Blue" with emoji). Child must map a colour word back to a bar, so it tests reading and colour naming, not comparison.
- Only length is covered (heavy/holds-more are sibling plugins). Row PK.MEA.2: length/height covered, weight/capacity by siblings. Coverage PARTIAL: no height, no "side by side" alignment action, staggered bars hide the starting line unfairly (L2/L3 offset bars start misaligned with spacer squares, which is the opposite of direct comparison).

## Objective
Child taps the longer (or shorter) bar/object directly; learns to align the ends before comparing.

## Target experience
- Scene: reuse PickGroupScene (tap one of two groups) with two stacked bars/pencils/ribbons drawn as SVG, no colour-name options, no text beyond a short prompt with audio.
- L1: aligned left ends, big difference, "longer" only. L2: aligned, small difference, longer+shorter mixed. L3: objects drawn at an offset or vertical (height: towers/trees), small difference; a "slide together" drag button (or auto nudge on wrong answer) aligns ends.
- Variants: pencils, ribbons, snakes, towers (height), seeded left/right/top/bottom position; at least 30 distinct seeded items.
- Targets >=44px (full bar tap area min 64px tall).

## Misconception feedback
- Picked the one starting further right/ending further right (offset illusion): animate sliding both left ends to a common line, highlight overhang, say "Line up the ends".
- Picked wrong at "shorter" (answering the longer): replay prompt word emphasised, show overhang on the other bar.
- Correct: brief highlight of the extra length.

## String keys (en + fr, no baked text; French ~30% longer)
activity.longerShorter.promptLonger ("Tap the longer one" / "Touche le plus long")
activity.longerShorter.promptShorter ("Tap the shorter one" / "Touche le plus court")
activity.longerShorter.promptTaller / promptLower (tower height variants)
activity.longerShorter.hintAlign ("Line up the ends" / "Aligne les bouts")
activity.longerShorter.feedbackOverhang ("This one sticks out more" / "Celui-ci dépasse plus")
activity.longerShorter.alt.* (screen-reader labels for each bar: object + "left/right", position and relative length not leaked)

## Reduced motion / a11y
- Slide-together animation replaced by an instant jump with a dashed alignment line.
- Each bar a button with aria-label (object name, position); prompt read aloud; do not rely on colour.

## Acceptance
- No colour-name option text; both bars tappable; answer validated by bar id.
- Levels 1-3 per ladder, >=30 distinct seeds, both languages, tests for bank/range/distinct items and bar-length difference per level.
- Reduced-motion fallback and aria labels verified.

## Repos touched
subjects/mathematics (syllabus-content-p bank + plugin config), app (scene config / new bar visual in PickGroupScene or new scene if it cannot render lengths), specs (spec/tasks).
