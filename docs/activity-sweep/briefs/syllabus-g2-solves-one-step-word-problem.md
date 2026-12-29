# Brief: syllabus-g2-solves-one-step-word-problem

Decision: REDESIGN. Refs: G2.PSR.1 (partial), G1.PSR.1 (partial). Coverage PARTIAL/THIN. UX: flat.

## Current state
- createMultipleChoicePlugin, bank of 2 fixed items (G1: 8-3 birds; G2: 6 tables x 4 seats), 3 options each, correct always index 0 in source.
- Child reads a sentence and picks a number sentence. No scene, no manipulation, no feedback beyond right/wrong.
- Only x and subtraction shown. Never solves for the answer, never division, never add. Never writes the sentence.
- Sibling "finds-missing-number" covers G2.31 only; no other activity covers G2.PSR.1.

## Objective
Child models a story with objects, chooses the operation, builds the number sentence and gives the result, across all four operations (G2 within 100; x/÷ with 2,3,5,10 tables).

## Target experience
- Reuse CountersScene (and PickGroupScene for groups). Short story shown as picture plus audio/read-aloud (max ~12 words); counters laid out as story objects.
- Step 1: act the story (drag counters away / add / make equal groups / share into groups).
- Step 2: tap the operation tile (+ - x ÷) with large icons.
- Step 3: fill result with numeric pad. Number sentence assembles visibly from the child's actions.
- Ladder: L1 add/take within 20 (G1.PSR.1), L2 within 100, L3 equal groups x, L4 sharing ÷ and compare. Seeded generator (names, objects, numbers) -> 30+ distinct items; replace the fixed bank.
- Optional later: unknown in a non-result position (G1.PSR.2) = separate NEW if wanted.

## Misconception feedback
- Picks + when story has "each" -> show groups lighting up, "each means equal groups".
- Picks - for "how many more" compare -> show the two rows lined up.
- Keyword guessing (total => +): mix stories where "total" needs x or "left" needs +; distractors are the other operations and the swapped numbers.
- Wrong result: replay the counters action, count aloud.

## Strings (en + fr, keys only; fr ~30% longer)
wp.story.{add,take,groups,share,compare}.template, wp.object.{bird,apple,sticker,cookie,...}, wp.op.{add,subtract,multiply,divide}.label, wp.prompt.act, wp.prompt.chooseOp, wp.prompt.answer, wp.feedback.each, wp.feedback.compare, wp.feedback.retry, wp.feedback.correct, wp.a11y.scene, wp.a11y.opTile.

## Reduced-motion / a11y
- Counter moves become instant snaps; highlight uses outline, not animation.
- Tiles and pad keys >=44px; scene has aria-label with story text; story is read aloud via TTS; sentence announced as it builds.

## Acceptance
- Every ladder level generates items over >=4 operations; no fixed correct index; en/fr parity test passes.
- Child must perform manipulation before answer; unit tests for generator ranges and distractors; validate.ps1 ALL PASS.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts, new bank/generator, i18n en/fr), app (activity-engine scene wiring if CountersScene needs a story mode), specs (this brief, spec update).
