# preschool-trace-the-numeral (grade p)

Refs: K.NUM.8 (PK.NUM.6 tbc). Coverage: PARTIAL (recognition covered by siblings; production uncovered).
Decision: REDESIGN (user, 2026-10-11). QA: REBUILD / flat. Designer: REDESIGN. UX: REDESIGN.

## Objective
Child forms numerals 0-9, then 10-20 as tens then units, by tracing, not by choosing text.

## Current state (what the child does now)
Text multiple choice, 3 levels, 25 fixed items (traceNumeral.ts). No scene (`undefined` on every entry).
Gaps: 2, 3, 8 missing from first-move; 6 and 9 missing from stroke count; 11 missing from tens-first.

## Scene / template
- New engine scene `trace-numeral`: `{ type, digit, strokes: [{ path, start }], guide: "dots" | "arrows" | "none" }`.
- Needs a 0-9 stroke-path art family in `app/packages/core/plugin-engine/src/types.ts` (+ web renderer). This is the blocker.
- Pointer events, 44px+ hit area, tolerance on start point, direction and stroke order.

## Difficulty ladder (advance after 4 of 5 accepted traces)
1. Watch the pencil animate the numeral, then pick its start dot.
2. Trace with a dotted guide and numbered arrows.
3. Trace with the start dot only.
4. Trace from memory, then compare with the model; covers 6/9 and 2/5 reversals.
5. Write teen numbers in tens-first order, including 11.
Seed picks the numeral and the guide style. No Math.random.

## Misconceptions -> feedback
- Wrong start or direction: replay the correct stroke slowly, retry freely.
- 6/9 reversal: show both models side by side.
- Never reveal the answer in feedback (current L2 string does; remove).

## Reduced motion
Static numbered arrows instead of the animated pencil; keep touch-trace; offer "tap the dots in order".

## Content fixes (apply in any case)
- First-move for 4: "Straight down" is arguably wrong (usually starts diagonal). Verify before release.
- Add 2, 3, 8 to first-move; 6, 9 to stroke count; 11 to tens-first.

## en + fr strings (outline)
Prompts (per level), start-dot and arrow labels, wrong-start feedback, reversal feedback, mastery message,
reduced-motion label, tap-dots mode label, aria label per numeral. Allow ~30% longer French.
Move inline en/fr literals in traceNumeral.ts into translation keys.

## Acceptance
- Range 0-20 reached; each level has >=4 seeded variants.
- Test: correct trace, wrong start, wrong direction, reduced-motion path.
- en + fr strings added and covered by tests.
