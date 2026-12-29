# Brief: preschool-flash-dots (PK.NUM.5) — REDESIGN

Decided 2026-10-03. Sources: competency-coverage-auditor (FULL), ux-expert + activity-designer (both REDESIGN, no round 2).
Repos: `subjects/mathematics` (bank, strings, template change), `app` (only if a scene needs tweaks).

## Current state
Multiple choice, 3 levels (dice, ten-frame, scattered symbols), counts 1–5, 40 items. Visuals are text glyphs in the
prompt (dice chars, ●/○, em-space scatter) and **never hidden**, so a child can count — "without counting" is not tested.
Feedback is generic; screen readers read glyph noise.

## Objective
Child recognises 1–3 instantly (4–5 as stretch) from a brief flash, then picks the numeral.

## Target experience
- Reuse engine scenes `ten-frame` and `counters` with `flashMs` (spec 049 FR-002/FR-007; see
  `baseline-counting-quantities/src/plugin.ts`, `SUBITIZING_FLASH_MS`). Scene data replaces em-space/glyph hacks; layouts seeded via `layoutSeed`.
- **Template change** (`template-multiple-choice` `types.ts` `EntryScene`, `factory.ts`): accept `ten-frame` and `counters` as
  display-only entry scenes (pass-through, no option-id mapping); numeral buttons stay as the answer control. Ask `architect`
  to confirm placement before implementing.
- Ladder (flash times indicative, tune in play-test): L1 dice-like `counters`, 1–3, ~1500–2000 ms · L2 `ten-frame`, 1–5, ~1000–1500 ms ·
  L3 scattered `counters`, 1–5, ~700–1000 ms · L4 (folded-in extension) 2D scatter / mixed symbols / finger-domino patterns, 1–5.
  1–3 is the core; 4–5 get a longer flash. ≥5 distinct seeded layouts per n per level.
- **Show again** button replays the flash once, free of penalty (also after a wrong answer).
- Wrong answer: reveal the scene unhidden, group dots (2+1 / 3+1), highlight correct numeral. Distractors biased to n±1.
- Dice: render as real pips via scene data (CSS), not font glyphs.
- Reduced motion: no stagger animation; flash timer kept but ~2× longer; plain text prompt fallback retained.
- Mastery: 4/5 correct at a level, advance.
- Reward: existing Confetti.

## en + fr strings (all keys, tested for both locales)
`flashDots.prompt` ("How many?" / "Combien ?"), `flashDots.replay`, `flashDots.feedback.regroup`, `flashDots.feedback.offByOne`,
scene aria-labels with count and object ("3 stars" / "3 étoiles"), replay-button aria text. French ≈30% longer: check button fit.

## Acceptance
Visual hidden after flash; answer works under reduced motion; all strings present in en+fr; targets ≥44px; deterministic seeds
(no `Math.random()`); existing text fallback works for unknown scene types.
