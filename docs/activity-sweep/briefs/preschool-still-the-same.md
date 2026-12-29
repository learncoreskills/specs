# Brief: preschool-still-the-same (K.NUM.4 conservation, via mathematics.P.28) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:324`, bank `src/banks/conservation.ts` (`buildStillTheSameBank`).
Repos: `subjects/mathematics` (bank, strings, `template-true-false` scene support), `app` (counters scene gains a "transform" step).

## Current state
True/false template, 3 levels, counts 2-6, ~15 items. Two emoji rows baked into the prompt as text (spacing made with EM spaces), then the sentence
"The two rows still have the same number." L1 only spread (always true), L2 mix, L3 "One more was added after the claim" (English/French text baked in the prompt).
Level 1 is 100% true, so tapping True always wins. The child reads and guesses; nothing visibly moves, so the core of conservation (watching a
transformation and knowing the count stays) is missing. Screen readers read emoji noise. Generic feedback. Sibling `preschool-which-row-has-more`
(same competency) is also text/emoji MC; it gets its own sweep.

## Objective
Child watches one row being spread, squeezed, or changed, then decides "same number or not?", and confirms by pairing objects one-to-one.

## Target experience
- Reuse engine scene `counters` (two groups, seeded `layoutSeed`) as an entry scene in `template-true-false` (`EntryScene` in `types.ts`, `factory.ts`).
  Add one scene option `transform: "spread" | "squeeze" | "add" | "remove"`: the bottom row slides apart (or one object drops in/out) while the top row stays. Ask `architect` to confirm placement.
- Buttons: big picture buttons "Same" (equals sign) / "Not same" (crossed equals), >=44px, replacing True/False wording.
- Ladder: L1 spread/squeeze only, 2-5, mostly equal but 30% one item added/removed in view; L2 spread/squeeze 2-8 with different emoji per row, 50/50;
  L3 the row is hidden by a cloth/cover during the change (add or remove one hidden), 3-10. Keep 50/50 same/not-same at every level; >=4 seeded layouts per count.
- After the answer: pairing replay, a line joins each object of the top row to the bottom row; a leftover glows ("1 left over"). Wrong answer: replay, then retry.
- Optional "Pair them" helper before answering (free).
- Misconceptions: (a) longer row = more -> pair lines show equal count; (b) denser row = more; (c) one added/removed unseen under the cloth judged "same" -> show the leftover; (d) different emoji judged "not same".

## en + fr strings (keys, no baked text)
`stillTheSame.prompt` ("Same number now?" / "Toujours le même nombre ?"), `.same`, `.notSame`, `.pair`, `.watch`, `.cover`,
`.feedback.pairedSame`, `.feedback.longerNotMore`, `.feedback.leftover` (with count), `.feedback.addedHidden`, `.feedback.kindDoesNotMatter`,
scene aria-labels ("Top row 4 stars, bottom row spread out, 4 apples" / "Rangée du haut : 4 étoiles, rangée du bas espacée : 4 pommes"). French ~30% longer: check button fit.

## Reduced motion / a11y
No sliding when reduced motion: show before and after side by side ("Before"/"After") with static pairing lines; leftovers outlined, not pulsing.
Screen-reader text describes before, change, and after in words. Buttons are labelled, not colour-only.

## Acceptance
No emoji in prompts; transform scene renders L1-L3; both buttons >=44px; reduced-motion version works; all strings in en+fr; deterministic seeds
(no `Math.random()`); each level ~50% same; fallback to text for unknown scene types; tests updated (`tests/still-the-same.test.ts`).
