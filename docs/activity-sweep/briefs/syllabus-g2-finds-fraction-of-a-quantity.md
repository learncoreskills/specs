# syllabus-g2-finds-fraction-of-a-quantity

Decision: REDESIGN (reading-and-picking text quiz -> counters manipulation). Grade 2. Refs: G2.FR.3 (also touches G1.FR.2, G3.FR.7).

## Current state
- `createNumericAnswerPlugin` (template-numeric-answer), bank of 6 hardcoded text prompts in
  `subjects/mathematics/packages/syllabus-content-g2/src/content.ts:1600`.
- Items: 1/2 of 8, 1/3 of 6, 1/2 of 10 (tagged grade 1), 1/4 of 12, 3/4 of 12, 3/4 of 8 (grade 2).
- Child reads "What is 1/4 of 12?" and types a number. No visual, no objects, no teaching feedback.
- Reference says "with objects"; coverage of G2.FR.3: PARTIAL (right numbers, no objects; 1/3 of 6 only
  non-sharing-friendly thirds item; no 2/3, no thirds of 9/12). Siblings (equal shares, notation,
  counting in fractions) do not cover quantity.

## Objective
Child shares a set of counters into equal groups, then takes the right number of groups to find 1/b
and a/b of a quantity (b in 2,3,4; sets up to 12).

## Target experience
- Reuse `CountersScene.tsx` (plus `PickGroupScene.tsx` for selecting groups); no new scene unless
  grouping needs drag zones, then extend CountersScene with `groups: n`.
- Step 1: N counters appear; "Share them into 3 equal groups" - child drags/taps counters round-robin into
  n trays (touch-once: tap a tray to deal one counter).
- Step 2: child taps the groups that make the fraction (1 tray for 1/3, 3 trays for 3/4); count total shown.
- Ladder: L1 1/2 of 4-10 (even); L2 1/4 and 1/3 of 8/12/6/9/12; L3 non-unit 2/3, 3/4 of 6/8/12;
  L4 unit fraction without the tray hint (child partitions alone, then answers by number pad).
- Seeded generator: denominator in {2,3,4}, whole = denominator x k (k 1..4), numerator 1..b-1;
  at least 20 distinct items; no repeats in a session.

## Misconception feedback
- Answers N/b (unit fraction used for non-unit): show the one tray, "That is 1 group; you need 3 groups".
- Answers the denominator or whole (e.g. 12 or 4 for 1/4 of 12): replay sharing, "4 groups, how many in each?".
- Unequal groups: tray highlights uneven counts, "Make every group the same".
- Subtracting (12 - 4): show the groups, not a take-away.

## Strings (en + fr, keys only, no baked text)
fractionQty.prompt.share (params n,groups), fractionQty.prompt.take (params a,b), fractionQty.prompt.howMany,
fractionQty.hint.equal, fractionQty.hint.groupsNeeded, fractionQty.hint.eachGroup,
fractionQty.feedback.correct (params a,b,whole,result), fractionQty.feedback.unitOnly,
fractionQty.feedback.wholeOrDenominator, fractionQty.aria.tray (params i,count), fractionQty.aria.counter,
fractionQty.aria.scene. French ~30% longer; keep each prompt under 8 words.

## Reduced motion / a11y
- Counter dealing animation replaced by instant placement with a count pulse off; no motion needed to
  succeed. Trays and counters >=44px, aria-labels with group counts, number pad keyboard accessible.

## Acceptance
- Bank replaced by seeded generator (>=20 distinct items), levels L1-L4 recorded, grade 1 items kept as L1.
- Every item uses counters/trays; no text-only item. en and fr keys complete; parity test passes.
- Misconception feedback above wired; reduced-motion path tested; `scripts/validate.ps1` ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-g2, template-numeric-answer or new fractions-of-set config),
app (activity-engine CountersScene), strings en/fr.
