# syllabus-g1-reads-writes-to-100 (G1) - REDESIGN

Decision: REDESIGN. Refs: G1.NUM.2 (numerals to 100, main), G1.NUM.3 (number words, adjacent).
Source: subjects/mathematics/packages/syllabus-content-g1/src/content.ts:69 (competency mathematics.G1.1 -> G1.NUM.2).

## Current state
- createNumericAnswerPlugin (template-numeric-answer), bank of ONE item per grade: grade 1 = "seventy-three" -> 73; grade 2 = 96.
- Every G1 session is 10 draws of the same single question. No variety, no ladder, no distractors, no scene.
- Child reads English/French number word text and types digits. toPresentation is a plain "equation" text. Reading-heavy.
- French "soixante-treize" is a different number-word system (60+13); only one example, no teaching feedback.
- Coverage: NUM.2 THIN (one number, no 2-digit range, no reverse direction "see digits -> pick word/quantity"). NUM.3 words to 20 uncovered by this activity (check siblings for counters/words before NEW).

## Objective
Child connects a quantity / spoken number to its numeral 1-100, and writes it with correct digit order (tens then ones).

## Target experience
- Reuse existing scenes: TenFrameScene / CountersScene (groups of ten + loose ones) and CountPathScene / NumberLineScene.
- Mode A "Show then write": scene shows N as tens-bars + ones (N 11..100); child builds the numeral with two digit-slot tiles (tens, ones), >=44px tiles.
- Mode B "Hear and write": audio (TTS, en+fr) says the number; same digit slots. No printed word at G1.
- Mode C "Which numeral?": 3 big numeral cards, scene shows quantity.
- Ladder: 1) 11-20 (teens) 2) multiples of ten 3) 21-59 4) 60-100 incl. 70s/90s (French irregulars) 5) reversal pairs (37/73) via distinct seeded items.
- Seeded generator, not a bank: avoid repeats within a 10-item session; N drawn from rung range.

## Misconception feedback
- Reversed digits (37 vs 73): slots re-highlight, tens bars shown next to the tens digit.
- Teen/ty confusion (13 vs 30), "seventy-three" written 703 or 703-style place-value concatenation: show 7 tens + 3 ones scene morphing into 73.
- Missing zero (20 written 2): empty ones slot flashes "0 ones".

## String keys (en + fr, each; French ~30% longer)
g1.rw100.prompt.show, .prompt.hear, .prompt.pick, .slot.tens, .slot.ones, .feedback.correct, .feedback.reversed, .feedback.teen, .feedback.zero, .hint.tensOnes, .aria.scene (e.g. "{tens} tens and {ones} ones"), .aria.slot, .tts.number.

## Reduced-motion / a11y
- Morph/flash animations replaced by static highlight when prefers-reduced-motion.
- Scene aria-label states tens/ones count; slots are labelled buttons; audio replay button >=44px.

## Acceptance
- >=40 distinct seeded N per grade-1 session pool across rungs; no identical consecutive items.
- Child never has to read a word at G1; en+fr keys complete; distractors are reversal/teen/zero.
- Existing tests, mastery signal and plugin id stay stable.

## Repos touched
subjects/mathematics (syllabus-content-g1, possibly template), app (scene wiring/i18n), specs (this brief).
