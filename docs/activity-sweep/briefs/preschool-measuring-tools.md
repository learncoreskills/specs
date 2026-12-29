# Brief: preschool-measuring-tools (K.MEA.2) — REDESIGN

Decided 2026-10-03 by activity-auditor. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:655` (A76).
Repos: `subjects/mathematics` (bank `src/banks/measureMore.ts` `buildMeasuringToolsBank`, strings), `app` (display-only scene via EntryScene; ask `architect`).

## Current state
Competency `preschoolMeasuringToolsCompetency` = `mathematics.P.53` = K.MEA.2 (compare by lining up ends / balance / pouring).
Multiple choice, ~20 items after dedupe, 3 levels:
- L1 (6 items): two emoji + "How do you find out which is LONGER/HEAVIER/HOLDS MORE?"; options are 3 text phrases (line up / balance / pour). Distractors = the other two tools.
- L2 (6): "The left side goes DOWN. Which is heavier?" read the balance from text; options are the 2 emoji.
- L3 (8): "Pour X into Y: it overflows" / "Both start at same line, X sticks out" read from text; 2 emoji options.
Coverage: all three techniques named (L1) and read (L2-L3) = FULL for K.MEA.2. Siblings (heavy-or-light, holds-more, longer-or-shorter) judge but never pick the method.
Weakness: reading-and-picking. Child reads a sentence and a text phrase; the result is narrated, not seen. No scene, no teaching feedback, no aria label, em-space layout. Long text for P.

## Objective
Child chooses the right way to compare (line up / balance / pour), then SEES the result and reads it off the picture.

## Target experience
- Keep multiple-choice template; add a display-only entry scene (same EntryScene mechanism as the heavy-or-light brief). Reuse existing scene types first; if none fits, fall back to the text prompt.
- L1 pick the tool: two items shown, three big tool icon buttons (ruler-ends / balance / jug) with a short label; text <= 6 words ("How do we compare?").
- L2 balance scene: seesaw tilted, items on each pan; tap the heavier. L3 jug scene (water overflows) or two bars starting on one line (tap the longer). Position left/right alternates, seeded.
- On a correct L1 pick the matching mini animation plays (items slide to a line / pans tip / water poured) and shows the result.
- Add L4 (optional): same tool, items whose size misleads (long thin vs short fat jug) to separate height from capacity.
- Ladder L1 tool choice · L2 read balance · L3 read overflow/lined-up result. Mastery 4/5, >= 5 distinct seeded items per level, no Math.random(). Reward: existing Confetti.

## Misconception feedback
- Used the balance to compare length (or a ruler for heavy): show the tool failing ("A balance tells heavy, not long").
- Tallest jug assumed to hold most: show pour result.
- Compared lengths without aligned starts: show the start line, ends misaligned vs aligned.

## en + fr string keys (all in both locales, tested)
`tools.q.how`, `tools.tool.line` ("Line up the ends"/"Aligner les bouts"), `tools.tool.balance` ("Use a balance"/"Utiliser une balance"), `tools.tool.pour` ("Pour water"/"Verser de l'eau"), `tools.ask.longer|heavier|holdsMore`, `tools.q.tapHeavier|tapLonger|tapHoldsMore`, `tools.fb.balanceNotLong`, `tools.fb.rulerNotHeavy`, `tools.fb.pourShows`, `tools.fb.alignStart`, `tools.scene.balance.aria` ("Balance: {a} left, {b} right"), `tools.scene.pour.aria`, `tools.scene.line.aria`, item names per emoji. French ~30% longer: check button fit.

## Reduced motion / a11y
Tip, slide and pour animations replaced by the static final state under reduced motion. Targets >= 44px. Scene aria-label names both items and the tool; each button has an item/tool aria-label (emoji never the only cue). Text fallback stays for unknown scene types.

## Acceptance
Scene (or documented fallback) for every level; en+fr for every key; targets >= 44px; deterministic seeds; bank tests (A76 in `tests/banks.test.ts`) and `tests/syllabus-coverage.test.ts` (P.53) still pass; `scripts/validate.ps1` passes.
