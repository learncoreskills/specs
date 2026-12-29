# Brief: preschool-same-or-not (PK.NUM.7) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:158`, bank `src/banks/moreFewer.ts` (`buildSameOrNotBank`).
Repos: `subjects/mathematics` (bank, strings, `template-true-false` change), `app` (only if a scene needs tweaks).

## Current state
True/false template, 3 levels, counts 1–8 (L1, L2) and 1–10 (L3), ~100 items after dedupe. Two emoji rows are baked into
the prompt as text (fives joined by newlines), plus the sentence "They have the same number." / "Ils en ont autant."
Half true. Child reads a sentence and taps True/False; the only way to answer is to count both rows. Sibling
`preschool-which-has-more` already uses the `pick-group` scene; this one is the only activity covering "same", and the
reference's "by pairing objects up" is never done. Feedback is generic; screen readers read emoji noise. `template-true-false` has no scene support.

## Objective
Child decides "same number or not?" by matching objects one-to-one (or at a glance at small counts), not by reading a sentence.

## Target experience
- Reuse engine scene `counters` (display-only, two groups side by side, seeded `layoutSeed`); add it as an entry scene in
  `template-true-false` (`types.ts` EntryScene, `factory.ts`), like the multiple-choice pass-through. Ask `architect` to confirm placement.
- Answer controls: two big picture buttons "Same" (equals sign) / "Not same" (crossed equals), >=44px, replacing True/False wording.
- Ladder: L1 tidy rows, 1–5, differ by 3+, aligned one under the other · L2 scattered, 1–8, differ by 1–2 · L3 scattered, 1–10, differ by 1,
  different emoji per group. Keep 50/50 same/not-same, vary which side is bigger; >=5 seeded layouts per count.
- After every answer, show a pairing animation: a line joins each object of group A to one of group B; leftovers glow ("2 left over").
  Same: all pairs link and a tick shows. Wrong answers get the pairing replay, then retry.
- Optional "Pair them" helper button before answering (child taps pairs; free, no penalty). Pairing is the teaching method for PK.
- Misconception feedback: (a) judging by row length or spread when counts are equal (scattered vs tidy) -> pair lines;
  (b) off-by-one counts judged "same" -> highlight the single leftover; (c) different emoji judged "not same" -> note that the picture type does not matter.

## en + fr strings (keys, no baked text)
`sameOrNot.prompt` ("Same number?" / "Le même nombre ?"), `sameOrNot.same`, `sameOrNot.notSame`, `sameOrNot.pair`,
`sameOrNot.feedback.pairedSame`, `sameOrNot.feedback.leftover` (with count), `sameOrNot.feedback.spread`, `sameOrNot.feedback.kindDoesNotMatter`,
scene aria-labels with count and object ("3 stars, 4 apples" / "3 étoiles, 4 pommes"). French ~30% longer: check button fit.

## Reduced motion / a11y
Pairing lines drawn instantly (no sweep), leftovers shown by outline not pulse; the text prompt remains as screen-reader description
("Left group has 3 stars, right group has 4 apples"); buttons are labelled and not colour-only.

## Acceptance
No emoji text in prompts; scene renders for L1–L3; both buttons >=44px; pairing reveal works with reduced motion; all strings in en+fr;
deterministic seeds (no `Math.random()`); items 50% same; existing text fallback works for unknown scene types.
