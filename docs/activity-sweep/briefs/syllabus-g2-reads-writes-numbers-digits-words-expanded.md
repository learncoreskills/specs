# Brief: syllabus-g2-reads-writes-numbers-digits-words-expanded (G2, G2.NUM.3)

Decision: REDESIGN (text quiz -> build-the-number manipulation with base-ten blocks).

## Current state
- `createMultipleChoicePlugin`, static bank of 6 text items (content.ts:634), 3 are tagged grade 1.
- Prompts are read-and-pick; no scene, no seeded variety, no ladder. Range seen: 207-870 only.
- Distractors are fine in spirit (digit swap 270/207, placeholder-zero 305, 600+300+5) but are not generated.
- FR words are mixed with English-only logic (e.g. 870 "quatre-vingt-sept" distractor is wrong for 870 pattern, fine as 87).
- Covered: G2.NUM.3 digits<->words<->expanded, but only 6 fixed items; no 1-999 spread, no zero-placeholder drill, no writing.

## Objective
Child builds a 3-digit number with hundreds flats, tens rods and ones cubes, and links its numeral, its words and its expanded form (352 = 300 + 50 + 2), 100-999 incl. zeros (305, 460, 700).

## Target experience
- Reuse CountersScene (tap to add/remove blocks in three columns) or add a `PlaceValueScene` variant of it (new scene only if CountersScene cannot take 3 columns).
- Modes (seeded, 3 per round mix):
  1. Show numeral: child builds blocks to match (tap +/-).
  2. Show blocks: child taps the matching numeral card (3 cards, big).
  3. Show expanded form 300 + 50 + 2 with blocks appearing as each part is spoken; pick the numeral / the word card.
  4. Numeral -> word (spoken via TTS, word cards short).
- Ladder: L1 100-199, no zeros, build only; L2 to 999, one zero placeholder (305, 460); L3 words and expanded matching, distractors mixed; L4 no blocks shown, expanded <-> words.
- Generator: seeded; >= 40 distinct numbers per level; never repeat last 5 numbers.
- Touch targets >= 44px (blocks stepper buttons 56px).

## Misconception feedback
- Placeholder zero (305 vs 350): show blocks for the chosen number next to the target, "no tens rods in 305".
- Digit reversal (729 vs 792): highlight hundreds/tens column in colour.
- Value confusion (600+300+5): flats count vs digit; animate 6 flats then 3 rods.
- FR/EN words: "soixante-dix", "quatre-vingts" for FR numbers; spoken via locale voice.

## Strings (en + fr, keys, no baked text)
math.g2.numwords.prompt.build, .prompt.pickNumeral, .prompt.pickExpanded, .prompt.pickWords,
.label.hundreds, .label.tens, .label.ones, .label.stepperAdd, .label.stepperRemove,
.hint.zeroPlaceholder, .hint.digitOrder, .hint.valueOfDigit, .feedback.correct, .feedback.tryAgain,
number-word keys 0-9, 10-19, tens, "hundred" (FR cent/cents rule: 200 -> "deux cents", 205 -> "deux cent cinq"). FR ~30% longer: keep word cards wrap-safe.

## Reduced motion / a11y
- Block drop-in animation replaced by instant appear when prefers-reduced-motion.
- aria-label per column ("3 hundreds"), live region announces total; word cards readable by TTS.
- Colour not sole cue: hundreds/tens/ones also differ by size/shape.

## Acceptance
- >= 40 distinct seeded items per level; zero-placeholder items on L2+.
- Bank grade tags correct (G2 only); no grade-1 items.
- en and fr keys complete; French number-word rules unit tested for 70-99, 200, 300 etc.
- Mastery signal unchanged; plugin id unchanged.
- Tests + coverage pass via scripts/validate.ps1.

## Repos touched
- mathematics (syllabus-content-g2: content.ts, new generator), app (activity-engine scene, i18n), specs (this brief).
