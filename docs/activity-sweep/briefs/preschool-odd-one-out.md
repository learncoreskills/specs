# Brief: preschool-odd-one-out (grade P) — REDESIGN

Decision: REDESIGN. Refs: PK.DAT.1 (mathematics.P.21). Coverage PARTIAL.

## Current state
- createMultipleChoicePlugin, bank `syllabus-content-p/src/banks/sorting.ts` (`buildOddOneOutBank`), ~20 items (6 L1 colour, 6 L2 shape, 5 L3 size).
- Item is a text prompt of emoji glyphs + "Which one does NOT belong?" and 3 glyph buttons. Child reads and picks a button.
- L3 size is faked by doubling the glyph; filler glyphs differ in colour AND size, so the odd one is ambiguous. L1/L2 are only 3 items; 3 colours/3 shapes; very few distinct seeds.
- Prompt text is baked into the bank strings (en/fr inline), no feedback explaining the rule.
- Reference PK.DAT.1 asks to sort by colour, shape or size AND say the rule. Sorting into groups is not covered by any sibling; `preschool-name-the-group` covers naming the rule only (competency has no ref id).

## Objective
Child finds the item that breaks a single-attribute pattern by tapping it in a visual scene, then sees/hears the rule.

## Target experience
- Reuse scene type `PickGroupScene` (app/apps/web/src/activity-engine/scenes/) or add a `PickOddScene` variant: 4-5 real drawn shapes (SVG, true size and colour, no emoji), one differs on exactly one attribute. Tap the odd shape directly (touch-once).
- Ladder: L1 colour (3 same + 1 diff, 2 colours); L2 shape (colour held constant); L3 size (true scaled SVG, colour/shape held constant); L4 4-5 items, distractor attributes vary but irrelevant (e.g. colour varies, shape is the rule).
- Seeded generator: pick rule attribute, 2 values, count 4-5, random odd position -> >40 distinct seeds per level. Shuffle position.
- Optional L5 (PK.DAT.1 sort): drag/tap each object into 2 labelled colour/shape bins.
- Feedback on wrong tap: highlight the tapped item and say "These are all red. This one is blue." (rule-named). Correct: odd item bounces out, rule spoken ("The others are all squares").
- Misconception distractors: tapping the item that differs in an irrelevant attribute (a different colour when the rule is shape) -> feedback "Look at the shape, not the colour".

## Strings (en + fr, keys, no baked text)
oddOneOut.prompt, oddOneOut.promptSize, oddOneOut.rule.colour, oddOneOut.rule.shape, oddOneOut.rule.size, oddOneOut.fb.correct, oddOneOut.fb.wrongIrrelevantAttr, oddOneOut.fb.wrongSameGroup, oddOneOut.aria.item (colour, shape, size placeholders), colour/shape/size noun keys. Keep each <=8 words; French ~30% longer, check wrapping.

## a11y / motion
- Targets >=44px (aim 72px), spacing >=12px. aria-label per shape ("large red circle"); announce result via live region. Prompt read aloud (TTS) for pre-readers.
- prefers-reduced-motion: no bounce; use outline + static highlight instead.

## Acceptance
- No emoji glyph prompts; en/fr key parity test passes; each level yields >=40 distinct seeds; odd item unique on exactly one attribute (unit test); size level uses scaled shapes only.
- Wrong-tap feedback names the rule; reduced-motion path covered by test; validate.ps1 ALL PASS.

## Repos touched
mathematics (syllabus-content-p bank/generator + tests + locale strings), app (scene + engine registration + locale), specs (activity-sweep tracker).
