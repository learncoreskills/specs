# Brief: preschool-goes-in-the-middle (grade P)

Decision: REDESIGN (read-and-pick emoji quiz -> drag three real-size objects into a size ladder). Competency math.measurement.preschool-order-by-size -> PK.MEA.3 (Seriation of 3). This is the only activity on that competency (no siblings).

## Current state
- createMultipleChoicePlugin, bank `buildGoesInTheMiddleBank` in syllabus-content-p/src/banks/orderBySize.ts:17.
- 6 glyphs x 3 levels = 18 items, only 3 presentation permutations. "Size" is faked by repeating an emoji 1/2/3 times (a row of 2 dots, not a bigger object), so the child counts rather than compares size.
- Levels barely differ: L1 spacing, L2/L3 add a "(small / large / medium)" text hint that gives the answer away. L3 "mixed orientation" is not implemented.
- Baked English/French prompt "Which one goes in the middle when ordered by size?" is long text for a 3-4 year old. Options are three emoji strings.
- Coverage: PARTIAL/THIN. Only "find the middle", never orders all three smallest->biggest, never nests or compares real size; same competency is not otherwise practised.

## Objective
Child puts three objects of clearly different size in order (small -> big) and learns which is "in the middle".

## Target experience
- Scene: reuse an ordering/drag-to-slot scene from app/apps/web/src/activity-engine/scenes/ (check the existing sequence/slot-drop scene; otherwise PickGroupScene for the L1 "tap the middle one" step). Objects drawn as SVG scaled by true size (cups, sticks, fish, trees), not emoji repeats.
- L1: three very different sizes, three slots shown with a small/big arrow, tap the middle-sized one. L2: drag all three into slots small->big, big differences. L3: closer sizes, shuffled, mixed heights/lengths (tall trees, long sticks), either direction ("biggest first").
- Variants: cups (nesting), sticks, fish, trees, balls, shoes; seeded size triples, positions; at least 30 distinct seeded items.
- Targets >=44px (objects min 64px wide, slots 72px).

## Misconception feedback
- Picks the biggest or smallest (end, not middle): ghost outline showing the ladder, the chosen object slides to its end slot with "Too big/too small, the middle is in between".
- Orders by position shown or by colour: on wrong drop, the object bounces back; after a second miss, highlight the two objects to compare side by side.
- Correct: three objects line up, bounce in turn, small/middle/big labels appear with audio.

## String keys (en + fr, no baked text; French ~30% longer)
activity.orderBySize.promptMiddle ("Tap the middle one" / "Touche celui du milieu")
activity.orderBySize.promptOrder ("Put them in order, small to big" / "Range-les du plus petit au plus grand")
activity.orderBySize.promptOrderReverse ("Big to small" / "Du plus grand au plus petit")
activity.orderBySize.small / middle / big ("small" "medium" "big" / "petit" "moyen" "grand")
activity.orderBySize.hintCompare ("Compare two at a time" / "Compare-les deux par deux")
activity.orderBySize.feedbackTooBig / feedbackTooSmall / feedbackCorrect
activity.orderBySize.alt.* (screen-reader labels per object: "small cup", slot "first/second/third")

## Reduced motion / a11y
- Slides/bounces replaced by an instant snap with a highlight outline.
- Each object and slot is a button with aria-label; tap-then-tap-slot alternative to dragging; prompt read aloud; size never conveyed by colour only.

## Acceptance
- No emoji-repeat sizes; no text hint giving the answer; sizes drawn proportional.
- Levels 1-3 per ladder, >=30 distinct seeds, both languages, tests for bank range, distinctness, and strictly ordered sizes with minimum ratio per level.
- Reduced-motion fallback, aria labels and >=44px targets verified.

## Repos touched
subjects/mathematics (syllabus-content-p bank + plugin config, tests), app (scene config, size-scaled SVG assets), specs (spec/tasks).
