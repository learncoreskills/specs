# Brief: syllabus-g1-length-in-cm (G1) — REDESIGN

Decision: REDESIGN (text quiz -> ruler manipulation). Competency math.measurement.length-in-cm, framework mathematics.G1.30.
Ref rows: G1.MEA.2 (partial: measuring with units end to end; cm ruler is the standard-unit step toward G2.MEA.1, G2.MEA.6).

## Current state
- createNumericAnswerPlugin, content.ts:490. Bank has 6 fixed items (3 G1, 3 G2); G1 = 2-9, 3-5, "sixth mark" -> 7, 2, 6.
- Pure word problem ("starts at 2 cm mark, ends at 9 cm mark"), child reads and types a number. No ruler is drawn.
- Few items, answer set tiny, no seeding, no misconception feedback, text long for G1 (FR ~30% longer).
- Siblings: measurement-vocabulary (MC words only). No sibling does ruler reading or non-standard unit laying (G1.MEA.1/2/3/4 uncovered).

## Objective
Child measures an object against a visible cm ruler: align to 0 or read start/end marks, then give the length (to 10 cm, G2 variant to 20).

## Target experience
- Reuse NumberLineScene as a ruler skin (ticks every cm, labelled 0..10, 44px touch ticks); add a ruler variant prop only if needed, no new scene.
- Object (crayon, paperclip, ribbon) drawn above ruler. Level 1: object starts at 0, child taps the tick where it ends. Level 2: object starts at 0, laying cm cubes (CountersScene) end to end, count them. Level 3: starts at n > 0, child taps start and end then picks length (end - start) by hopping along ticks. G2 band: marks to 20.
- Seeded generator: object, start 0-6, length 1-10 (G1), distinct items per session, no repeated length back to back.
- Ladder: from 0 -> offset start -> hop counting -> (G2) up to 20.

## Misconception feedback
- Answer = end mark when start is not 0: show hop arcs from start, "count the gaps, not the marks".
- Off by one (counted ticks not intervals): highlight the cm segments with a pulse, count aloud.
- Start-mark ignored/reading from ruler edge: animate sliding object to 0.

## Strings (en + fr, keys only, no baked text)
activity.lengthCm.prompt.fromZero, .prompt.offset, .prompt.tapEnd, .prompt.tapStart, .prompt.howLong, .object.crayon, .object.paperclip, .object.ribbon, .object.leaf, .object.shoelace, .unit.cm, .hint.countGaps, .hint.startAtZero, .hint.offByOne, .feedback.correct, .feedback.tryAgain, .aria.ruler, .aria.tick, .aria.object. Keep each prompt <= 8 words; FR checked for overflow.

## Reduced motion / a11y
- Hop arcs and slide animation replaced by static highlight + numbered segment labels when prefers-reduced-motion.
- Ticks are buttons >= 44px with aria-label ("tick 5 cm"); object has an aria description of start and end; spoken prompt via TTS keys.

## Acceptance
- No numeral answer appears in the prompt; >= 30 distinct seeded G1 items; every level reachable; wrong answers trigger the matching hint.
- Mastery signal unchanged (competencyId same); existing tests in tests/measures-length-in-cm.test.ts updated; en+fr key parity test passes.

## Repos touched
app (activity-engine scene variant, i18n), subjects/mathematics (syllabus-content-g1 content.ts/index.ts, tests), specs (spec note).
