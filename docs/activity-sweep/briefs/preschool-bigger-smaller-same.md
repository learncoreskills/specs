# Brief: preschool-bigger-smaller-same (K.NUM.11) — REDESIGN

Decided 2026-10-03 by activity-auditor. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:172` (A08, E14 B).
Repos: `subjects/mathematics` (bank `src/banks/compareNumerals.ts`, strings, template scene types), `app` (scene tweaks only if needed).

## Current state
Competency `math.comparing-ordering.preschool-compare-numerals` = `mathematics.P.35` = K.NUM.11. Multiple choice, 3 levels.
L1 numerals 1-5, L2 0-10: em-space-separated text pair, "Which is BIGGER/SMALLER?", answer buttons are the two numerals.
L3: "Is the first bigger, smaller or the same?" with Bigger/Smaller/Same buttons, pairs differ by 0-3 (0-10).
The reference row is covered by range (FULL), but the child only reads digits and picks a button: no quantity, no scene, generic
feedback, no aria label. Levels 1-2 duplicate the sibling `preschool-bigger-number` (same competency, same kind of item).
Sibling `preschool-which-has-more` (PK.NUM.7/K.NUM.10) already does quantity comparison through the `pick-group` scene.
The L3 "same" idea (equality of numerals) is the only unique value here, and "first vs second" wording is abstract for ages 4-5.

## Objective
Child links numerals to quantity: decides which numeral is greater/smaller/equal by seeing both amounts, then the numeral.

## Target experience
- Reuse existing engine scenes (no new scene type): `ten-frame` (two frames side by side, numeral under each) and `number-line`
  (two numeral markers, the bigger one lies further right). Display-only entry scenes in `template-multiple-choice`
  (`EntryScene`, `factory.ts`), same template change as the flash-dots brief; coordinate, do not duplicate. Ask `architect` first.
- Ladder: L1 numerals 1-5 with ten-frames shown, gap >= 2 · L2 0-10 ten-frames, gap 1-3 · L3 numerals only on number line,
  0-10, gap 1-3 · L4 "same" appears: Bigger / Smaller / Same as three picture-labelled buttons (arrow up, arrow down, equals),
  about 1/3 of items equal. Question names the LEFT numeral in a word-light way ("Left: bigger?") or highlights it, never "the first".
- BIGGER and SMALLER alternate; correct side alternates; >= 5 distinct seeded pairs per level; seeded, no `Math.random()`.
- Mastery 4/5 per level, then advance. Reward: existing Confetti.

## Misconception feedback
- Chose the numeral that "looks bigger" or is on the right: show both ten-frames and fill the difference in colour ("7 has 2 more").
- "Same" chosen for close pairs (e.g. 6 vs 7): lay the frames side by side and match dots one to one, highlight the extra dot.
- Chose Bigger for 0 vs 1 type pairs: empty frame shown explicitly for 0.
Distractor for 2-option items is the other numeral; for L4 the third option is a plausible neighbour, never a random pick.

## en + fr string keys (all must exist in both locales, tested)
`compareNum.q.bigger` ("Which is BIGGER?" / "Lequel est PLUS GRAND ?"), `compareNum.q.smaller`, `compareNum.q.same`
("Bigger, smaller or the same?" / "Plus grand, plus petit ou pareil ?"), `compareNum.opt.bigger|smaller|same`
("Bigger / Smaller / Same", "Plus grand / Plus petit / Pareil"), `compareNum.feedback.moreBy`, `compareNum.feedback.matchUp`,
`compareNum.feedback.zero`, scene aria labels ("Left: 3, right: 5" / "Gauche : 3, droite : 5"). French ~30% longer: check button fit.

## Reduced motion / a11y
No fill animation under reduced motion (frames shown in final state). Targets >= 44px. Scene aria-label states both numbers
and counts; buttons carry text plus icon. Text fallback (current em-space prompt) stays for unknown scene types.

## Acceptance
Both quantities visible for L1-L3; "same" items present; all strings in en+fr; targets >= 44px; deterministic seeds;
`scripts/validate.ps1` passes; bank tests in `tests/banks.test.ts` (A08) updated.
