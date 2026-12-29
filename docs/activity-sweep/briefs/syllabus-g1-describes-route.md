# Brief: syllabus-g1-describes-route

Decision: REDESIGN (NEW: g1-route-robot-grid for G1.POS.2/POS.3)
Refs: G1.POS.1 (partial), G1.POS.2 (uncovered), G1.POS.3 (uncovered). Verdict THIN. No sibling G1 activity covers POS.

## Current state
- createMultipleChoicePlugin with a static bank of 2 items (content.ts:821): one G1, one G2 item. No seeded generation.
- Pure text prompt, 3 identical options (Turn left / Turn right / Go forward). No scene, no image.
- Options never change, so the child can guess. Distractors are not misconception-based.
- The G2 item ("no turns") is mislabelled for a G1 plugin.
- No visual cue for the child's facing, so "your left" cannot be learned.

## Objective
The child describes and follows a short route (forward steps, left/right, half/quarter turn) in a familiar room or on a simple map.

## Target experience
- Reuse the engine's CountPathScene (path of steps) plus a new small grid/room map scene if needed. Add a robot or child avatar that shows facing.
- Interaction (touch once):
  - Tap arrow tiles (forward, turn left, turn right) to build a route. The avatar walks it, then reaches the goal or not.
  - Reverse mode: the avatar walks a route and the child taps the matching instruction card.
- Ladder:
  1. One turn. Facing up, goal to the left.
  2. Forward 1-3 steps, then one turn.
  3. Two-turn route on a 4x4 room map with obstacles.
  4. Half-turn and quarter-turn wording. Facing down, so left/right are mirrored.
- Variants: seeded start, facing, goal and obstacles (at least 12 distinct items per level). Rooms: kitchen, classroom, garden.
- Replace the static bank. Drop the G2 item.

## Misconception feedback
- Left/right mirrored when the avatar faces the child: animate the avatar turning and highlight its own left hand.
- Counting the start cell as a step: replay the walk with a step counter.
- Turning without moving: show the avatar still not at the goal, with a short hint.

## String keys (en+fr, short, ~30% longer in fr)
- activity.route.prompt.build, activity.route.prompt.read
- activity.route.btn.forward, btn.left, btn.right, btn.go, btn.reset
- activity.route.feedback.ok, feedback.mirror, feedback.stepsOff, feedback.noTurn
- activity.route.aria.avatar, aria.goal, aria.grid, aria.step
- activity.route.room.kitchen, room.classroom, room.garden

## Reduced motion / a11y
- With prefers-reduced-motion, the avatar jumps cell by cell, with a step highlight instead of a walk animation.
- Targets are at least 44px. Each arrow tile has an aria-label. The grid has a text description of the start, facing and goal. A spoken route is available.

## Acceptance
- No text-only quiz items remain. At least 4 levels with seeded variety, all strings in en and fr, and tests for the generator and for solvability.
- Coverage test still maps mathematics.G1.47.

## Repos touched
- subjects/mathematics (syllabus-content-g1 bank/generator, i18n)
- app (activity-engine scene)
- specs (spec.md)
