# Brief: preschool-empty-basket (A27, grade P) - REDESIGN

Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:310 | bank: src/banks/zero.ts (buildEmptyBasketBank)
Reference: K.NUM.13 "Zero as none" (uses 0 for an empty set, puts it before 1); competency `math.number-sense.preschool-zero` (P.37).

## Current state
- MC template. Prompt is baked text with emoji string: "🧺 🍎🍎🍎\n\nHow many are left in the basket?" (en/fr inline, not keys).
  Empty case is literal text "🧺 (empty, was 🍎)" - English-only words inside the visual (fr is not translated: fr also shows "(empty, was ...)").
- No `scene`; child reads text and picks a numeral button. Nothing is removed, so "left" is never seen happening.
- Range 0-5 (L1 start 3, L2 start 5, L3 start 0-5), ~35 items after dedupe; distractors via numericDistractors (0..max(start+2,6)).
- Siblings: is-zero-a-number (true/false text) covers the concept only verbally. Row K.NUM.13 is partial here: 0-as-empty-set yes, "put 0 before 1" no.
  Verdict PARTIAL. Format is a text quiz: REDESIGN.

## Objective
Child sees objects leave the basket one by one and ends at an empty basket, then picks the numeral (0 included).

## Target experience
- Reuse existing `counters` scene with operator "-": groups [{emoji,count:start},{emoji,count:removed}] then "= ?"; count 0 renders an empty tray
  (verify empty-tray styling shows a basket outline; if not, add a small "empty" CSS state in app, not a new scene type).
- Prompt short: "How many are left?" Options are big numerals (>=44px). Tap-once flow per 050.
- Ladder: L1 start 3, remove 1-3 (answer 0 appears in ~1/3 of items). L2 start 5, remove 1-5. L3 start 0-5 incl. "0 take away 0" and
  "nothing in the basket, add nothing"; finish with order cue: options 0,1,2 shown on a mini number line (reuse `number-line` scene) so 0 sits before 1.
- Seeded variants: 3+ emoji per (start,removed) pair; dedupe; answer position shuffled.

## Misconception feedback
- Chose 1 when empty (counting the basket): "The basket is not a thing to count. Nothing is left: zero."
- Chose the starting count (ignores removal): "Some went away. Count what stays."
- Off-by-one: "Count again, touching each one."

## String keys (en + fr, no baked text)
- activity.empty-basket.prompt ("How many are left?" / "Combien en reste-t-il ?")
- activity.empty-basket.hint.zero, .hint.removed, .hint.recount
- activity.empty-basket.aria.scene ("{start} things, {removed} taken away" / "{start} objets, {removed} enlevés")
- Remove "(empty, was X)" text from the bank; empty state is visual only. French ~30% longer: prompt <= 6 words.

## A11y / reduced motion
- Scene aria-label with counts; options >=44px. Reduced-motion: objects shown as already removed (faded) with static strike-through, no pop/bounce.

## Acceptance
- Bank has scene index-aligned with answer (start - removed == numeral), range 0-5, answer 0 present at every level, no "(empty" text in prompts.
- Tests in tests/empty-basket.test.ts updated; en+fr keys present. validate.ps1 -Repo mathematics ALL PASS (and app if CSS touched).

## Repos touched
- subjects/mathematics (zero.ts, tests, locale strings); app: only empty-tray CSS if needed.
