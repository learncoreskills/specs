# Brief: preschool-facts-within-five (K.AS.5 / mathematics.P.45) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:606` (A69 "Quick Facts").
Repos: `subjects/mathematics` (bank `src/banks/numberFacts.ts` `buildFactsWithinFiveBank`, strings, numeric-answer template), `app` (scene reuse only).

## Current state
Numeric answer, 3 levels, 20 entries (before dedupe): L1 sums to 3 and take-aways from 3 (6 items), L2 sums 4-5 (7), L3 take away from
4-5 (7). Prompt is plain text only: "What is 2 and 1 more?" / "What is 4 take away 2?" (fr "Combien font 2 et 1 de plus ?"). No picture,
no manipulation, no aria scene, no teaching feedback; a child reads a sum and types a digit. Range is correct (all facts within 5 present
except 0 facts and 5+0 / 0+5 / 5 take 5). Only 1 item per fact, so no seed variety. Siblings: `preschool-act-out-add-take` (choose add or take),
`preschool-make-ten`, `preschool-how-many-left` (PK.AS.1). Coverage FULL (fluency row, range ok); format is flat text, reading-and-typing.

## Objective
Recall number facts within 5 quickly, with the picture of the story available as a safety net and fading away as fluency grows.

## Target experience
- Reuse scenes: `counters` (two colours for add: a red and b blue counters join in a tray; for take: a counters, b slide off) and
  `ten-frame` (5-frame variant) for the visual; answer via existing numeric keypad / number buttons 0-5.
- Flow L1: scene plays the join/leave action, child taps the total. L2: group shown for a moment then covered by a lid ("remember it"),
  child answers; lid lifts to confirm. L3: no scene, only the two groups' dot counts (fluency "flash"); fact families (2+3, 3+2, 5-2, 5-3) interleaved.
- Ladder: L1 totals <=3 with scene · L2 totals 4-5, scene covered after 2s · L3 take-aways from 4-5 plus 0 facts (n+0, n-n, 5-0), bare.
- Variants: >=3 seeded layouts/colour pairings per fact (`layoutSeed`), add and take both present at every level; dedupe stays.
- No written symbols (+, -, =) at PK; speech uses "and ... more" / "take away" only.

## Misconception feedback
- Answer = a (ignored b, or counted only first group): replay join, highlight the second group joining.
- Answer = a + b +/- 1 (counting-on slip): re-run Touch Once on the combined set, numbers shown.
- Answer = b on a take-away or a - b swapped to a + b: replay leaving counters, grey the gone ones.
- Wrong at L3: lid scene returns for one step ("look again"), then reveal; never a bare "try again".

## en + fr string keys (French ~30% longer, check button fit)
`factsFive.prompt.add` ("{a} and {b} more. How many?" / "{a} et {b} en plus. Combien ?"), `factsFive.prompt.take` ("{a}, take away {b}. How many left?" /
"{a}, enlève {b}. Combien en reste-t-il ?"), `factsFive.remember`, `factsFive.feedback.ignoredSecond`, `factsFive.feedback.offByOne`,
`factsFive.feedback.mixedOp`, `factsFive.feedback.reveal`, aria: scene description ("2 red and 1 blue counters, 3 in all" / fr), answer button "{n}".
Bank holds numbers only (a, b, op, answer); no baked English/French sentences.

## Reduced motion / a11y
Join/leave and lid animation replaced by instant state change under reduced motion; targets >=44px; screen reader reads
"2 and 1 more" and the result after the answer; text prompt fallback retained for unknown scene types.

## Acceptance
All facts within 5 (incl. zero facts) appear, add and take at every level; scene precedes the answer at L1-L2; strings en+fr tested;
deterministic seeds (no `Math.random()`); answers 0-5 only; `preschool-how-many-left` and `preschool-act-out-add-take` unchanged.
