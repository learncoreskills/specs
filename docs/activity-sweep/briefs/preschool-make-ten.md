# Brief: preschool-make-ten (K.AS.4, map P.44) — REDESIGN

Decided 2026-10-03. Source: `subjects/mathematics/packages/syllabus-content-p/src/content.ts:599` (A68).
Repos: `subjects/mathematics` (bank `src/banks/numberFacts.ts` buildMakeTenBank, strings), `app` (ten-frame scene made interactive only if `ten-frame` cannot take a tap-to-fill mode).

## Current state
Multiple choice, 3 levels, 5 + 8 + 6 items. L1 partners 5,9,1,8,2 ("5 and ___ make 10."), L2 3,4,6,7 with blank either side,
L3 "Which pair makes 10?" with text pairs. Distractors are the addend itself and +/-1 (decent). Pure text sentence + buttons: the
child reads an equation and picks a number; no scene, no manipulation, no aria label, no teaching feedback. Range 1-9 is full
(K.AS.4 FULL on coverage). Sibling `preschool-ten-frame` (L3 "how many more fill the frame") shows frames but only counts, and
`preschool-number-sentences` is symbolic. Format is the weakness; K-level (3-5y) reader burden too high.

## Objective
Child fills a ten frame to exactly 10 and discovers/states the partner for any 1-9.

## Target experience
- Reuse `ten-frame` scene (already renders seeded frames/emoji); add tap-to-fill of empty cells if not present, with a Touch Once style tap per counter.
- Flow: frame shows `a` counters of colour A; prompt "Fill it to make 10" -> child taps empty cells (colour B) until full -> frame glows at 10 -> number of new counters announced as the partner ("5 and 5").
- Ladder: L1 partners 5,9,1,8,2 (frame pre-split by row) · L2 3,4,6,7, counters scattered (not row-aligned) · L3 no frame: two hands/groups, "which pair fits the ten frame?" with picture pairs, or hidden counters (flash then fill).
- Keep >=4 distinct seeded layouts per `a` (emoji, colour, which row), dedupe stays; no equation text at PK.

## Misconception feedback
- Answer = a (same number again): show doubled frame overflow, "5 and 5 is 10 only when a=5".
- Answer = 11-a / 9-a (off by one): re-run count pad by pad on the frame with numbers 1..10.
- Over-filling is blocked softly (cell bounces back), never just "try again"; after 2 misses fill one cell for the child.
- Reveal ends with both groups side by side and spoken "a and b make ten".

## en + fr string keys (French ~30% longer; check button fit)
`makeTen.prompt` ("Fill it to make 10" / "Remplis pour faire 10"), `makeTen.partner` ("{a} and {b} make 10" / "{a} et {b} font 10"),
`makeTen.feedback.same`, `makeTen.feedback.offByOne`, `makeTen.feedback.reveal`, `makeTen.pickPair` ("Which pair fills the frame?" / "Quelle paire remplit le cadre ?"),
aria: frame with filled count ("5 of 10 filled"), empty cell button "add counter", full-frame announcement.
No baked text/emoji equations in bank; scene data carries filled, emoji, colour.

## Reduced motion / a11y
Counters appear without bounce/slide; glow replaced by a static border; targets >=44px; screen reader announces "5 filled, 5 empty. Tap to add" and the final "10, full";
text-prompt fallback for unknown scenes.

## Acceptance
Frame must reach exactly 10 before success; partner derived from taps not read from a sentence; all strings en+fr; deterministic seeds (no `Math.random()`);
all 9 partners reachable; `preschool-ten-frame` and `preschool-number-sentences` unchanged; syllabus-coverage test P.44 still passes (update the
`e.en.options[0] + firstNumber(prompt) = 10` assertion to scene data).
