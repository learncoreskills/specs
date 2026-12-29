# syllabus-g2-adds-subtracts-multiples-of-10 (G2.MM.2)

Decision: REDESIGN

## Current state
- createNumericAnswerPlugin with a fixed bank of 6 text prompts ("46 + 30 = ?"), 3 tagged grade 1, 3 grade 2.
- Identical en/fr strings, no scene, no feedback beyond right/wrong, no seeded generation (only 6 items, repeats fast).
- Range: tens to 100 only; no crossing 100 limit, no "?" in other positions, no word context.
- Reference G2.MM.2 (46+30, 90-40): numbers are covered but only as read-and-type. Siblings (uses-number-facts-to-10) cover the fact bridge, not this row.

## Objective
Child sees that adding/subtracting tens changes only the tens digit, by hopping/stacking tens, then answers mentally.

## Target experience
- Scene: reuse NumberLineScene (0-100, jump arcs of 10) with a hundred-chart/base-ten rods fallback (CountersScene, tens rods).
- Interaction: tap the number line to make N hops of 10 from the start (start dot shown); the landing point is the answer. Ladder: L1 multiple +/- multiple (30+20, 70-40); L2 two-digit +/- tens, no crossing (46+30, 83-50); L3 crossing hundred or missing-number (58+40, ?+30=80), then mental typing with no hops, scene as hint only.
- Seeded generator: start 10-99, tens 1-9, results 0-100 (L3 up to 100), >=40 distinct items; subtraction results >=0.
- Variants: story ("Mia has 46 stickers, gets 3 packs of 10"), bare equation, missing addend.

## Misconception feedback
- Units digit changed (46+30=79 or 16): replay hops, highlight the unchanged 6.
- Added the digits as ones (46+30=49 / 52): show 3 hops of 10 vs 3 hops of 1.
- Wrong tens count after subtracting (83-50=43/13): animate 5 hops back, tens digit 8 to 3.

## String keys (en + fr, ~30% longer fr)
activity.addsubtens.title, .prompt.add, .prompt.sub, .prompt.missing, .story.stickers, .story.marbles, .hint.hops, .hint.tensOnly, .feedback.correct, .feedback.unitsSame, .feedback.countTens, .feedback.hopBack, .a11y.line, .a11y.hop, .a11y.landed

## Reduced motion / a11y
- Hops appear as static stepped markers with no arcs; sound optional.
- Targets >=44px; number line tick labels announced by screen reader ("40, 50, 60"); aria-live for hop count and landing value.
- Keyboard: arrow keys add/remove a hop.

## Acceptance
- >=40 seeded distinct items across 3 levels; grade tags correct (G1-level items move to a G1 sibling or L1).
- Child-visible text <=8 words per prompt; en and fr parity test passes.
- Wrong answers trigger the matching misconception feedback; coverage gate passes.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts, bank, i18n), app (NumberLineScene hop mode, activity-engine config).
