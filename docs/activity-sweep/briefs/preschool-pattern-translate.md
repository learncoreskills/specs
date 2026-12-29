# preschool-pattern-translate (P, K.ALG.2) - REDESIGN

Decision: REDESIGN. Coverage PARTIAL, ux flat, design ok-but-thin.

## Current state
- MC plugin, bank `syllabus-content-p/src/banks/dataLanguage.ts` `buildPatternTranslateBank` (P.50).
- 18 seeded-looking items, 3 levels: L1 AB only; L2 AAB/ABB; L3 ABC + AAB/ABB. 6-symbol emoji rows (SYMBOLS triples: clap/stomp/jump, cat/dog/mouse...).
- Prompt is text ("Which one is the same pattern?") over an emoji string; child reads and picks one of 3 emoji strings. Distractors = other units in a new symbol set (reasonable, but no feedback naming why).
- Only emoji -> emoji. Reference says clap-stomp = red-blue = AB: sound/movement forms are missing. No sibling covers K.ALG.2 (siblings cover K.ALG.1/3).
- Tiny bank, only 6 items per level, no scene, no teaching feedback.

## Objective
Child re-creates the SAME pattern in a different form (colours/sounds/movements/animals) and sees the shared rule (AB, AAB, ABB, ABC).

## Target experience
- Reuse an existing engine scene (CountersScene or PickGroupScene) first; if no fit, add one small `PatternRowScene` (top row = source pattern, bottom row = empty slots + a tray of 2-3 target-form tokens).
- Interaction: tap/drag tokens from the tray into slots under the matching source item (touch-once; each slot lights up with a line to its twin). Source items play a sound/bounce in order when the scene loads and on tap (clap, stomp, boing; sound via keys, not baked text).
- Ladder: L1 AB, 4 slots; L2 AAB and ABB, 6 slots; L3 ABC, plus mixed forms (sound -> colour, movement -> animal). Target form always differs from source.
- Variants: >=8 distinct seeded items per unit per level (rotate form pairs: colour, animal, shape, sound, move); dedupe by (unit, from, to).
- Reuse bank generator for solution data; MC fallback kept for non-scene runtimes.

## Misconception feedback
- Copied same symbols instead of translating: "Use new pictures, same pattern."
- Wrong unit (AAB for ABB): highlight where rows stop matching, replay both rows together.
- Matched only the first two items: "Keep going - read the whole row."
- Correct: show twin lines and name the unit ("A B A B - same!").

## String keys (en + fr, French ~30% longer)
patternTranslate.prompt.make, .prompt.same, .hint.newPictures, .hint.keepGoing, .hint.mismatch, .feedback.correct, .feedback.unit.AB/AAB/ABB/ABC, .aria.sourceRow, .aria.targetSlot, .aria.token, .aria.slotFilled, .form.colour/animal/shape/sound/move names.

## Reduced motion / a11y
- Reduced motion: no bounce or travelling lines; static highlight + outline on twin slots, sound still available.
- Targets >=44px (slots and tokens ~64px); keyboard/tap alternative to drag; aria-labels describe each item position ("slot 3 of 6, empty"); announce result via live region; never colour alone (shape/icon accompanies).
- Spoken prompt (TTS) in both languages, text <=6 words.

## Acceptance
- Child builds the row by tapping; no reading needed.
- Bank >=8 distinct items per level, 4 units covered, en+fr keys complete, unit tests updated (syllabus-coverage P.50), validate.ps1 ALL PASS.
- Reference row K.ALG.2 marked FULL.

## Repos touched
subjects/mathematics (syllabus-content-p bank + tests), app (activity-engine scene + i18n), specs (this sweep table).
