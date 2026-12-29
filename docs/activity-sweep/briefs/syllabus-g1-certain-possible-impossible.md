# Brief: syllabus-g1-certain-possible-impossible

Decision: REDESIGN (text quiz -> picture-bag scene). Grade G1, ref G1.PRB.1 (partial: classification done, no experiment).
Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:4721

## Current state
- createMultipleChoicePlugin, fixed bank of ~9 items (4 grade-1 life events, 5 grade-2 cube/coin/weekday items).
- Every item is a sentence + same 3 text buttons (Certain/Possible/Impossible). Child reads and picks; no scene, no teaching feedback.
- Long French prompts (cube-in-bag sentences) too long for G1. Coin item says "pile" for heads (FR: heads = "face"); fix or drop.
- Only 9 items, answers cycle in a known order; no seeded variety. No sibling activity covers G1.PRB.1.

## Objective
Child decides how likely a draw is by SEEING the bag contents, then tests it by drawing.

## Target experience
- Reuse PickGroupScene / CountersScene pattern (existing scene types first); add a small "BagScene" only if neither fits.
- Show a bag with 3-5 visible coloured counters (cutaway). Prompt: "Pick a red one." Child drags/taps one of three icon buttons (check mark = certain, ? = possible, X = impossible) with word labels, >=44px (aim 64px).
- Then "Try it": child taps the bag, a counter pops out (seeded) and the result shows. Possible case: allow 2-3 draws to show it can vary.
- Ladder: L1 all-same bag (certain) vs colour absent (impossible); L2 mixed bag (possible), all 3 outcomes; L3 everyday-event cards with picture (sun rises, dog talks, rain), sorted by dragging into 3 bins.
- Seeded variants: colours (red/blue/yellow/green), counts 1-5, target colour; >=30 distinct items; balance the three answers.

## Misconception feedback
- Mixed bag but child says certain after one draw: "You got red this time, but blue is in the bag too. It is only possible."
- Child says possible for single-colour bag: "Every counter is red, so red every time. Certain!"
- "Impossible" vs "unlikely" confusion: show that zero matching counters means never.
- Each wrong answer replays a draw animation, highlights the bag contents.

## String keys (en + fr, no baked text)
activity.chance.bag.prompt (params: colour), .certain, .possible, .impossible, .tryIt, .drew (colour),
.feedback.certainSame, .feedback.possibleMixed, .feedback.impossibleNone, .feedback.notJustOnce,
.event.sunRises, .event.dogTalks, .event.rainWeek, .event.turnIntoBird, .event.mondayTuesday, .bin.certain/.possible/.impossible,
.colour.red/.blue/.yellow/.green, .sr.bagContents (params: counts). Keep prompts <=8 words; FR ~30% longer.

## Reduced motion / a11y
- Draw animation becomes instant swap with a text/colour change; no shaking.
- Screen-reader label on bag: "Bag with 3 red and 1 blue counters". Buttons have words and icons, not colour alone (use shapes/patterns for colour-blind).
- Drag has tap alternative (tap item, tap bin).

## Acceptance
- No sentence-reading needed for L1-L2; each item uses seeded bag; en/fr present for all keys.
- Feedback names the reason for each wrong answer. Targets >=44px. Reduced-motion tested.
- Range G1 only (certain/possible/impossible); likely/unlikely left to G2.PRB.1 sibling.

## Repos touched
app (activity-engine scene), subjects/mathematics (plugin, i18n en/fr), specs (this brief).
