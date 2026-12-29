# Brief: syllabus-g1-measurement-vocabulary (G1)

Decision: REDESIGN. Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:565.

## Current state
- createMultipleChoicePlugin, bank of 2 hard-coded text items (grade 1 "how long" -> Length; grade 2 "how heavy" -> Mass).
- 3 text options, no picture, no seeded generation; a child sees the same 2 questions forever.
- Maps to G1.MEA.1, G1.MEA.3, G1.MEA.4 only by vocabulary. No capacity item and no compare words (longer, heavier, full, empty).

## Objective
Child uses the words length / mass (heavy-light) / capacity (full-empty) and the comparatives longer/shorter, heavier/lighter, fuller/emptier on pictured objects.

## Target experience
- Scene: picture-first. Reuse PickGroupScene (tap the object that matches the word) for compare items; add a small "MeasureCompareScene" only if PickGroupScene cannot show a balance or two jugs.
- Interaction A (compare): two or three drawn objects (pencil vs crayon, feather vs brick, full vs empty jug); child taps the longer / heavier / fuller one.
- Interaction B (attribute): one object shown with a ruler, scale or jug icon; child taps the matching attribute icon (ruler = length, scale = mass, jug = capacity). Word is read aloud.
- Ladder: 1) two objects, big contrast; 2) three objects, order by length; 3) attribute pick; 4) close contrast, balance tilt for mass.
- Seeded generation from an object pool (>=8 objects each of length/mass/capacity), >=20 distinct items per seed.
- Remove the grade 2 item; stay within G1 vocabulary.

## Misconception feedback
- Taller-means-heavier: show the balance tipping toward the small dense object, text "Big is not always heavy."
- Wider jug looks fuller: show the water level line.
- Longer-looking due to offset start: animate objects sliding to a shared baseline.
- Mixing mass and capacity: highlight the matching icon.

## String keys (en + fr required, short, read-aloud)
activity.measVocab.prompt.longer, .shorter, .heavier, .lighter, .fuller, .emptier, .whichWord
word.length, word.mass, word.capacity, word.heavy, word.light, word.full, word.empty
feedback.correct, feedback.bigNotHeavy, feedback.checkLevel, feedback.alignStart, feedback.tryIcon
aria.object.<id> (one label per object), aria.icon.ruler, aria.icon.scale, aria.icon.jug
FR runs about 30% longer (e.g. "plus lourd", "contenance"); do not bake text into images.

## Reduced motion and a11y
- Slide, tilt and pour animations become a static before/after picture under prefers-reduced-motion.
- Targets >=44px, with spacing between choices. Every object and icon has an aria-label; the prompt is spoken (TTS).
- Do not rely on color alone to show full vs empty (add a level line).

## Acceptance
- No reading-and-picking text only; every item has a picture.
- Range covers length, mass and capacity words.
- Seeded variety, en/fr parity test, and no hard-coded strings.
- Reduced-motion and aria tests pass, and the coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g1 bank/plugin, competencies).
- app (scene, i18n en/fr, tests).
- specs (this brief, sweep table).
