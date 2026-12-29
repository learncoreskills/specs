# Brief: syllabus-g1-number-words-to-20 (G1, G1.NUM.3)

Decision: REDESIGN

## Current state
- createMultipleChoicePlugin, content.ts:1020. About 14 static items, text prompt "Which number word matches N?" with 3 text options; correct always listed first in source.
- Range: words for 3,5,7,10 (grade 1) and 12,14,15,17,19,20 (grade 2). 0, 1, 4, 6, 9, 11, 13, 16, 18 never asked.
- Child reads a sentence and picks a button. No scene, no feedback beyond right/wrong, no audio.
- Coverage of G1.NUM.3 ("reads and writes number words 0-20"): reading is partial, writing is uncovered. No sibling covers it.
- Distractors are neighbours (good), but also "zero" or "five" for 10 and 15 (sound-alike teen/ty confusions are only partly covered).

## Objective
Child connects numerals, quantities and number words 0-20, and builds a word from tiles.

## Target experience
- Reuse existing scene types (CountersScene for the quantity, PickGroupScene for choosing). Check the engine for a tile/drag scene; if none, add "WordBuildScene" (small, spec first).
- Mode A (match): N counters/ten-frame shown, with the numeral. Child taps a word card (large, 56px). A speaker button reads the word aloud (TTS en/fr).
- Mode B (build): numeral shown, child taps syllable/letter tiles in order (e.g. thir + teen, six + teen) to build the word. Tiles are in a tray, with a "clear" button.
- Mode C (reverse): word shown with a speaker, child taps the matching ten-frame or numeral.
- Ladder: L1 0-10 match with counters; L2 0-10 build; L3 11-20 match with teen-pair distractors; L4 11-20 build; L5 mixed reverse.
- Seeded generator covers every number 0-20 with 12 items per session, no repeats within a session.

## Misconception feedback
- thirteen vs thirty, fifteen vs fifty: show 13 counters under "thirteen", highlight the "teen" ending, say the contrast.
- sixteen vs six, seventeen vs seven: show the ten-frame full plus extra counters ("ten and six").
- eleven/twelve irregular words: show the word beside the 10+1 and 10+2 frames.
- French: dix-sept/dix-huit/dix-neuf show as "dix" + "sept" (tiles split on the hyphen). Seize vs six, quinze vs cinq, onze/douze.

## Strings (keys, en + fr both required; fr is about 30% longer)
numwords.prompt.match, numwords.prompt.build, numwords.prompt.reverse, numwords.tile.clear, numwords.speak.label,
numwords.word.0 ... numwords.word.20 (en+fr, tile split data as arrays),
numwords.fb.correct, numwords.fb.teenVsTy, numwords.fb.teenVsUnit, numwords.fb.irregular, numwords.fb.fr.dixPlus,
numwords.aria.quantity, numwords.aria.tile, numwords.aria.slot.
Text per prompt is at most 6 words.

## Reduced motion / a11y
- Tile fly-in and counter pop replaced by an instant state change with a highlight outline when reduced motion is on.
- Every card and tile has an aria-label (the word or numeral), the quantity scene has aria.quantity ("seven counters"), the speaker button has a label, the answer slots announce filled/empty state.
- Targets at least 44px, keyboard operable for tiles.

## Acceptance
- All 0-20 appear across seeds, with both en and fr words correct (accents, hyphens).
- Each mode is playable with touch and keyboard; the reduced-motion path is tested.
- The competency still maps to mathematics.G1.2 and mastery signal behaviour is unchanged.
- Unit tests for the generator (range, distractor validity, determinism by seed); fr/en key parity test passes.

## Repos touched
- subjects/mathematics (syllabus-content-g1 bank/plugin, i18n strings)
- app (activity-engine scene, if a tile scene is needed)
- specs (a short spec if a new scene is added)
