# Brief: preschool-what-comes-next (grade P)

Decision: TWEAK. Refs: PK.ALG.1 (covered), K.ALG.1 (partial; continue only, no create/correct/name unit).

## Current state
- Plugin: createMultipleChoicePlugin, competency preschoolPatternsCompetency (mathematics.P.10).
- Bank: subjects/mathematics/packages/syllabus-content-p/src/banks/patterns.ts (buildWhatComesNextBank).
- Levels: L1 AB, L2 AAB/ABB, L3 ABC. 8 shape-distinct symbols x 3 steps x 2 lengths, deduped (hundreds of seeded items).
- Distractors: other pattern symbols plus unrelated filler, up to 3. Good (no odd-one-out guess).
- The pattern is baked as emoji text inside the question string; the prompt is text plus 3 emoji buttons.
- Siblings: preschool-pattern-translate (K.ALG.2). No sibling creates, corrects or names the unit.

## Objective
Child continues the pattern by doing: the pattern shows as a visual row of tiles with an empty slot, and the child fills the slot.

## Target experience
- Keep the MC template and bank logic. Render the pattern as a tile row (reuse the existing engine scene or sequence type in app/apps/web/src/activity-engine/scenes/ before adding anything). Show the slot as a dashed box.
- Tap or drag the chosen tile into the slot. Options are large emoji tiles, >=44px (aim 64px).
- Ladder stays L1 AB, L2 AAB/ABB, L3 ABC. Add an L1 start with 2 full units and a gentle first item.
- Keep the question short: "What comes next?" / "Quelle forme vient ensuite ?".

## Misconception feedback (teaching, not only wrong)
- Chose the symbol that was just shown (repeat last): replay the row, pulse each unit with a bracket, "Look at the pattern: it goes red, blue, red, blue."
- Chose an unrelated symbol: "That one is not in this pattern."
- On any miss, highlight the repeating unit, then re-offer the slot.
- Correct: the tile lands, then the whole row plays once with a soft beat.

## String keys (en + fr, no baked text)
- patterns.next.prompt
- patterns.next.slotLabel (aria: empty spot in the pattern)
- patterns.next.optionLabel (aria: "{symbol}, choice")
- patterns.next.hintRepeat
- patterns.next.hintNotInPattern
- patterns.next.correct
- Emoji names for aria labels (tile.circle, tile.square, tile.triangle, tile.star, tile.heart, tile.moon, tile.apple, tile.fish) in en + fr. French runs about 30% longer, so allow wrapping.

## Reduced motion / a11y
- Under prefers-reduced-motion, no drag arc or pulse. The tile appears in the slot and the unit bracket is static.
- Screen reader reads the sequence ("circle, square, circle, square, empty spot").
- The tap path must work without drag. Do not rely on colour alone (symbols already differ by shape).

## Acceptance
- No emoji row inside the prompt string. The pattern is rendered as tiles.
- Every wrong answer gives a hint specific to the mistake.
- Bank tests pass (no duplicate items, answer is never in the distractor list, L1-L3 counts unchanged).
- en and fr keys are complete and the i18n check passes.
- The target size and reduced-motion checks pass.

## Repos touched
- subjects/mathematics (patterns.ts, content.ts, string files)
- app (scene rendering and feedback, only if no existing scene fits)
- specs (this brief)
