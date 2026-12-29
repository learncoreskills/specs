# Brief: preschool-fill-the-gap (grade p)

Decision: TWEAK. Competency preschoolMissingItemCompetency -> mathematics.P.49 (K.ALG.1).
Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:450, bank src/banks/missingItem.ts.

## Current state
- Multiple choice (template-multiple-choice), 32 items after dedupe: L1 AB (8), L2 AAB/ABB (16), L3 ABC (8).
- Pattern is 3 repeats of the unit as emoji joined by EM in the prompt string, one slot "❓", plus text "Which one fills the gap?".
- Gap always at the same index (unit.length + floor(unit.length/2)), always in the 2nd repeat.
- Distractors = only the other symbols of the same pattern. L1 has just 1 wrong (2 choices, 50% guess).
- Emoji symbols baked into the string, en/fr question is inline; no scene, no feedback, no a11y label for the pattern.

## Objective
Child completes a repeating pattern by finding the missing piece (PK.ALG.1 / K.ALG.1: continue, correct, name unit).
Covered: AB, AAB/ABB, ABC gap-fill. Partial: no "continue at the end", no "create", no "name the unit", no "correct the mistake" (K.ALG.1 wider verbs). PK.ALG.1 copy/extend is covered by sibling what-comes-next (mathematics.P.10).

## Target experience
- Keep MC format (right for PK); add a visual: render the pattern as a tray of large tiles (reuse PickGroupScene/CountersScene styling; no new scene type needed unless tiles need a "gap" slot, then a small PatternRowScene) with a dashed empty slot, not a "❓" in a text string.
- Interaction: tap one of 3-4 big tiles; chosen tile flies/snaps into the gap. Wrong: tile bounces back, pattern row "reads" itself (highlight each tile in turn, blink the gap) as teaching feedback.
- Ladder: L1 AB, gap at varied positions (not always repeat 2) incl. 2 wrong choices from outside the pattern; L2 AAB/ABB/AABB; L3 ABC, plus gap at the end (continue). Seeded gap index, start symbol and an extra unseen distractor so L1 has >=3 options.
- Variety: add colour-only and shape-only patterns (same shape different colour) besides emoji; target >=60 distinct seeded items.

## Misconception feedback
- Picks the symbol that was just before the gap (repetition error): "Look at the pattern: after X comes Y."
- Picks a symbol outside the pattern: highlight the repeating unit with a bracket.
- At L2 picks the symbol that makes AB when the unit is AAB: replay unit chunking.

## String keys (en + fr, short; fr ~30% longer)
- activity.fillTheGap.prompt ("Which one fills the gap?" / "Lequel comble le vide ?")
- activity.fillTheGap.feedback.correct, .feedback.afterX (params), .feedback.notInPattern, .feedback.unitHint
- activity.fillTheGap.pattern.aria ("A pattern with one tile missing: {tiles}" / fr)
- activity.fillTheGap.tile.<symbol> names for screen reader (blue circle, red square ...) en+fr
- No baked text in the bank: store symbol ids and gap index, build the visual in the component.

## Reduced motion / a11y
- Snap and bounce replaced by instant swap plus colour outline when prefers-reduced-motion.
- Tiles >=48px, 8px gap; pattern row has aria-label listing tile names and "missing"; options are labelled buttons; do not rely on colour alone.

## Acceptance
- Bank has no emoji in text; gap position varies; L1 shows >=3 options; >=60 unique items; all en/fr keys present.
- Tests in tests/fill-the-gap.test.ts updated for ladder, distractor logic, determinism; validate.ps1 passes.

## Repos touched
subjects/mathematics (syllabus-content-p bank, tests, i18n), app (scene/tile row if new), specs (this brief).
