# Brief: syllabus-g1-represents-problem-as-number-sentence (G1, G1.PSR.3 / G1.54)

Decision: REDESIGN

## Current state
- Plugin content.ts:4952 (createMultipleChoicePlugin), inline bank of 8 fixed items (4 grade-1 within 8, 4 grade-2 within 16). No seeding, no generator, no levels.
- Child reads a sentence story and picks one of 3 text equations. Distractors are fixed: wrong operation, swapped operands (3 - 8 = 5), or doubled start. No scene, no teaching feedback, equations are the only choice (reading + button).
- Coverage: G1.PSR.3 asks for objects, drawing AND number sentence. Only the sentence is covered (partial); objects/drawing not. No sibling mapped (competency has no `// ref` comment; reference row found via G1.PSR.3 text).

## Objective
Child models a short story with objects, then builds the matching number sentence from the scene.

## Target experience
- Scene: reuse CountersScene (tray) plus a sentence builder row of tiles (number, +/-, number, =, result slots). Story is narrated (TTS) and animated: N objects sit, M arrive or leave.
- Interaction: L1 child watches scene then taps the matching sentence among 3 picture-backed cards (each card shows its equation with small counters). L2 child fills the slots by tapping tiles (touch once per slot). L3 child sees only a spoken story, places counters first, then builds the sentence (no animation).
- Ladder: L1 join/separate within 5; L2 within 10; L3 within 20, include compare ("how many more") and missing-total stories.
- Variants: seeded object, names, start, change, operation; at least 60 distinct items, deduped.
- One short sentence on screen; narration carries the story.

## Misconception feedback
- Swapped operands (3 - 8): scene replays; "You start with the bigger group."
- Wrong operation: replay objects arriving or leaving; highlight the key verb ("more came" / "went away").
- Used a number twice (5 + 5): highlight the counters not in the story.
- Result wrong in slot: show counters recount to the total.

## String keys (en + fr)
nsentence.story.join, nsentence.story.take, nsentence.story.compare (params start, change, object, name), nsentence.prompt.pick, nsentence.prompt.build, nsentence.tile.plus, nsentence.tile.minus, nsentence.tile.equals, nsentence.feedback.swapped, nsentence.feedback.wrongOp, nsentence.feedback.extraNumber, nsentence.feedback.recount, nsentence.aria.scene, nsentence.aria.card, nsentence.aria.slot. French ~30% longer: cards must wrap.

## Reduced motion / a11y
- prefers-reduced-motion: objects fade in/out in place, no flying; final state shown statically.
- Targets >= 44px (aim 64px). Scene aria-label states counts and action; cards read as "five plus two equals seven"; narration via existing TTS.

## Acceptance
- Child never picks from text-only equations at L1; both locales complete; bank seeded, deduped, ladder tested; existing tests updated; coverage gate green.

## Repos touched
- subjects/mathematics (generator bank, content, tests, i18n), app (sentence-builder mode for CountersScene only if it cannot compose tiles).
