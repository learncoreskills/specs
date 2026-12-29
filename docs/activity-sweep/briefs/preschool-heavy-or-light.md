# Brief: preschool-heavy-or-light (PK.MEA.2, PK.MEA.1) — TWEAK

Decided 2026-10-03 by activity-auditor. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:235` (A17, E25 B).
Repos: `subjects/mathematics` (bank `src/banks/measurement.ts`, strings), `app` (only if a display-only scene is added).

## Current state
Competency `preschoolDirectComparisonCompetency` = `mathematics.P.12` = PK.MEA.2 (shared with longer-or-shorter, holds-more).
Multiple choice, 42 items: 8 emoji weights (feather, mouse, apple, cat, bike, car, elephant, ship), pairs by rank gap
L1 4-7 (20 items), L2 gap 3 (10), L3 gap 2 (12). Question "Which is HEAVIER/LIGHTER?" alternates; options are the two emoji.
Pairs of items 2+ ranks apart only, so the answer is unambiguous. Distractor is the other item (correct for a 2-option task).
Weakness: pure recall of world knowledge, no scene, no teaching feedback, text prompt, em-space layout, no aria label.
PK.MEA.2 weight half is covered (length: sibling longer-or-shorter). PK.MEA.1 (heavy/light vocabulary) partly. PK.MEA.3 not here.

## Objective
Child judges weight by reasoning about size/material and sees the consequence (balance tips), then names heavy/light.

## Target experience
- Keep multiple-choice template; add a display-only entry scene (same `EntryScene` mechanism as the flash-dots / compare briefs;
  ask `architect`): two emoji on a seesaw/balance at rest. Child taps the heavier (or lighter) one. On answer the balance tips
  to show the true result. No new scene type if an existing one cannot carry it; fall back to the text prompt.
- Ladder: L1 gap 4-7 (keep) · L2 gap 3 · L3 gap 2 · L4 (optional) same-size-different-weight pairs (balloon vs rock) added later.
- Keep alternation of HEAVIER/LIGHTER and left/right placement; seeded, no `Math.random()`; >= 5 distinct items per level (met).
- Mastery 4/5 per level. Reward: existing Confetti.
- Prompt becomes spoken/icon-led ("Tap the heavy one" with a weight icon); text <= 5 words.

## Misconception feedback
- Chose the bigger-looking item as heavy when it is light (balloon-like cases): tipping balance shows the small one is lower.
- Chose heavier for LIGHTER (negation slip): highlight the question word and replay the tip.
- Wrong pick on L3 (cat vs bike): show the tip plus the words "heavier / lighter" under each side.

## en + fr string keys (all in both locales, tested)
`heavy.q.heavier` ("Tap the HEAVIER one" / "Touche le PLUS LOURD"), `heavy.q.lighter` ("Tap the LIGHTER one" / "Touche le PLUS LÉGER"),
`heavy.feedback.tip` ("The heavy side goes down" / "Le côté lourd descend"), `heavy.feedback.lighterUp`
("The light side goes up" / "Le côté léger monte"), `heavy.scene.aria` ("Balance: {a} on the left, {b} on the right" /
"Balance : {a} à gauche, {b} à droite"), item names for each emoji (`heavy.item.feather|mouse|apple|cat|bike|car|elephant|ship`).
French ~30% longer: check button fit.

## Reduced motion / a11y
Tip animation replaced by a static tilted final state under reduced motion. Targets >= 44px. Scene aria-label names both items;
emoji never the only cue (item name as aria-label on each button). Text fallback stays for unknown scene types.

## Acceptance
Scene (or documented fallback) for all levels; both locales for every key; targets >= 44px; deterministic seeds; bank tests
(A17 in `tests/banks.test.ts`) updated; `scripts/validate.ps1` passes.
