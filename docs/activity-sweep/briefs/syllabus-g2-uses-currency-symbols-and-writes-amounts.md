# Brief: syllabus-g2-uses-currency-symbols-and-writes-amounts (G2, G2.MON.1)

Decision: REDESIGN (no NEW rows; MON.2 and MON.3 are covered by siblings).

## Current state
- createMultipleChoicePlugin, static bank of 7 hand-written items (3 at grade 1, 4 at grade 2), content.ts:2294.
- Three "which symbol is the euro/pound/dollar" items, then four "which correctly writes X" items.
- No seeded generation, no ladder, no visuals. Text-only prompt, three text buttons. Distractors are format slips (no decimal point, p with £, c after $) but give no feedback.
- Only 4 distinct G2 items, so a child sees repeats fast. The "c" suffix for euro cents is never tested. French strings are inline, not keys.

## Objective
Child reads a priced item or a coin/note collection and writes the amount correctly in the chosen currency (EUR c / USD ¢ / GBP p), choosing the right symbol position, decimal point and cent/pence form.

## Target experience
- Template: reuse the existing pick-group/counters scene style (activity-engine scenes: PickGroupScene, CountersScene). A shop-shelf scene shows an item with a price tag and a coin tray. Add a "price tag" renderer only if needed.
- Interaction A (symbol): tap the coin or note pile of the named currency, then drag or tap the matching symbol chip onto the tag.
- Interaction B (write): the tag shows coins (for example 1 coin of 2 + 1 coin of 50). The child builds the written amount from tiles: [symbol][digits][.][digits] or [digits][c/p/¢]. The tag updates live.
- Ladder, seeded: L1 match symbol to currency (3 currencies). L2 small cent/pence-only amounts (50c, 20p). L3 whole units + cents (€5.20, £3.40, $2.50). L4 both forms of one amount (€0.50 = 50c), with 0 digit traps (€5.05).
- Bank becomes a seeded generator: at least 30 distinct items; currency varies by locale default but all three appear.

## Misconception feedback
- €520 : "Cents go after the dot" (animate the dot tile into place).
- £50p / $2.50¢ : double units, "one unit is enough: £0.50 or 50p".
- 5.2 for 5.20 : "Money uses two digits after the dot".
- p50 / 50 before the symbol for € vs $ : show symbol-position hint.
- Each wrong try shows the coins next to the written amount, not a bare "incorrect".

## Strings (en + fr, keys only)
activity.currency.prompt.symbol, .prompt.write, .prompt.both, .hint.dot, .hint.twoDigits, .hint.oneUnit, .hint.symbolPosition, .feedback.correct, .feedback.tryAgain, .scene.label (screen reader: "Shop shelf with price tag and coins"), .tile.symbol.eur/usd/gbp, .unit.cent/penny/centUsd, .currency.name.eur/usd/gbp. French ~30% longer; keep prompts <= 8 words.

## Reduced motion / a11y
- Tiles snap without animation; static outline on correct place. Targets >= 44px, tap-to-place as an alternative to drag. aria-label on each coin and tile ("2 euro coin"). Read amounts aloud via the label, not baked text.

## Acceptance
- No text-only multiple choice remains. Seeded items vary, no repeat within a session of 10. All three currencies, both cent and unit forms. Every distractor has a misconception hint. en/fr key parity test passes. Reduced-motion test.

## Repos touched
- subjects/mathematics (syllabus-content-g2 content.ts, index.ts, i18n keys), app (activity-engine scene, if the price-tag renderer is new), specs (spec note).
