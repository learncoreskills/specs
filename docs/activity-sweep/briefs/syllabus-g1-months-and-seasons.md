# Brief: syllabus-g1-months-and-seasons (G1.TIM.2)

Decision: REDESIGN (+ NEW:days-of-week-order)

## Current state
- subjects/mathematics/packages/syllabus-content-g1/src/content.ts:631, createFillInBlankPlugin, bank of 2 items.
- Item 1: "The month after January is ___." (typed "February"). Item 2: season after winter (typed "spring"), tagged grade 2.
- No generation, no ladder, no distractors, no scene. Child types a word (spelling + keyboard, French accents "février").
- Covers only a sliver of G1.TIM.2: 2 of 12 months, 1 of 4 seasons. Days of the week not covered anywhere in G1 (siblings: hour-half-hour G1.TIM.1, finds-date-on-calendar G1.TIM.4).

## Objective
Child puts months and seasons in order and links months to seasons, by dragging, with no typing.

## Target experience
- Reuse an existing engine ordering/sequence scene (app/apps/web/src/activity-engine/scenes/); if none fits, use a ring/strip scene with drag-to-slot.
- Level 1: seasons wheel, 4 picture cards (snow, flowers, sun, leaves) dragged into the cycle in order.
- Level 2: month cards (12) in a year strip; drop January..June, then full year; "which comes next" with a gap to fill by tapping 1 of 3 cards.
- Level 3: "before / after" gaps anywhere in the strip (e.g. between March and May); drag month onto its season picture.
- Seeded generation: random start month and gap position, so many distinct items per session (>=20).
- Month names appear on the card as text plus the month number; season cards use picture + word. Read-aloud on tap.

## Misconception feedback
- Swapping neighbours (June/July): card bounces back, strip highlights the neighbour, "Look: June comes before July".
- Seasons begin at wrong month or wrap-around (December -> January): show the loop arrow from December back to January.
- Season/month mismatch: show the picture of the weather for that month.

## Strings (en + fr, keys only)
months.prompt.order, months.prompt.next, months.prompt.between, months.prompt.season, months.name.01..12, seasons.name.winter/spring/summer/autumn, months.hint.neighbour, months.hint.wrap, months.hint.season, months.feedback.correct, months.aria.card, months.aria.slot, months.aria.strip. French ~30% longer (e.g. "septembre", "printemps"); cards must wrap/abbreviate with full aria-label.

## Reduced motion / a11y
- Tap-to-select then tap-to-place as an alternative to drag; no bounce, use a colour outline when reduced motion is on.
- Cards >=44px (target 56px), aria-labels per card and slot, keyboard order, live region for results.
- Seasons never conveyed by colour alone.

## NEW:days-of-week-order
- Not covered by any G1 activity (K.TIM.2 is K only). Action: arrange 7 day cards, "what day comes after/before", weekend highlight. Same drag strip scene, own plugin, own strings (days.name.mon..sun).

## Acceptance
- No typed input. >=44px targets. en+fr keys complete, no baked text. Seeded items cover all 12 months and 4 seasons. Reduced-motion path tested. Unit tests for generator and distractor/hint logic; coverage gate passes.

## Repos touched
subjects/mathematics (syllabus-content-g1, new bank/generator), app (scene reuse or small extension, i18n), specs (this brief, NEW spec if approved).
