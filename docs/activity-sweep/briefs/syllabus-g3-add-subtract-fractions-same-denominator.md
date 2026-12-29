# Brief: syllabus-g3-add-subtract-fractions-same-denominator

Decision: REDESIGN (G3.FR.6; no NEW rows)

## Current state
- Plugin built with createFillInBlankPlugin, content.ts:304; competency math.fractions.add-subtract-fractions-same-denominator (G3.28 -> G3.FR.6).
- Bank is 2 fixed items: "1/5 + 2/5 = ___" and "7/8 - 3/8 = ___" (answer "4/8"). Only denominators 5 and 8; no seeded variety.
- Child reads symbols and types a fraction. No visual, no model, no teaching feedback. Rating: flat.
- Siblings (equivalent fractions, number line) do not cover operations, so G3.FR.6 is only partly covered here: add and subtract appear, but there is no "within one whole" ladder, no denominators 2/3/4/6/10, and no model.

## Objective
Child adds and subtracts fractions with the same denominator within 1 whole by moving pieces on a bar or circle model. They see that the denominator stays the same and only the numerators combine.

## Target experience
- New engine scene "fraction-bar" (no fraction scene exists in app/apps/web/src/activity-engine/scenes/). It should reuse the CountersScene drag/tap pattern. A bar is split into b equal parts. Tapping a part shades it, and the child builds the sum or difference.
- Add: bar A shows a/b shaded. The child taps c more parts and the total is read out as (a+c)/b.
- Subtract: a/b is shaded. The child taps parts to take away, and they fade to outline.
- Final step: pick the answer from 3 big fraction buttons (>=44px). Fraction cards are shown as stacked numerator/denominator glyphs.
- Ladder, with a seeded generator giving at least 30 distinct items:
  1. b in {2,4}, add, sum <= b.
  2. b in {3,5,6,8,10}, add.
  3. Subtract within 1 whole.
  4. Mixed add/subtract, and a "sums to exactly 1 whole" case such as 3/4+1/4=4/4=1.
- Sum never exceeds 1 whole at G3. Allow a bonus item at the top level only if the reference permits it.
- Variants: bar and circle. Short prompt, e.g. "Add the pieces."

## Misconception feedback
- Added denominators (1/5+2/5=3/10): the bar shows the pieces are still fifths, so the model repeats "fifths stay fifths".
- Answered with only the numerator (3): show "3 of 5 parts".
- Subtracted in the wrong direction or ignored the borrow: replay the fade of the removed parts.
- Wrong answer: replay the bar animation, then give a hint. Do not reveal the answer until the second miss.

## Strings (en + fr, keys only; French ~30% longer)
- fractions.addsub.prompt.add, fractions.addsub.prompt.subtract
- fractions.addsub.hint.sameParts (same-size parts)
- fractions.addsub.hint.denominatorStays
- fractions.addsub.feedback.correct, fractions.addsub.feedback.addedDenominators
- fractions.addsub.feedback.numeratorOnly, fractions.addsub.feedback.tryAgain
- fractions.addsub.aria.bar (parameters: shaded, total), fractions.addsub.aria.answerOption
- fractions.addsub.scene.wholeLabel

## Reduced motion / a11y
- Under prefers-reduced-motion, shading and fading become instant, with a static outline for removed parts.
- Each part is a button >=44px with an aria-label such as "part 3 of 5, shaded".
- Announce the result with aria-live. Colour is never the only cue: use hatch plus outline.

## Acceptance
- Seeded generator covers b in {2,3,4,5,6,8,10}, all results <= 1, with a distinct-item test.
- The bank's 2 fixed items are removed. Misconception distractors are in place.
- en and fr keys exist, with no baked text. Scene tests and a reduced-motion test pass.
- validate.ps1 ALL PASS.

## Repos touched
- app (new scene, plus the template wiring if needed)
- subjects/mathematics (syllabus-content-g3 content.ts, a new fraction-addsub generator, i18n keys)
- specs (doc update)
