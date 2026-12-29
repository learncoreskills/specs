# syllabus-g1-continues-repeating-pattern (G1, G1.ALG.3 + K.ALG.1) - REDESIGN

Decision: REDESIGN. Coverage THIN, ux flat, design thin.

## Current state
- `createFillInBlankPlugin` in `syllabus-content-g1/src/content.ts:970`, inline bank of exactly 2 items (no generator, no levels).
- Item 1 (grade 1): "Red, blue, red, blue, ___" -> typed "red". Item 2 (grade 2): "1, 2, 3, 1, 2, 3, 1, ___" -> "2".
- Child reads words and types an answer (colour words in en/fr, so non-readers cannot play). No scene, no distractors, no teaching feedback. Colour-only cue.
- Reference G1.ALG.3 asks for number patterns (2, 4, 6), growing shape patterns and describing the rule: uncovered (only a repeating number cycle appears once). K.ALG.1 (AB/ABB/ABC, name the unit) partially: one AB, one ABC-ish.
- No sibling covers G1.ALG.3 (siblings map to ALG.1/ALG.2 or other areas).

## Objective
Child continues repeating (AB, AAB, ABC) and simple number/growing patterns (+1, +2, +10) by placing the next items, and names the rule/unit.

## Target experience
- Reuse an existing scene first (CountersScene or PickGroupScene); else one small shared `PatternRowScene` (also proposed in preschool-pattern-translate; build once): a row of shapes/emoji/number tiles, 2-3 empty slots, tray of 3 tokens.
- Interaction: tap/drag the next token into each empty slot; row replays in rhythm (bounce + soft tone) after each placement so the child hears the pattern.
- Ladder: L1 AB (colour/shape), 2 blanks; L2 AAB, ABB, ABC, 3 blanks; L3 number patterns +1/+2/+5/+10 within 20/100 with tiles, plus growing shape pattern (1, 2, 3 blocks); L3 end: tap the rule chip ("+2", "ABC").
- Variants: seeded generator, >=8 distinct items per level (rotate symbols, start offset, unit length), dedupe by (unit, symbols, start).
- Text on screen <=5 words, spoken via TTS; no colour-name reading required (icon + colour).

## Misconception feedback
- Repeated last item only: "Look at the whole row, find the part that repeats" (highlight unit bracket).
- Wrong start of cycle (ABC -> A,C): replay row, show unit loop.
- Number pattern: added wrong step: show jumps on a mini number line ("+2, +2").
- Correct: bracket the unit, name it ("A B A B - it repeats!").

## String keys (en + fr, French ~30% longer)
patternContinue.prompt.next, .prompt.rule, .hint.wholeRow, .hint.unitRepeats, .hint.stepJump, .feedback.correct, .feedback.unit.AB/AAB/ABB/ABC, .feedback.step (param n), .aria.row, .aria.slot (n of m, empty/filled), .aria.token, .aria.ruleChip, .symbol.* names, .growing.prompt.

## Reduced motion / a11y
- Reduced motion: no bounce or loop animation; static unit bracket and outline highlight; sound optional replay button.
- Targets >=44px (tokens/slots ~64px), tap alternative to drag, aria-labels per slot, live region for result, never colour alone (shape accompanies).

## Acceptance
- No typing or reading needed for L1-L2; both languages complete; bank >=8 distinct items per level; unit tests for generator; syllabus-coverage test updated; validate.ps1 ALL PASS.
- G1.ALG.3 and K.ALG.1 marked FULL.

## Repos touched
subjects/mathematics (syllabus-content-g1 bank/generator + tests), app (activity-engine scene + i18n), specs (sweep table).
