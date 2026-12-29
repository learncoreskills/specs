# Brief: preschool-ten-frame (P, K.PV.1 -> mathematics.P.39)

Decision: REDESIGN (no NEW rows).

## Current state
- Source: syllabus-content-p/src/content.ts:578, bank `buildTenFrameBank` in src/banks/numberFacts.ts:15 (multiple choice).
- The ten frame is an emoji text grid (`cellRows` + blue/red square vs white square) inside the prompt string. The child reads a sentence and taps a number button.
- Items: L1 counts 1-5 and L2 counts 6-10, 2 colours each (20 items). L3 "how many more make 10" for 1-9 (9 items). About 29 items, all in 0-10.
- Distractors are only n-1/n+1 for counting. L3 uses n, 11-n and 9-n.
- No scene is attached, so no flash and no manipulation. A `ten-frame` scene type and TenFrameScene.tsx exist, but it only displays. baseline-counting-quantities already uses it for subitizing.
- Reference coverage: the count-on-frame part of K.PV.1 is covered, as is "how many more make 10" (L3). Building a number on the frame is uncovered (the child never puts counters in). Sibling preschool-make-ten covers the facts, not frame building.

## Objective
The child shows a number on a ten frame by tapping cells, then says how many more make 10. Keep numbers 0-10.

## Target experience
- Reuse the `ten-frame` scene and add an interactive mode, `tap` (`target`, `prefilled`). Cells fill left to right, top row first. Tapping a filled cell un-fills it. A large "Done" button submits.
- Ladder:
  - L1: show a frame with n counters (1-5) and tap the matching numeral. This is the current format, but rendered with the scene instead of emoji text.
  - L2: "Show n" (build 1-10 by tapping).
  - L3: the frame is prefilled with n. Tap the empty cells to fill it, or pick how many more. The empty cells are highlighted as the answer.
  - L4: 0 and 10 edge cases, and "is it full?"
- Variants: 2 emoji/colours and 2 counter shapes, with seeded n so items are distinct. Aim for 40+ items.
- Feedback on a correct answer: celebrate class and a short "5 and 5 make 10".

## Misconception feedback
- Counted 6 as 5 (row-of-5 confusion): show the full top row highlighted, "A full row is 5, then 1 more."
- Answered n instead of 10-n for "how many more": highlight the filled cells in one colour and the empty cells in another, "Count the empty spaces."
- Over-fill or under-fill on build: show the count so far, with no penalty.

## Strings (en + fr, keys not baked text)
`tenFrame.count.prompt`, `tenFrame.show.prompt` ({n}), `tenFrame.more.prompt`, `tenFrame.done`, `tenFrame.hint.fullRow`, `tenFrame.hint.countEmpty`, `tenFrame.feedback.makeTen` ({a},{b}), `tenFrame.feedback.countSoFar` ({n}), `tenFrame.aria.frame` ({filled},{total}), `tenFrame.aria.cell`. French is about 30% longer, so keep prompts under 8 words.

## Reduced motion / a11y
- Scene `animationDelay` stagger is already skipped under reduced motion. The tap fill uses no animation, only a colour/outline change.
- Cells are at least 44px, with button role, aria-pressed and a live-region count announcement.
- Done is a real button, reachable by keyboard (Space/Enter on cells).

## Acceptance
- No emoji grid is left in prompt text. Every item renders through the scene.
- en and fr keys are complete. Range is 0-10 and every level has at least 8 distinct seeded items.
- Tests cover the tap-to-fill answer evaluation, reduced motion and the aria labels.

## Repos touched
subjects/mathematics (syllabus-content-p bank and plugin, plugin-engine scene type), app (TenFrameScene interactive mode, i18n), specs (spec note).
