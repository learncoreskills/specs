# Brief: preschool-number-hunt (PK.NUM.6, partly K.NUM.7) — TWEAK

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:130`, bank `src/banks/numberHunt.ts`.
Repos: `subjects/mathematics` (bank, strings), `app` only if the numeral tile styling needs a CSS tweak.

## Current state
Multiple choice, 3 levels, ~75 items: prompt "Find 3." / "Trouve le 3." plus 4 plain text numeral buttons.
L1 numerals 1-5, L2 0-9 (zero first appears), L3 0-9 with look-alike distractors (`CONFUSABLE`: 6/9, 2/5, 3/8, 1/7...).
Item count and distractor logic are good. Weak points: the target is itself a digit in text, so the child can match shapes
without knowing the numeral NAME (PK.NUM.6 says "names the written numerals"); no number word, no audio/word cue;
no scene; feedback is the generic right/wrong; no teaching when a look-alike is chosen. Rating: flat.
Matching a numeral to a set is covered by sibling `preschool-show-the-number` (K.NUM.7), zero by `preschool-zero`, so no NEW.

## Objective
Child connects the numeral shape to its name (and its size), not just shape-matches.

## Target experience (keep MC format, no new scene type)
- Prompt shows the number WORD big, not the digit: "Find three." / "Trouve le trois." with a small dot-strip hint (counters) at L1 only.
- Options are large numeral tiles (>=64px font, >=44px target, 2x2 grid), not text buttons.
- Ladder: L1 1-5, word + dot hint, easy distractors | L2 0-9, word only | L3 0-9, look-alike distractors, no hint,
  word shown in the other style (digits in an alternative font) to stop memorising one glyph shape.
- Misconception feedback on a look-alike pick: names the confusion ("That is 6. The 9 has its tail down." / "C'est le 6. Le 9 a sa queue vers le bas.")
  then reveals the correct tile with its dots.
- Keep deterministic seeded variants, 2-3 per target per level; reward via existing Confetti.

## en + fr string keys
`numberHunt.prompt` (with `{word}`), `numberHunt.word.0`..`numberHunt.word.9`, `numberHunt.feedback.lookalike` (with `{picked}`,`{target}`),
`numberHunt.feedback.generic`, `numberHunt.tile.aria` ("number {n}" / "le nombre {n}"). Number words: zero, one..nine / zéro, un..neuf.
French is ~30% longer: check the prompt wraps in a 360px viewport.

## Reduced motion / a11y
No tile animation under reduced motion (render final state). Each tile has an aria-label with the number; the dot hint is
`role="img"` with a count label. Contrast >=4.5:1 on tiles.

## Acceptance
Prompt never shows the target digit; all strings present in en+fr (tested for both locales); no duplicate options per entry
(`mcEntry` still enforces); look-alike feedback fires for every `CONFUSABLE` pair; existing `number-hunt.test.ts` updated and
coverage gate passes; targets >=44px.
