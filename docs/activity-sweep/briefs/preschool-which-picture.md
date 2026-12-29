# Brief: preschool-which-picture (grade P)

Decision: TWEAK (leaning REDESIGN-lite: move to the existing PickGroupScene). Competency `math.subtraction.preschool-take-away` (PK.AS.1, mathematics.P.8).

## Current state
- `createMultipleChoicePlugin`, bank `buildLeftPictureBank` in `syllabus-content-p/src/banks/arithmetic.ts:145`.
- Prompt = text + emoji grid (remaining emoji then crossed-out X marks) + "Which picture shows what is left?"; options are emoji rows rendered as text labels.
- Range: starts 2-10, removed 1..start-1, 3 levels (2-6 / 7-8 / 9-10), ~45 items before dedupe. Reference row PK.AS.1 caps at 5, so L2/L3 exceed PK (fine as stretch, not a gap).
- Distractors: number removed, the start, plus filler (numericDistractors). Good misconception coverage (answers "how many taken", "how many at start").
- Flaw: remaining emoji are listed first in the prompt row, so the child can match by looking, not by taking away. Pure read-and-pick with a text button; no animation of removal.
- Sibling `preschool-how-many-left` covers the same competency with numeric answer; PK.AS.1 "one more" half is uncovered by both (only take-away). Not a NEW, same skill.

## Objective
Child sees a set, watches/does the take-away, then chooses the picture of what remains.

## Target experience
- Scene: reuse `PickGroupScene` (options as real emoji groups, large tap cards) with `CountersScene` style removal for the prompt: start row of N objects, tap/drag B of them to fade away (or auto-animate on "play"), then pick the group that is left.
- Start row all same objects (no X marks pre-grouping the answer); X/fade-out is the animation.
- Ladder: L1 start 2-5 (match PK cap), L2 6-8, L3 9-10. Keep 3 options (not 4) at L1.
- Variety: rotate OBJECTS; seeded, no repeated start/removed pair within a session.
- Option cards >=44px (target 72px), groups arranged in fives/ten-frame rows.

## Misconception feedback
- Picked removed count: "Those are the ones that went away. Count the ones still here."
- Picked start count: "That is how many we began with. Some left!"
- Picked other: replay the removal animation and count aloud the remaining objects.

## String keys (en + fr; French ~30% longer)
`whichPicture.prompt` (Which picture shows what is left? / Quelle image montre ce qui reste ?), `whichPicture.tapToTake`, `whichPicture.hint.removed`, `whichPicture.hint.start`, `whichPicture.hint.recount`, `whichPicture.correct`, `whichPicture.optionLabel` (aria: "{n} {object}" / "{n} {objet}"), `whichPicture.objects.*` names. No baked text in emoji rows.

## Reduced-motion / a11y
- prefers-reduced-motion: objects dim with an X overlay instead of flying/fading; no timed auto-play.
- Each option has an aria-label with count and object; the start row has a live-region summary ("5 apples, 2 taken").
- Prompt read aloud (TTS) with key above; no text needed beyond the prompt.

## Acceptance
- Plugin renders PickGroupScene; removal is interactive or animated; remaining objects not pre-grouped.
- Bank keeps >=30 distinct seeded items, L1 within PK cap of 5.
- en/fr keys present; banks test updated (`tests/banks.test.ts` A12); misconception hints wired.
- Validate: `scripts/validate.ps1 -Repo all`.

## Repos touched
mathematics (syllabus-content-p bank + tests, i18n strings), app (scene config/mapping only if PickGroupScene lacks removal prop), specs (spec/tasks note).
