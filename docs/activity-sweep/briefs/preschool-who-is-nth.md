# Brief: preschool-who-is-nth (grade P)

Decision: TWEAK (tap the object in the row itself; add "last"; off-by-one feedback). Competency `math.number-sense.preschool-ordinals` (mathematics.P.38, K.NUM.14 "First to fifth ... and last").

## Current state
- `createMultipleChoicePlugin`, bank `buildWhoIsNthBank` in `syllabus-content-p/src/banks/ordinals.ts:18`.
- Prompt = emoji row joined as text + "Which one is 3rd?" (FR "Lequel est le 3e ?"); options are the same emoji re-listed as text buttons, answer first then the rest of the row.
- Range: L1 3 objects, 1st-3rd; L2 5 objects, 1st-5th; L3 5 objects, row reversed (emoji order flipped, still read left to right, so L3 adds no new idea). About 5 starts x (3+5+5) = ~65 items before dedupe.
- Distractors: all other objects in the row, no misconception targeting. Sibling activities (`ordinal-or-count`, `colour-the-nth`) cover the same row; none covers "last" or a vertical/right-to-left line.
- Flaws: the row is text in the prompt, so the child picks from a duplicate list (no direct manipulation); no position cues; strings baked as text in the bank ("1st" in prompt).

## Objective
Child taps the Nth object directly in a visible line, learning that ordinal = position from the start.

## Target experience
- Scene: reuse `PickGroupScene` / row of large tap cards (72px) with a "START" flag and arrow at the beginning of the line (a runner/animal queue rather than random emoji at L1). No separate option list: the row is the answer set.
- Ladder: L1 queue of 3, 1st-3rd plus "last"; L2 queue of 5, 1st-5th plus "last"; L3 line direction varies (right-to-left with flag on the right, or vertical top to bottom) so position is counted from the flagged start.
- Variety: rotate OBJECTS/animals, seeded start and n; no repeat of the same (row, n) in a session; keep >=30 distinct items.
- Teaching feedback on correct: object bounces, small ordinal badges 1st..Nth pop in along the line.

## Misconception feedback
- Tapped the (n-1) or (n+1) neighbour: count aloud from the flag with badges lighting 1, 2, 3 up to the target ("Start at the flag and count: 1, 2, 3").
- Counted from the wrong end (L3 / last): flag pulses at the true start.
- Tapped the first when asked "last" (or vice versa): highlight both ends, "First is at the flag, last is at the end."

## String keys (en + fr; French ~30% longer)
`whoIsNth.prompt` ({ordinal} placeholder: "Tap the {ordinal} one" / "Touche le {ordinal}"), `whoIsNth.ordinal.1` .. `.5`, `whoIsNth.ordinal.last` (en: 1st..5th, last / fr: 1er, 2e, 3e, 4e, 5e, dernier), `whoIsNth.flag.start` (START / DÉPART), `whoIsNth.hint.countFromStart`, `whoIsNth.hint.neighbour`, `whoIsNth.hint.ends`, `whoIsNth.correct`, `whoIsNth.itemLabel` (aria: "{object}, position {n}" / "{objet}, position {n}"), `whoIsNth.objects.*`. No baked text/emoji strings in prompts.

## Reduced-motion / a11y
- prefers-reduced-motion: badges appear instantly, no bounce; flag pulse replaced by a static outline.
- Each card aria-label gives object name and position; the row has a role="group" label ("Line of 5, start on the left"); prompt read aloud via TTS using the keys above.
- Targets >=44px (aim 72px) with spacing; 5 cards fit 320px width.

## Acceptance
- Plugin renders a tappable row scene (no re-listed option buttons); "last" appears at L1-L3.
- Bank >=30 distinct seeded items; L3 includes reversed/vertical direction with a flagged start.
- en/fr keys present; ordinals bank test updated (`tests/who-is-nth.test.ts`); misconception hints wired.
- Validate: `scripts/validate.ps1 -Repo all`.

## Repos touched
mathematics (syllabus-content-p bank + test, i18n strings), app (row/queue scene config if PickGroupScene lacks a start flag and badges), specs (tasks note).
