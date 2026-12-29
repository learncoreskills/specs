# Brief: syllabus-g1-left-and-right

Decision: REDESIGN
Refs: G1.POS.1 (partial: "relative to self" read as text; "follows them in instructions" not done). Verdict PARTIAL. Siblings (describes-route, locates-on-plan) cover POS.2/POS.3, not left/right.

## Current state
- createMultipleChoicePlugin, static bank of 9 text items (content.ts:4485), 4 G1 + 5 G2. No seeded generation.
- Pure text prompt, 3 options, no scene, no image. The correct answer is always index 0 in the source (check the factory shuffles; if it does not, the child can guess "first").
- Long sentences for G1 ("Ben walks forward, then turns left. His left hand is towards the door").
- Distractors are weak: "Backwards", "You stay still", "Nose", "The middle" are never real confusions.
- G2 items (facing a friend, two rights) sit in a G1 plugin.

## Objective
The child tells left from right on their own body and on a figure, and follows left/right instructions, including a figure facing them.

## Target experience
- New small scene "LeftRightScene" (reuse CountersScene tile style). A child avatar with coloured wristbands (left = blue, right = red) on a simple room backdrop.
- Interaction (touch once, no reading):
  1. Tap the hand or ear that the voice names (spoken prompt plus icon).
  2. Tap the object on the avatar's left or right (ball, cup, door) in the scene.
  3. Avatar faces the child (mirror): tap the avatar's own left hand; the wristband stays as a cue, then it is removed.
  4. Give a 1-2 step order (turn left, then step): tap the arrow card, the avatar turns and walks.
- Ladder: L1 own body with wristbands; L2 objects beside a back-view avatar; L3 no wristbands; L4 avatar faces the child (mirrored); L5 two-step order.
- Variants: seeded side, objects, room (kitchen, classroom, garden), facing. At least 12 distinct items per level.
- Replace the static bank. Move the two-turn G2 item to the route activity.

## Misconception feedback
- Mirror error (child's own left picked for a facing avatar): flash the avatar turning around with its left hand highlighted.
- Left/right swapped: show the wristband colour and a short "this is the left hand" line.
- Picking the wrong side at random: replay the target with a pulse, never just "wrong".

## String keys (en+fr, short; fr ~30% longer)
- activity.leftRight.prompt.tapLeft, prompt.tapRight, prompt.tapHand, prompt.tapObject, prompt.tapTheirLeft, prompt.turn
- activity.leftRight.part.hand, part.ear, part.foot
- activity.leftRight.btn.turnLeft, btn.turnRight, btn.go
- activity.leftRight.feedback.ok, feedback.mirror, feedback.swap, feedback.hint
- activity.leftRight.aria.avatar, aria.leftHand, aria.rightHand, aria.object, aria.card
- activity.leftRight.room.kitchen, room.classroom, room.garden

## Reduced motion / a11y
- With prefers-reduced-motion the avatar swaps pose instantly, with a highlight ring instead of a turn animation.
- Targets at least 44px. Each hand and object has an aria-label with its side. Side is never colour-only (also an L/R letter badge). Prompts are spoken (TTS) as well as shown.

## Acceptance
- No text-only quiz items. Five levels with seeded variety. Strings in en and fr. Generator tests (solvability, the answer is not always the same slot). Coverage test still maps mathematics.G1.46.

## Repos touched
- subjects/mathematics (syllabus-content-g1 generator, i18n)
- app (activity-engine scene)
- specs (spec.md)
