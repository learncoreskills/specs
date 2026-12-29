# Brief: preschool-numeral-twins (PK.NUM.6) — TWEAK

Decided 2026-10-03. Source `syllabus-content-p/src/content.ts:137`, bank `src/banks/numeralTwins.ts`, template `template-true-false`.
Repos: `subjects/mathematics` (bank, strings; template only if audio/visual statement needs it), `app` (only if statement rendering needs a tweak).

## Current state
True/false, 3 levels, ~150 seeded entries, half true. Prompt is a text string: numeral (plain, keycap emoji, or "⭐ n ⭐")
then "Is this a N?" / "C'est bien le N ?". L1 = 1–5, L2 = 0–9 (offset-walk wrong numeral), L3 = 0–9 with look-alikes (6/9, 2/5, 3/8, 1/7).
Coverage: PK.NUM.6 FULL (naming 1–5 here; matching to set size is covered by sibling `preschool-show-the-number`;
`preschool-number-hunt` covers finding). Range exceeds PK (0–9), which is fine (zero appears at L2).
UX: **flat**. The child reads a sentence and taps yes/no; pre-readers cannot read "Is this a 6?", the numeral is a
text glyph (keycap emoji renders differently per OS, the star style adds noise), no teaching feedback, no scene.
Template true-false has no scene support; engine has no numeral-card scene, so a full REDESIGN would need a new scene
for little gain: the skill (see a numeral, judge it) is legitimately a recognition task.

## Objective
Child tells a numeral from its look-alike twin by sight, with minimal reading, and learns why on a miss.

## Target experience
- Keep true/false (Yes / No big buttons) but change the statement to a visual comparison: **two big numeral cards**
  side by side ("Same number?" / "Même nombre ?"), one in a different style (plain, rounded, dotted-outline), the second either
  the same numeral in another style (true) or a look-alike twin (false). Removes the long sentence; the child compares, not reads.
- Speak the short prompt via the existing TTS/audio path if the app has one (check `app` for speech helper before adding).
- Ladder: L1 1–5, twins only far apart (1 vs 4) · L2 0–9, mixed · L3 look-alikes (6/9, 2/5, 3/8, 1/7, 0/6), no rotated/mirrored glyphs.
- Variety: >=3 styles x pairs, seeded order, each statement unique (keep `dedupe`).
- Drop keycap emoji and star wrapper (inconsistent rendering); use plain digits in large font via statement markup the app already renders.
- Optional L3 extra: after a correct "same", show matching dot group via `counters` scene (only if the template accepts a scene; else skip).

## Misconception feedback
Wrong on a look-alike: short teaching line naming the cue ("6 curls open at the top, 9 at the bottom" / "le 6 a la boucle en bas,
le 9 en haut"), highlight the differing part. Wrong on a far pair: "These are different numbers" only.

## en + fr string keys
`numeralTwins.prompt` ("Same number?" / "Même nombre ?"), `numeralTwins.yes`, `numeralTwins.no`,
`numeralTwins.feedback.same`, `numeralTwins.feedback.diff`, per-digit twin hint `numeralTwins.hint.<a>-<b>` for 6/9, 2/5, 3/8, 1/7, 0/6,
aria-label per card ("the numeral 6" / "le chiffre 6"). French ~30% longer: check button width.

## Reduced motion / a11y
No flip or slide animation between cards; fade only, none under reduced motion. Buttons >=44px. Each card has an aria-label
with the numeral; do not rely on style (color/font) to convey sameness.

## Acceptance
No sentence longer than 4 words on screen; all strings in en+fr and tested for both locales; half true at every level;
deterministic seeds (no `Math.random()`); existing bank tests updated (`tests/banks.test.ts` A03 and LOOKALIKES case).
