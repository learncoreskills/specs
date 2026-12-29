# Brief: syllabus-g2-reads-writes-fractions-and-matches-pictures

Decision: REDESIGN. Reference rows: G2.FR.2 (G2.27). Coverage THIN. UX flat.

## Current state
- createMultipleChoicePlugin, static bank of 6 items (3 tagged grade 1, 3 grade 2), no seeding or variety.
- The prompt says "3 of 4 equal parts are shaded" in text. No picture exists, so "matches pictures" is not done.
- Options are always 3 text buttons. Distractors are partly meaningless (4/2, 3/3, 3/1).
- Only 1/2, 1/4, 1/3, 2/4, 3/4 appear, and 1/3 appears only as a G1 item. No halves in words, no 2/3, no writing task.
- Sibling math.fractions.splits-shapes-into-equal-shares (true/false) and finds-fraction-of-a-quantity do not cover notation.

## Objective
The child reads a shaded picture and writes or builds the fraction, and also shades a picture to match a given fraction. Denominators are 2, 3 and 4, numerators up to the denominator, with 2/4 and 3/4 included.

## Target experience
- Reuse PickGroupScene for the choice rounds. Add one new scene type, FractionShapeScene, with a circle or rectangle split into n equal parts. Parts are tappable and shaded parts toggle.
- Round A, picture to fraction: a shaded shape is shown. The child taps a numerator chip and a denominator chip, which build "a/b" in a big stacked fraction display. Fallback: pick from 3 fraction cards that each carry a mini picture.
- Round B, fraction to picture: show "3/4" and speak it. The child taps parts to shade exactly that many. A check button appears after the first tap.
- Round C, word to symbol: "three quarters" is shown with a speaker icon. The child picks the matching shaded picture from 3 cards.
- Ladder: L1 halves and quarters, unit fractions only. L2 adds thirds and non-unit parts (2/4, 3/4, 2/3). L3 mixes both directions and shape types (circle, bar, grid). The seeded generator picks a denominator, numerator, shape and shaded-part positions. This gives well over 30 distinct items.
- Drop the grade 1 tags. Items are grade 2 only, with a simple review round from G1.

## Misconception feedback
- Numerator and denominator swapped (4/2 for 2/4): highlight the total parts as "bottom = how many equal parts" and the shaded parts as "top = how many shaded".
- Counting unshaded parts (1/4 for 3/4): flash the unshaded parts and count the shaded ones.
- Unequal parts: do not generate them here. That belongs to splits-shapes-into-equal-shares.
- Distractors are real near-misses: a/b, b/a, a/(b+1), (b-a)/b. No nonsense options.
- On a wrong answer, animate the shaded parts one by one with a count, then try once more.

## String keys (en and fr both required, no baked text)
fractions.read.promptPicture, fractions.read.promptShade, fractions.read.promptWord, fractions.part.label (X of Y parts shaded), fractions.numerator.label, fractions.denominator.label, fractions.check, fractions.hint.swap, fractions.hint.countShaded, fractions.hint.bottomEqualParts, fractions.hint.topShaded, fractions.word.half|third|quarter|twoThirds|twoQuarters|threeQuarters, fractions.correct.feedback. French runs about 30% longer, so test the chips and labels at that width.

## Reduced motion and a11y
- Parts are buttons of at least 44px (use a larger radius or a bar layout when n=4 on small screens).
- Each part has aria-pressed and a label such as "part 2 of 4, shaded".
- The shape has an aria-label such as "circle split into 4 equal parts, 3 shaded".
- Reduced-motion mode replaces the sequential count animation with a static numbered outline and a text line.
- Sound from the speaker button is optional. TTS speaks the fraction in the active language.

## Acceptance
- No item shows only text. Every item has a picture.
- Both directions (read and build) work, and the 3 levels are reachable.
- Bank of at least 30 seeded variants in en and fr. The seed makes runs reproducible.
- Distractor logic is unit tested. The en and fr key parity check passes.

## Repos touched
app (new FractionShapeScene plus engine registration), subjects/mathematics (content-g2 plugin and keys), specs (spec note).
