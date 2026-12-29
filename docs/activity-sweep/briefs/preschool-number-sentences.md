# Brief: preschool-number-sentences (P, K.AS.7 / PK.AS.7)

Decision: REDESIGN

## Current state
- Plugin in syllabus-content-p/src/content.ts:619 (createMultipleChoicePlugin), bank buildNumberSentencesBank in src/banks/numberFacts.ts:281.
- 24 fixed items (8 per level): L1 two emoji groups put together (totals <=5) pick "a + b = s"; L2 take-away from <=5 pick "a - b = r"; L3 numeric finish of a sentence (<=5).
- Reference row says "reads AND writes" a sentence; the child only reads and picks among 3 text sentences. Prompt is a long sentence ("The two groups are put together. Which number sentence matches?"), no scene, no teaching feedback. Distractors (wrong result, wrong operator) are sound but shown as plain text buttons.
- Siblings (preschool-solve-it, story-plus-or-minus) cover answering and operation choice, not the symbol sentence.

## Objective
Child builds the number sentence from a scene by placing symbol tiles, linking +, - and = to what happens to the objects.

## Target experience
- Scene: reuse CountersScene (two groups on a tray) plus a sentence strip of slots [a] [op] [b] [=] [r].
- Interaction: L1 scene animates (groups join); child drags or taps the operator tile (+ / -) into the slot, numerals prefilled. L2 take-away animates; child also taps the result numeral. L3 child fills all slots from a tile tray (numerals 0-5, + and -); scene is shown without animation, tap-to-replay.
- Keep the 3-option match as a fallback for the first items in L1 only.
- Ladder: L1 total <=5, operator only; L2 within 5, operator plus result; L3 within 5 (stretch 8) build the entire sentence, read it aloud via TTS on completion.
- Variants: seed objects, a, b, direction; generate rather than 8 fixed pairs (aim 40+ distinct items), dedupe.

## Misconception feedback
- Wrong operator: replay the animation, highlight "put together = +" or "go away = -".
- Wrong result: recount the tray, move counters to the result slot.
- Order swap (3 + 2 vs 2 + 3): accept both when commutative.

## String keys (en + fr, no baked text)
numsent.prompt.join, numsent.prompt.take, numsent.prompt.build, numsent.slot.aria (params role), numsent.tile.plus, numsent.tile.minus, numsent.tile.equals, numsent.feedback.plusHint, numsent.feedback.minusHint, numsent.feedback.resultHint, numsent.feedback.read (params sentence), numsent.aria.scene (params a, b, op). French about 30% longer; prompts at most 8 words.

## Reduced motion / a11y
- prefers-reduced-motion: groups shown in the before/after state with a fade, no flying.
- Tiles and slots at least 44px (aim 64px); tap-to-place alternative to drag; scene aria-label states counts and action; sentence read aloud.

## Acceptance
- Child assembles a sentence, not just picks text; both locales complete; seeded, deduped bank; syllabus-coverage.test.ts P.47 checks updated (sentence validity); coverage gate green.

## Repos touched
- subjects/mathematics (bank, content, tests, i18n), app (sentence-strip slot/tile mode on CountersScene if absent).
