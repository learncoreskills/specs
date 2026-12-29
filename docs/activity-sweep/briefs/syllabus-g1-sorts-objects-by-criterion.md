# Brief: syllabus-g1-sorts-objects-by-criterion (G1, G1.DAT.1)

Decision: REDESIGN (no NEW rows).

## Current state
- Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:855, createMultipleChoicePlugin, static bank.
- Bank: 6 items total, only 3 are grade 1 (colour, shape, plant type). Each is a long prose prompt
  ("A red circle and a red square are in one group...") with 3 text buttons "Sorted by X".
- No visual scene, no sorting action, one criterion only, no Venn/Carroll, no seeded variety
  (10-question session repeats the same 3 items). Child reads and picks a button.
- Coverage of G1.DAT.1 ("one or two criteria, simple Venn/Carroll, explains the rule"): partial.
  One criterion covered by reading; two criteria and Venn/Carroll layouts uncovered. The preschool
  sibling (preschool-sorting, PK.DAT.1) covers one-attribute sorting at PK; G1 sibling pictogram is DAT.2.
- Rating: flat.

## Objective
Child physically sorts objects into labelled regions by a rule, then names or picks the rule.

## Target experience
- Reuse the existing PickGroupScene / drag-or-tap-to-bin pattern in app/apps/web/src/activity-engine/scenes/
  (extend with 2 bins; add a 2x2 Carroll grid layout and a 2-circle Venn as bin layouts, not a new scene type).
- Item generator seeded: attributes colour (red/blue/yellow/green), shape (circle/square/triangle/star), size (big/small).
  Objects drawn as SVG, no baked text.
- Ladder: L1 sort 6 objects into 2 bins by a shown rule icon (colour). L2 same, rule hidden: sort the first
  two, then pick the rule (3 icon buttons). L3 other attributes (shape/size) with distractor attribute varied.
  L4 Carroll grid, two criteria (e.g. red? / circle?). L5 Venn with overlap, and "which rule?" for two criteria.
- Touch once: tap object, then tap bin (or drag); targets >=44px; wrong placement bounces back with a hint.
- Variants: >=30 distinct seeded items per level; shuffle bin sides and object order.

## Misconception feedback
- Mixed attribute sort (item fits rule by another attribute): highlight both objects' shared attribute, "These two are both ___."
- Picks size when shape was the rule: show the size varying inside a bin ("These are big and small, so it is not size.").
- Venn overlap item placed in one circle only: pulse the overlap and say it fits both rules.

## String keys (en + fr required, short for G1)
activity.sorts.prompt.sortColour, .sortShape, .sortSize, .whichRule, .carrollPrompt, .vennPrompt,
activity.sorts.rule.colour, .shape, .size, .both, .neither,
activity.sorts.hint.sameAttribute, .notSize, .notColour, .notShape, .overlap,
activity.sorts.feedback.correct, .tryAgain, activity.sorts.aria.bin, .object, .carrollCell, .vennOverlap.
Colour/shape/size attribute names via keys; French ~30% longer, check bin label wrap.

## Reduced motion / a11y
- prefers-reduced-motion: no bounce or pulse, use instant snap and outline highlight.
- Each object has aria-label ("big red circle"), bins labelled with their rule, live region announces placement.
- Keyboard: focus object, Enter, arrow to bin, Enter. Do not rely on colour alone (add shape/pattern fill).

## Acceptance
- Child sorts by action in >=4 of 5 levels; no prose prompt >12 words.
- 200 seeds give deterministic, distinct sessions; both languages complete.
- Two-criteria Carroll/Venn levels reachable at G1; G2 keeps old bank range via harder levels.
- Mastery signal and plugin id/competency wiring unchanged (existing test updated).

## Repos touched
- mathematics (syllabus-content-g1 plugin + tests, strings), app (activity-engine scene layouts, i18n), specs (this brief).
