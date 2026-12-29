# Brief: preschool-compare-groups (K.NUM.10) — REDESIGN

Decided 2026-10-03 by activity-auditor. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:564` (A63).
Repos: `subjects/mathematics` (bank `src/banks/countingSkills.ts` `buildCompareGroupsBank`, strings, template entry scene), `app` (scene tweaks only if needed).

## Current state
Competency `math.comparing-ordering.preschool-compare-groups` = `mathematics.P.34` = K.NUM.10 ("compare sets to 10, greater/less/equal").
Multiple choice, 3 levels, 24 hand-listed pairs (8 per level), deduped. L1 groups to 5 differing by 2+, L2 6-10 differing by 1-3,
L3 includes equal groups (5-5, 8-8, ...). Range and levels fit the row (FULL by range).
But the prompt is a long English/French sentence ("Is the apple group greater than, less than or equal to the star group?") with
emoji rows baked into the text, and the buttons are the words "greater than / less than / equal to". Vocabulary is Grade 1-2
level for a 4-5 year old; child reads and picks, no scene, no teaching feedback, no aria label. Distractors are just the other two
words (no misconception logic). Items are baked bilingual text, not keys.
Siblings: `preschool-which-has-more` (PK.NUM.7, pick-group scene) and `preschool-which-row-has-more` (conservation) cover
"more" by picking; `preschool-bigger-smaller-same` covers numerals. None covers the three-way greater/less/equal on groups by matching.

## Objective
Child matches two groups one-to-one and says which has more, fewer, or the same, up to 10.

## Target experience
- Reuse existing scenes (no new type): `counters` (two rows of counters, tap to pair each with its partner, unpaired ones glow) and
  `pick-group` for the L1 "which has more/fewer". Display-only entry scene in `template-multiple-choice` (shared with the
  flash-dots / bigger-smaller-same briefs; coordinate, ask `architect`).
- Ladder: L1 groups 1-5 gap >= 2, pick the group with MORE (pick-group) · L2 up to 10 gap 1-3, MORE and FEWER alternate ·
  L3 up to 10 with the pairing action, answer More / Fewer / Same as three icon buttons (arrow up, arrow down, equals) ·
  L4 "same" about 1/3 of items, includes 0 and near-equal pairs (9 v 10).
- Words "greater/less/equal" replaced by "more / fewer / the same" (kid vocabulary); keep numerals out until L3.
- >= 6 distinct seeded pairs per level, side of the larger group alternates, group colours/objects vary (apples, stars, fish); no `Math.random()`.
- Mastery 4/5 per level, then advance. Reward: existing Confetti.

## Misconception feedback
- Picked the longer/wider row (spacing trick): replay pairing, show equal counts "both 6".
- Said "same" for a near pair (7 v 8): pairing leaves one counter unpaired and glowing, "one extra".
- Said "more" for the group with bigger objects or colour: counters are identical size across items.
- Mixed up more/fewer: question word is bold and carries an icon, feedback restates "fewer = not as many".
Distractors are plausible choices from the above, never a random option.

## en + fr string keys (all in both locales, tested)
`compareGroups.q.more|fewer|same` ("Which group has MORE?" / "Quel groupe en a PLUS ?"; "...FEWER?" / "...MOINS ?"; "More, fewer or the same?" / "Plus, moins ou pareil ?"),
`compareGroups.opt.more|fewer|same` ("More / Fewer / The same", "Plus / Moins / Pareil"), `compareGroups.feedback.pairUp`,
`compareGroups.feedback.extra`, `compareGroups.feedback.sameCount`, `compareGroups.scene.aria` ("Left: 4 apples, right: 6 stars" / "Gauche : 4 pommes, droite : 6 étoiles"). French ~30% longer: check button fit.

## Reduced motion / a11y
Pairing lines drawn instantly, no glow pulse under reduced motion (static outline instead). Targets >= 44px. Scene aria-label gives
both counts; buttons have text plus icon; existing text prompt remains the fallback for unknown scene types.

## Acceptance
Pairing/visible groups for all levels; same items present; en+fr keys only, no baked emoji text; targets >= 44px; deterministic seeds;
`scripts/validate.ps1` passes; bank tests for A63 updated.
