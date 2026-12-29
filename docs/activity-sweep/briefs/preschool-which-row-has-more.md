# Brief: preschool-which-row-has-more (grade P)

Decision: REDESIGN. Reference rows: PK/K conservation (mathematics.P.28 = K.NUM.4 "count doesn't change when rearranged"). Coverage PARTIAL.

## Current state
- Plugin: createMultipleChoicePlugin in syllabus-content-p/src/content.ts:331; bank syllabus-content-p/src/banks/conservation.ts (buildWhichRowHasMoreBank).
- 15 items max: n=2..6, L1 aligned equal rows, L2 staggered equal rows, L3 length trap (spread row has n-1, tight row has n). Many dedupe-collapse risks; only 3 answers ever (Same / Top / Bottom).
- Rows are emoji strings in the prompt text, with text options "Top row / Bottom row / Same". Child reads and picks a button. No scene, no feedback teaching, L1/L2 answer is always "Same" (guessable), no "one row clearly has more" with different counts at L1.
- Sibling "preschool-still-the-same" (true/false) is the same competency, same text format; not a manipulation.

## Objective
Child sees two rows of real objects and taps the row with more (or "same"), then proves it by pairing/counting. Conservation: spacing does not change quantity.

## Target experience
- Scene: reuse PickGroupScene (tap one of two groups) plus a "Same" button; reveal step reuses CountersScene / CountPathScene to line items up one to one (draw pairing lines) as feedback.
- Ladder: L1 two tight rows, counts differ by 2+ (answer a row) and some equal; L2 equal counts, one row spread out (answer Same); L3 trap: longer row has fewer, differ by 1; L3b row of one object type spread vs tight row of more.
- Variety: seed picks counts 2-8, answer position, object type (4+ emoji/art), orientation; answers balanced across Top/Bottom/Same (about 1/3 each).
- Variants: tap, then "Check" animates pairing: matched items glow, leftover item bounces.

## Misconception feedback
- Chose the longer row when it has fewer: "Longer is not more. Let us match them up." with pairing animation showing the leftover on the other row.
- Chose a row when equal: "Moving things apart does not add any. Match them: same!"
- Chose Same when counts differ: show the unmatched object highlighted.

## String keys (en + fr, no baked text)
activity.whichRowHasMore.prompt (Which row has more? / Quelle rangée en a le plus ?), .rowTop, .rowBottom, .same (Same / Pareil), .check, .fb.longerTrap, .fb.spreadSame, .fb.leftover, .fb.correct, .a11y.row (Row of {n} {object} / Rangée de {n} {objet}), .a11y.sameButton. Keep FR about 30% longer; short sentences.

## Reduced motion / a11y
- Pairing animation becomes static lines drawn instantly plus highlighted leftover; no bouncing.
- Targets >= 44px (rows are full-width tap zones, Same button 56px). aria-labels describe the count per row (not the length); optional audio prompt for the question.

## Acceptance
- No emoji strings in the prompt; items rendered as scene sprites; >= 30 distinct seeded items, balanced answers.
- L3 always includes longer-but-fewer case; counts differ by 1 there.
- Each wrong answer gets targeted EN/FR feedback; tests for bank balance, no duplicates, en/fr key parity.
- Consider merging with preschool-still-the-same visual language.

## Repos touched
subjects/mathematics (syllabus-content-p bank + content.ts, maybe new template/scene data), app (activity-engine scene reuse/reveal step, i18n en/fr).
