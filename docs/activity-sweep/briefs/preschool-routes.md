# preschool-routes (Follow the Route) - REDESIGN

Grade K (plugin lives in syllabus-content-p). Ref: K.POS.2 (P.65). Coverage PARTIAL: follows a route, never gives one.

## Current state
- createMultipleChoicePlugin + buildRoutesBank (banks/geometryMore.ts:259). Items are text prompts with a "0 1 2 ... 8" text track and 3 buttons.
- L1: 6 items, start 0/1, forward 1-3. L2: 6 items, forward then back. L3: 12 items, turn right/left/around from 4 arrows.
- Distractors: L1/L2 are end+1 / end+2 or start+f / start+f+b (partly plausible, not tied to misconceptions). L3 is the other 3 arrows.
- Child reads a sentence and picks a button. No scene, no movement, and the 1-3 step range is thin. Rate: flat.
- Sibling PK.POS.2 (P.20) is body-movement words, so it does not cover giving a route.

## Objective
Child moves the robot along a short route by doing it: tap or drag steps, turns and arrows. They then build a route to a goal (give directions). Cap at 3-4 commands.

## Target experience
- Reuse CountPathScene / NumberLineScene (hop along a track) for L1-L2. Add a small grid-path scene only if CountPathScene cannot turn the robot.
- L1: robot on a track. Spoken and iconic command "forward 2". Child taps the robot's landing square, or taps "step" 2 times and watches it hop.
- L2: forward then back, shown as arrow cards. Child places the robot, and it animates the result.
- L3: robot with a visible facing direction. Child taps the turn button (left/right/around) and the robot rotates. Then pick the target arrow.
- L4 (new, give directions): robot and a star on a track or a 3x3 grid. Child lines up 1-4 arrow cards to reach the star, then presses Go. Any valid route is accepted.
- Ladder: L1 forward 1-4, L2 forward/back up to 5 steps, L3 turns, L4 build a route. At least 8 distinct seeded items per level.
- Commands are shown as arrows and icons, with a short voice line. Text is at most 6 words.

## Misconception feedback
- Counted the start square as step 1 (off by one): replay the hop and highlight each landed square, "Start here, then count 1, 2".
- Added instead of subtracting on "back": replay the robot walking back.
- Left and right swapped: flash the robot's own hand, with a "your left hand" cue.
- Turn-around read as a quarter turn: animate the half turn.
- Wrong route in L4: Go animates it, the robot stops short or overshoots, and the child edits the cards.

## Strings (en + fr, keys, no baked text)
routes.l1.prompt, routes.l2.prompt, routes.l3.prompt, routes.l4.prompt (carry {n}), routes.cmd.forward, routes.cmd.back, routes.cmd.turnLeft, routes.cmd.turnRight, routes.cmd.turnAround, routes.go, routes.undo, routes.hint.offByOne, routes.hint.back, routes.hint.leftRight, routes.hint.halfTurn, routes.hint.overshoot, routes.success, routes.sr.robotAt ({n}), routes.sr.facing ({dir}). French runs about 30% longer, so leave room in the cards.

## Reduced-motion and a11y
- With reduced motion, the robot jumps to its destination with a fade and a highlighted trail instead of hopping or spinning.
- Targets are at least 44px, and arrow cards are at least 56px.
- Screen-reader labels: "robot on square 3", "facing right". Cards are keyboard-operable and can be reordered with buttons instead of drag.
- Do not rely on colour alone to tell left from right.

## Acceptance
- No text-only multiple choice remains.
- L4 exists and accepts any valid route.
- All strings exist in en and fr, and the bank has at least 8 distinct items per level.
- Misconception feedback replays the movement.
- Tests are updated in tests/syllabus-coverage.test.ts (P.65).
- The reduced-motion fallback is tested.

## Repos touched
- subjects/mathematics (syllabus-content-p bank and plugin, i18n)
- app (activity-engine scene, if the existing ones cannot turn the robot)
- specs (this brief)
