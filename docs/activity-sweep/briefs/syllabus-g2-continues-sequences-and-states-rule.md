# Brief: syllabus-g2-continues-sequences-and-states-rule (G2, ref G2.ALG.2)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, static bank of 6 items in syllabus-content-g2/src/content.ts:1727 (3 tagged grade 1, 3 grade 2).
- Prompts are text ("What is the rule? 50, 45, 40, 35") with 3 text buttons. No scene, no seeded generation, no teaching feedback.
- Range: steps +10, +5, +3, x100, -5, -3 only. Reference asks for +-2, 3, 5, 10, 100, missing terms, stating the rule.
- Distractors are mostly arbitrary (310, 35, 45); few encode a misconception.
- Sibling: no other G2 sequence activity. G1.ALG.3 (G1) is separate. Row is PARTIAL/THIN.

## Objective
Child continues a skip-count sequence, fills a missing term, and picks the rule by acting on it, across steps 2, 3, 5, 10, 100, up and down.

## Target experience
- Scene: reuse NumberLineScene (activity-engine/scenes). Frog/bug hops along a line; the child taps or drags to place the next landing spot(s). Stepping tiles (CountersScene) as fallback.
- Three modes, one plugin, seeded generator (start, step, direction, length 4-6, hidden index):
  1. Continue: tap the next hop landing spot (2 terms hidden at higher levels).
  2. Missing term: fill the gap in the middle of the hops.
  3. Rule: after the hops, pick a rule chip from 3 ("+5", "+10", "-5") with big icons; the hops replay on the right answer.
- Ladder: L1 +-2/5/10 from small starts, one blank at the end; L2 +-3, +-10 across 100, middle gap; L3 +-100, two blanks, rule choice; L4 mixed with rule stated first.
- 40+ distinct seeded items per level, no repeats within a session.

## Misconception feedback
- Wrong gap size (off-by-one hop): replay hops and show each jump's +N label ("Count the jumps, not the numbers").
- Wrong direction: highlight the arrow pointing down ("The numbers get smaller, so subtract").
- Mixed step (rule = +10 picked for +5): show the two hops side by side.
- Never red-flash only; always show the corrected hop.

## String keys (en + fr, no baked text)
seq.prompt.continue, seq.prompt.missing, seq.prompt.rule, seq.rule.add, seq.rule.sub (with {n}), seq.hint.countJumps, seq.hint.direction, seq.hint.stepSize, seq.correct, seq.aria.line, seq.aria.hop, seq.aria.ruleChip. French ~30% longer; keep each under 40 chars.

## Reduced-motion / a11y
- prefers-reduced-motion: hops snap with a highlight instead of animation; hint shown as a static +N label.
- Targets >=44px; landing spots keyboard-focusable; aria-label per spot ("after 30, hop of 5"); rule chips are buttons with text plus icon.

## Acceptance
- No text-only quiz items remain; en+fr keys complete; all steps in the reference range generated; each ladder level tested for uniqueness and correct answer; mastery signal unchanged; validate.ps1 ALL PASS.

## Repos touched
mathematics (syllabus-content-g2, template), app (scene tweaks if rule chip needed), specs (this brief).
