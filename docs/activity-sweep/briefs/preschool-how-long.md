# preschool-how-long (G p, K.TIM.3 / mathematics.P.57)

Decision: REDESIGN

## Current state
- Plugin `createMultipleChoicePlugin`, bank `buildHowLongBank` (syllabus-content-p/src/banks/measureMore.ts:282).
- 8 activities (blink 1s ... sleep 10h) with emoji + text label; question text "Which takes LONGER / LESS TIME?" and two text+emoji buttons.
- L1 ratio >=300, L2 40-300, L3 5-40; <=12 pairs per band, dedupe; roughly 20-25 items, alternating longer/shorter.
- Single distractor (the other activity), no misconception logic, no teaching feedback, no scene, text-heavy for PK-K.
- Coverage of K.TIM.3 is complete in concept (compare two durations), but only by reading and picking. Sibling time activities (P.55, P.56) do not cover duration.

## Objective
Child feels duration: compares two activities by watching them "run" side by side, then taps the one that takes longer (or shorter).

## Target experience
- Reuse `PickGroupScene` (two large picture cards) with a new "duration race" overlay: on prompt, two progress bars/sand timers fill at proportional (compressed, log-scaled) speeds, so the long one visibly keeps going.
- Interaction: child taps a card (>=44px, ideally 96px); optional "watch again" button.
- Ladder: L1 seconds vs hours (blink vs sleep); L2 clear gap (brush teeth vs film); L3 closer (story vs bath, film vs school). Add a "which is shorter" variant at L2+. Add more activities (eat a snack, walk to the shop, wash hands, wake-to-bed day) so >=36 distinct seeded items.
- Voiceover reads the prompt (audio, short text: "Which takes longer?").

## Misconception feedback
- Picking the more exciting/familiar over longer: "Watch the bar - sleeping keeps going and going."
- Confusing "longer time" with "longer object" (L3): replay race, highlight the bar that ended last.
- Wrong on "shorter" variant: replay and flash the bar that finished first.
- Correct: short celebratory line naming both durations in words ("a blink is quick, sleep is a whole night").

## i18n keys (en + fr both, ~30% longer fr)
howlong.q.longer, howlong.q.shorter, howlong.watchAgain, howlong.fb.correct.longer, howlong.fb.correct.shorter, howlong.fb.hint.replay, howlong.fb.hint.bar, howlong.act.<slug>.label for each activity (blink, clap, brush, story, bath, film, school, sleep, snack, wash, walk), howlong.a11y.race, howlong.a11y.card, howlong.a11y.barFilled.

## Reduced-motion / a11y
- prefers-reduced-motion: show two static bars of final proportional lengths with labels (no animation), still tappable cards.
- Screen reader: each card aria-label = activity name; race region aria-live announces "Blink takes a moment. Sleep takes a long time."; do not rely on colour alone.

## Acceptance
- Bank has >=36 distinct seeded items across 3 levels; both prompt variants present; no baked text, all strings keys in en and fr.
- Race animation proportional (log-scaled) and replayable; reduced-motion fallback tested.
- Targets >=44px; scene tests, bank tests (ratio bands) and a11y checks pass; validate.ps1 ALL PASS.

## Repos touched
- mathematics (syllabus-content-p bank + i18n), app (activity-engine scene overlay), specs (this brief / sweep table).
