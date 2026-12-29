# Brief: syllabus-g1-recognises-coins-and-values (G1, G1.MON.1)

Decision: REDESIGN

## Current state
- Plugin built by createMultipleChoicePlugin, inline bank in syllabus-content-g1/src/content.ts:3647 (9 items, 3 options, correct always listed first in source).
- Text-only: "A coin is marked 5. How many units?" Options repeat the number (5/6/9), so it is a read-and-pick echo, not recognition. No coin visuals.
- Items 6-9 are tagged grade 2 (notes, "two 5s = a 10 note"), outside G1.MON.1 intent.
- Distractors are arbitrary (n+1, n+4), not misconception-based.
- Sibling G1.MON.2 (counts-coins-to-20) and G1.MON.3 cover totals and paying; neither covers naming/value recognition.

## Objective
Child sees drawn coins/notes (local currency, generic "units"), names each and knows its value; compares by value, not by size.

## Target experience
- Reuse PickGroupScene (tap the coin that matches a spoken/written value) and CountersScene for matching.
- Rung 1: one coin shown with its face value; tap the matching number card (1, 2, 5, 10).
- Rung 2: a tray of 3-4 coins; "Tap the 5" / "Tap the coin worth the most".
- Rung 3: notes vs coins; tap the one worth more (a small coin can be worth more than a big one).
- Rung 4: drag-free match: 2 coins of 5 sit beside a 10 note; tap "same".
- Seeded variants: coin set, order and target value drawn per seed (>= 24 distinct items); show correct option at random position.
- Audio: speak the prompt and the value ("five units").

## Misconception feedback
- Size = value: when a larger/darker coin is chosen, show both coins with value badges and say "Bigger does not mean worth more."
- Number echo: wrong tap highlights the printed number on the coin.
- Note vs coin: show two 5 coins stacking onto the 10 note.

## Strings (en + fr, keys only)
money.recognise.prompt.value, money.recognise.prompt.tapValue, money.recognise.prompt.most, money.recognise.prompt.least, money.recognise.prompt.noteVsCoin, money.recognise.prompt.same, money.recognise.coin.label (value), money.recognise.note.label (value), money.recognise.feedback.correct, money.recognise.feedback.sizeNotValue, money.recognise.feedback.lookNumber, money.recognise.feedback.twoFivesTen, money.recognise.units (value). French ~30% longer: allow wrap.

## Reduced motion / a11y
- Coin flip/stack animation falls back to a static before/after pair.
- Each coin has aria-label "coin, 5 units" (localised); targets >= 44px (prefer 64px); do not rely on colour alone.

## Acceptance
- No prompt over 8 words; correct position randomised; >= 24 seeded variants; both locales complete; reduced-motion and aria-label verified; tests updated.

## Repos touched
subjects/mathematics (syllabus-content-g1 bank/plugin), app (scene config, coin art), specs (spec note).
