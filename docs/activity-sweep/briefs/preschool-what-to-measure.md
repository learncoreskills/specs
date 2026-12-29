# Brief: preschool-what-to-measure (P, K.MEA.1 / mathematics.P.52)

Decision: REDESIGN (rating: flat). No NEW rows; the row is covered by content, not by action.

## Current state
- Plugin in syllabus-content-p/src/content.ts:647, bank `buildWhatToMeasureBank` in src/banks/measureMore.ts:36.
- createMultipleChoicePlugin, ~24 items after dedupe: L1 length vs weight (8), L2 four properties (8, one per emoji), L3 "which question is about X" (8).
- All four attributes are named (length, height, weight, capacity), so the reference row is covered. The skill is 100% reading: "You want to know how long the snake is. What do you measure?" then pick a word.
- Vocabulary words (length, capacity, contenance) are heavy for a 4-5 year old, who also has to read the sentence. The emoji is buried in the prose, with no scene.
- Level 3 is a text-to-text match of question to property. It is the weakest item and checks reading, not measuring.
- Distractors are just the other properties. There is no teaching feedback.

## Objective
The child sees an object and chooses the measuring action (stretch a ruler/ribbon, hold on a balance, pour into a cup, stand it up to compare height). The action names the attribute, so no property word needs to be read.

## Target experience
- Reuse the PickGroupScene pattern (picture cards, touch once) and add no new scene type. Show one large object card (emoji) with 2 to 4 action cards: ruler across (length), tall ruler (height), balance (weight), cup with water (capacity). The child taps the card showing what to measure.
- Narration (TTS) says "How tall is the giraffe?" and the child taps the matching action icon. Keep on-screen text to 1 short line.
- Ladder: L1 two actions (length vs weight, big contrast). L2 all four actions. L3 reverse: the action is shown (balance tipping) and the child picks which of 3 objects is being measured.
- Variants: at least 6 objects per property, seeded, with no repeat in a session. Add more things (rope, bucket, tower, book, bag, pot).

## Misconception feedback
- length vs height: on a wrong pick, animate the object lying down versus standing up ("Tall goes up, long goes across").
- weight vs size: "A big balloon can still be light. Feel it on the balance."
- capacity vs weight: show the cup filling ("How much fits inside?").

## String keys (en + fr, no baked text)
measure.what.prompt.length / .height / .weight / .capacity (narration question)
measure.what.action.ruler / .tallRuler / .balance / .cup (aria labels)
measure.what.object.<id> (name for the screen reader)
measure.what.hint.longVsTall / .heavyVsBig / .capacityVsWeight
measure.what.correct (short praise)
French is about 30% longer ("Quelle est sa hauteur ?", "Combien peut-il contenir ?"). Cards must wrap.

## Reduced motion and a11y
- With reduced motion, replace the animation with a static before/after picture.
- Targets are at least 44px, and preferably 72px or more for PK. Each card has an aria-label, and there is no colour-only cue.
- All TTS is keyed in en and fr.

## Acceptance
- No item needs reading a property word. The bank has at least 24 distinct seeded items across 3 levels. The syllabus-coverage test for P.52 still passes. en and fr keys are complete. Distractor/feedback logic is unit-tested.

## Repos touched
- subjects/mathematics (bank, plugin, i18n), app (a scene config only if PickGroupScene needs an action-card variant), specs (this brief).
