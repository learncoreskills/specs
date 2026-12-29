# syllabus-g1-adds-subtracts-ten-mentally (G1.MM.3)

Decision: REDESIGN. Coverage PARTIAL. Ref G1.MM.3 (+/-10 on any 2-digit number).

## Current state
- content.ts:2553, createNumericAnswerPlugin, fixed bank of 10 bare equations ("23 + 10 = ?").
- Range 19..99, only 2-digit; items tagged grade 1 (5) and grade 2 (5). No 10-to-100 boundary (90+10), no 100-10.
- Typed answer, no visual, no distractor logic, no teaching feedback. en and fr strings identical (just numerals).
- Sibling syllabus-g1-one-more-less-ten-more-less covers the same idea as a worded text quiz; no sibling gives a visual.
- Child reads an equation and types; the tens-digit pattern is never shown. Rating: flat.

## Objective
Child sees that +10 / -10 changes only the tens digit, by moving a ten on a hundred chart or in a tens-and-ones picture, then answers without the aid.

## Target experience
- Scene: reuse NumberLineScene (jump of ten) or a hundred-chart variant; if neither fits, extend CountersScene with ten-rods and unit cubes (new scene type only if needed, architect check).
- Interaction: touch once. A number shows as tens rods + ones cubes. Child taps "add a ten" / "take a ten" (one big button each) or drags one rod; the number updates live. Later rounds hide the aid and ask for the answer from 3 big number tiles.
- Ladder: L1 scaffolded, 10-60 +10 with rods; L2 -10 with rods, 20-90; L3 no rods, both operations, any 2-digit; L4 boundaries (90+10=100, 100-10, 10-10=0) and mixed order ("10 + 34").
- Seeded generator, >= 30 distinct items per level, no repeat in a session; replaces fixed bank.
- Distractors (3 tiles): +/-1 (ones digit changed), +/-20, digit swap (tens unchanged, ones +1 e.g. 23+10=24).

## Misconception feedback
- Answer changes ones digit: "Look at the tens. Which digit moves?" with the rod highlighted.
- Wrong direction on subtract: show the rod leaving, the number going down.
- 90+10 giving 910 or 90: show ten rods becoming a hundred.

## String keys (en + fr, no baked text)
activity.g1.tenMental.prompt.add; .prompt.sub; .btn.addTen; .btn.takeTen; .hint.tensDigit; .hint.direction; .hint.hundred; .feedback.correct; .feedback.tryAgain; .a11y.scene; .a11y.tile; .a11y.numberNow. French is about 30% longer; keep button labels to 2 words.

## Reduced motion / a11y
- Rod move and number change become an instant swap with a highlight outline when reduced motion is on.
- Targets >= 44px (buttons 56px). Scene aria-label announces "34, three tens and four ones"; live region announces new value. Spoken prompt through existing TTS, no long text.

## Acceptance
- Child performs the add/remove ten action in L1-L2; typed equation not shown as the only input.
- 4 levels, seeded, range 0-100, en and fr keys complete, tests for generator (distractors unique, never equal answer), coverage gate passes.

## Repos touched
- mathematics (syllabus-content-g1 content.ts, generator, strings), app (scene reuse/extension, strings), specs (spec note).
