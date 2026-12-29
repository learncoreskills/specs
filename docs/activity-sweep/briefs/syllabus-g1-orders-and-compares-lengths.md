# Brief: syllabus-g1-orders-and-compares-lengths (G1) — REDESIGN

Decision: REDESIGN (text quiz -> drag-to-order strips + string-as-bridge). Competency math.measurement.orders-and-compares-lengths, framework mathematics.G1.29.
Ref rows: G1.MEA.1 (partial: ordering 3 objects and transitive reasoning are only told in words; indirect comparison with a third object is text-only). Related, not covered here: G1.MEA.2 (units end to end; see length-in-cm brief).

## Current state
- createMultipleChoicePlugin, content.ts:3037. Fixed bank of 9 items (4 G1, 5 G2), 3 options each, no seeding, no generator.
- Every item is a long word problem (transitive "A longer than B, B longer than C"); no picture of any object. Items: pencil/key/crayon, rope/stick/pole, order car/bus/bike, vocabulary "shorter" (also not a length-comparison skill), G2 string/table/window, measured in sticks.
- Child reads and taps a button. Text far too long for G1 (FR ~30% longer, e.g. 25-word prompts). Answer index 0 correct in 8 of 9 items (guessable). No misconception feedback, no seeded variety. G2 items sit in a G1 plugin (gradeCount 2).
- Siblings: measurement-vocabulary (MC words), length-in-cm (ruler brief). None do direct/indirect comparison or ordering by manipulation.

## Objective
Child lines up objects and orders 3 (G1: up to 4 in G2) by length, and uses a third object (string/stick) to compare two things that cannot be placed side by side.

## Target experience
- Reuse PickGroupScene for "which is longest/shortest" (tap the picture) and a drag-order variant of CountersScene/CountPathScene lanes for ordering; no new scene type unless drag-to-slot is missing (then a small variant prop).
- Level 1: 2 bars left-aligned at a start line; tap the longer / shorter. Level 2: 3 strips of different lengths in random order, drag into shortest-to-longest slots (hint line shows the aligned start). Level 3: two objects far apart (pencil, book) plus a string; child stretches the string over one (tap-to-copy), then drags it to the other to decide longer/shorter/same. G2 band: 4 strips, or measured in identical sticks (counts shown as laid sticks).
- Seeded generator: objects from a pool of 12 drawn as scaled strips/emoji-free SVG, lengths 3-10 units with min gap 1 (no ties unless "same" item), start offset randomised, order direction (short->long / long->short) mixed, no repeated set back to back; correct slot position varied.
- Ladder: pair -> triple -> misaligned start -> string bridge -> (G2) four items / unit counts.

## Misconception feedback
- Compares right ends of unaligned strips: slide strips to the start line, show both ends highlighted ("start at the same line").
- Reverses order (longest first when asked shortest): replay the prompt with a "shortest = smallest" arrow badge.
- Picks the object that looks bigger/thicker not longer: draw thickness variants; outline length only.
- Transitive reasoning slip: show A-B and B-C pair bars stacking into one ladder.

## Strings (en + fr, keys only, no baked text; prompts <= 7 words)
activity.ordersLengths.prompt.longer, .prompt.shorter, .prompt.longest, .prompt.shortest, .prompt.orderShortToLong, .prompt.orderLongToShort, .prompt.useString, .prompt.sameLength, .object.pencil, .object.crayon, .object.rope, .object.stick, .object.ribbon, .object.bike, .object.bus, .object.car, .object.book, .object.door, .hint.alignStart, .hint.shortestFirst, .hint.lengthNotWidth, .hint.useThirdObject, .feedback.correct, .feedback.tryAgain, .aria.strip, .aria.slot, .aria.string.

## Reduced motion / a11y
- Slide-to-align and string-stretch animations become instant snap with a static dashed start line. Strips and slots are buttons >= 44px with aria-label ("pencil, strip 3 of 3"); keyboard order via select-then-slot; prompts read through TTS keys.

## Acceptance
- No prose word problem; >= 40 distinct seeded G1 items; all 5 ladder levels reachable; wrong answers trigger the matching hint; correct position distributed.
- competencyId unchanged; existing tests updated; en+fr key parity test passes; G2 items moved to the G2 band.

## Repos touched
app (activity-engine scene variant/drag slots, i18n), subjects/mathematics (syllabus-content-g1 content.ts/index.ts, tests), specs (spec note).
