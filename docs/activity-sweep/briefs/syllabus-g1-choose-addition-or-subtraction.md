# Brief: syllabus-g1-choose-addition-or-subtraction

Decision: REDESIGN. Refs: G1.PSR.1 (partial; add-to and take-from only). Verdict PARTIAL/THIN.

## Current state
- createMultipleChoicePlugin, bank of 2 hand-written items (content.ts:988): one G1, one G2 labelled grade 2.
- Child reads a sentence, picks "Addition / Subtraction / Neither". No picture, no manipulation, no seeding variety.
- "Neither" is a weak distractor. Only add-to and take-from; no put-together, compare.
- Long French sentences for a G1 reader. No teaching feedback.

## Objective
Child acts out a short story with objects, sees the result, and picks the + or - action that matches. Numbers within 20.

## Target experience
- Reuse CountersScene (and TenFrameScene for ladder step 3). No new scene type.
- Step 1: scene shows a group of counters (e.g. 5 stickers). Story is voiced/short text. Child taps "add more" (+) or "take away" (-) big buttons, then taps/drags the counters to act it out; the result count appears.
- Step 2: child chooses the sign tile (+ or -), then builds the number sentence from tiles.
- Ladder (seeded, distinct items, totals <= 20):
  1. add-to / take-from, numbers <= 10, icon cue words ("more", "gave away").
  2. put-together (two groups join), take-from, numbers <= 15.
  3. compare ("how many more?") and mixed, <= 20, no cue words.
- Variants: >= 24 seeded stories (objects: stickers, apples, birds, marbles), numbers drawn from range.
- Remove "Neither"; the options are two operation tiles with icons.

## Misconception feedback
- Picks + for "left/away": show counters vanish, "Some went away, so we take away."
- Picks - for "got more/together": show groups merge, "More joined, so we add."
- Compare: show two rows lined up, "Find the difference: subtract."
- Keyword trap ("more" in a take-away story): add a mixed item and explain by acting it out.

## String keys (en + fr, no baked text; FR ~30% longer, max ~8 words per line)
activity.choose-op.story.addTo, .story.takeFrom, .story.together, .story.compare (with {n},{m},{item})
activity.choose-op.tile.add, .tile.subtract, .prompt.act, .prompt.pick, .prompt.build
activity.choose-op.fb.addTo, .fb.takeFrom, .fb.together, .fb.compare, .fb.correct, .fb.tryAgain
activity.choose-op.item.sticker, .apple, .bird, .marble (singular and plural)
aria.choose-op.counters ("{n} {item}"), aria.choose-op.tile.add, aria.choose-op.tile.subtract

## Reduced motion / a11y
- Counters vanish/merge with instant swap or fade when reduced motion is set; no required motion.
- Targets >= 44px; counters and tiles are keyboard focusable. Each story is read aloud via TTS key. aria-live announces the result count.
- Do not rely on colour alone; tiles have +/- symbols and icons.

## Acceptance
- Bank no longer a 2-item text quiz; seeded items distinct across a session, all totals <= 20.
- All 4 story types present across ladder; G1 items only (no G2 item).
- en and fr keys complete; French strings fit without overflow.
- Reduced-motion fallback and aria labels tested; unit tests plus coverage gate pass.

## Repos touched
- subjects/mathematics (syllabus-content-g1 content.ts, index.ts registration, banks/templates)
- app (activity-engine config; scenes reused)
- specs (this brief, sweep table)
