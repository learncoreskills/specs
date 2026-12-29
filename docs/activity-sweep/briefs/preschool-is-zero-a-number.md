# Brief: preschool-is-zero-a-number (A28, grade P) - REDESIGN

Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:316 | bank: src/banks/zero.ts (buildIsZeroANumberBank)
Reference: K.NUM.13 (uses 0 for an empty set, puts it before 1); competency `math.number-sense.preschool-zero` (P.37).

## Current state
- True/false template, no scene. 16 items: L1 five "There are zero here." (emoji container, text "(empty)" baked into the
  string, fr "(vide)"), L2 ten "Both have zero inside / one has more" on two empty containers, L3 six abstract
  statements ("Zero is a number, just like 1 and 2", "Zero is the same as one").
- Child reads a sentence and presses True/False. L3 is pure reading (abstract, wrong for age 3-5, long for fr).
- Strings are baked in the bank (en/fr inline, "(empty)" in the visual), not keys. L2 pairs are near-duplicates and the
  false item is semantic trivia. Only 5 L1 items, 0 variety by seed. Distractor logic: none (binary).
- Coverage: "0 for empty set" covered; "puts it before 1" uncovered here. Sibling `preschool-empty-basket` does
  subtract-to-zero numeral choice (text emoji, 0-5). Verdict THIN. Ux: flat.

## Objective
Child sees an empty vs non-empty container and acts: tap the one that shows zero; place 0 before 1 on a line.

## Target experience
- Template: multiple-choice + existing `pick-group` scene (groups index-aligned with options). One group has count 0
  (rendered as an empty basket outline, tappable) - confirm PickGroupScene supports count 0; if not, add empty-slot
  rendering in the scene (small app change). No new scene type.
- Prompt (short): numeral 0 big + "Tap the basket with 0." Variants: 0 vs n (n 1-5); two empty containers (different
  kinds) vs one with items -> both empties are zero, pick any empty; same-looking sizes so size is not a cue.
- Ladder: L1 empty vs 1-3 items, 2 groups. L2 3 groups, empty hidden among full ones of different sizes/containers,
  also "which numeral is for an empty basket" with 3 numeral cards. L3 `number-line` scene 0-5: "Where does 0 go?" (tap the
  slot before 1), distractor after 5 or on 1.
- Seeded variants: container x objects x position of empty, >=24 distinct items across levels; dedupe; vary emoji.
- Drop the abstract sentences (L3 text) entirely.

## Misconception feedback
- Chose a group with 1 item: "One is one thing. Zero is none."
- Chose smallest nonempty group: "Zero means nothing inside - look for the empty one."
- Put 0 after 5 / on 1: "Zero comes first, before 1."

## String keys (en + fr, no baked text)
- activity.is-zero.prompt.tap-zero ("Tap the basket with {n}." / "Touche le panier avec {n}.")
- activity.is-zero.prompt.which-numeral, .prompt.where-zero
- activity.is-zero.hint.one-not-zero, .hint.empty-means-zero, .hint.zero-first
- scene aria keys: scene.group.empty ("empty basket" / "panier vide"), scene.group.count ("{n} objects")
- Remove inline "(empty)/(vide)" from visuals. Prompts <= 6 words en; fr ~30% longer, check wrapping.

## A11y / reduced motion
- Targets >=44px, empty basket outline has visible border (not invisible tap area) and aria-label "empty basket".
- Reduced-motion: static highlight + check icon, no bounce/shake. Do not rely on colour alone.

## Acceptance
- zero.ts true-false bank replaced; content.ts:316 switches to createMultipleChoicePlugin (pluginId unchanged; check
  progress/competency links and tests/is-zero-a-number.test.ts updated). Invariants: exactly one correct group has count 0 (or
  any empty), scene index-aligned, levels 1-3 present, en+fr keys complete. validate.ps1 -Repo mathematics ALL PASS (+ app if scene changed).

## Repos touched
- subjects/mathematics (zero.ts, content.ts, tests, locale strings); app only if PickGroupScene lacks count-0 rendering.
