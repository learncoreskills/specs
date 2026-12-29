# Brief: preschool-show-the-number (A04, grade P) - TWEAK

Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:144 | bank: src/banks/showTheNumber.ts
Reference: K.NUM.7 (read numerals 0-20, match to a quantity); competency `math.number-sense.preschool-numeral-quantity` (P.31).

## Current state
- MC template, prompt "Which group shows N?" with each option a text-emoji block (no `scene`), so it
  renders as buttons, not the 049 tap-the-object field used by `preschool-which-has-more`.
- Range 1-10 only: L1 n<=5 (3 options, >=2 apart), L2 n<=10 (4 opts incl. n+-1), L3 scattered within +-4. 4 variants per n.
- Distractor logic is good (distinct emoji per option, neighbours at L2, scattered at L3).
- Gaps vs K.NUM.7: 0 and 11-20 missing here. Siblings: zero -> `preschool-empty-basket`/`is-zero-a-number`;
  teens -> `preschool-teen-numbers` (decomposition, K.PV.2); numeral naming -> `number-hunt`. So 0 is
  covered elsewhere; 11-20 numeral-to-quantity is the real gap. Verdict PARTIAL.

## Objective
Keep the skill (numeral -> quantity) but make the child tap objects in a play field, and widen to 11-20.

## Target experience
- Template: existing multiple-choice + `pick-group` scene (no new scene type). Set `scene: {type:"pick-group",
  groups:[{emoji,count}...]}` index-aligned with options, as in `banks/moreFewer.ts:72`.
- Prompt shows the big numeral (short text); child taps an object of the group that matches. Rows in fives.
- Ladder: L1 n 1-5, 3 groups far apart. L2 n 1-10 incl. n+-1 group. L3 n 6-20 (teens included, groups in
  fives/ten-frame-like rows, distractors n+-1/+-2 and a digit-swap trap such as 12 vs 21 when both fit).
- Keep 4 seeded variants per n; dedupe; options never a contiguous run; vary emoji per option.
- Optional later: 0 as an "empty" group at L3 (only if pick-group supports count 0; else leave to empty-basket).

## Misconception feedback
- Chose n+-1 group: "Count again, touching each one." (off-by-one counting).
- Chose the largest/longest group: "A longer row is not always more."
- Teens: chose digit-swapped quantity (12 vs 21): "Look at the first digit: how many tens?"

## String keys (en + fr, no baked text)
- activity.show-the-number.prompt  ("Which group shows {n}?" / "Quel groupe montre {n} ?")
- activity.show-the-number.hint.recount, .hint.longer-not-more, .hint.tens-first
- competency name/description unchanged. French ~30% longer: keep prompt <= 6 words.

## A11y / reduced motion
- Targets >=44px (pick-group objects); each group has an aria-label "group of N objects" (language-neutral count).
- Reduced-motion: no bounce/confetti-only feedback; static highlight + check icon.

## Acceptance
- Bank covers n 1-20 with seeded variants; existing banks.test.ts A04 invariants updated (range, scene index-aligned,
  correct group count == numeral); new test for L3 teens. Both en/fr present. validate.ps1 -Repo mathematics ALL PASS.

## Repos touched
- subjects/mathematics (showTheNumber.ts, tests/banks.test.ts, locale strings). app: none unless hint keys live there.
