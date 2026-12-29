# Brief: preschool-story-plus-or-minus (P, K.AS.2 / PK.AS.2)

Decision: REDESIGN

## Current state
- Plugin in syllabus-content-p/src/content.ts:373 (createMultipleChoicePlugin), bank in src/banks/storyProblems.ts.
- Bank: start+change within 5/8/10 (L1 join only, L2 join+take-away, L3 mixed, less telegraphed wording).
- Child reads "You have 3 X. You get 2 more. Do you ADD or TAKE AWAY?" and picks "+" or "-". Pure text-and-button; no scene, symbols are abstract for a 3-5 year old, only 2 options (50% guess), no teaching feedback.
- Sibling preschool-solve-it covers the numeric answer for the same competency, so the answer step is covered; this activity should own "which action does the story describe".

## Objective
Child acts out the story with objects and chooses the operation by what happens (objects arrive or leave), not by reading.

## Target experience
- Scene: reuse CountersScene (objects on a tray). Story is spoken (TTS) and shown as a tiny animated scene: N objects sit on the tray, then M fly in (join) or walk out (separate).
- Interaction (touch once): child taps one of two big picture buttons (arrows "in" / "out", or "more" / "fewer" icons with +/- as secondary glyph). L2+: child then drags/taps the counters to show the result (reuses Counters), optional.
- Ladder: L1 join only, total <=5, animation plays before choice. L2 join and separate, <=8, animation plays only after the choice (confirmation). L3 <=10, story spoken only with no animation, choice then reveal.
- Variants: seeded objects, start, change and direction (about 60 distinct items today, keep).
- Max 1 short sentence on screen for PK-G1; the narration carries the story.

## Misconception feedback
- Picked + on a take-away: replay the scene, objects leave, "Some went away, so there are fewer."
- Picked - on a join: replay, objects arrive, "More came, so we have more."
- Wording cue confusion at L3 ("show up", "go away"): feedback highlights the key verb.

## String keys (en + fr, no baked text)
story.join.telegraphed, story.join.untelegraphed, story.take.telegraphed, story.take.untelegraphed (params start, change, object),
story.prompt.operation, story.option.more, story.option.fewer, story.feedback.joinHint, story.feedback.takeHint, story.aria.scene, story.aria.optionMore, story.aria.optionFewer. French is about 30% longer, so allow wrap in buttons.

## Reduced motion / a11y
- prefers-reduced-motion: objects appear or disappear in place with a fade and no flying; final state shown statically.
- Targets at least 44px (aim 64px). Scene has aria-label describing the story with counts; options labelled "add" / "take away" for screen readers. Narration via existing TTS.

## Acceptance
- No digit-and-symbol-only choice; the scene shows the action; both locales complete; bank still seeded and deduped; the existing test story-plus-or-minus.test.ts updated; coverage gate stays green.

## Repos touched
- subjects/mathematics (bank, content, tests, i18n keys), app (Counters scene variant or story mode only if the existing scene cannot animate join and leave).
