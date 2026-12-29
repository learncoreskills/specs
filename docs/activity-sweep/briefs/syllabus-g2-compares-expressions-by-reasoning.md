# syllabus-g2-compares-expressions-by-reasoning

Decision: REDESIGN. Reference row: G2.ALG.3 (compare without computing). Skill: mathematics.G2.33.

## Current state
- `createMultipleChoicePlugin`, static 7-item bank (3 G1, 4 G2), content.ts:1812.
- Every item is "Which sign goes in the box? A + B ☐ C + D" with options `<`, `>`, `=`. Nothing is seeded or varied.
- Prompt text is baked into the bank, with separate en and fr strings.
- No visual and no manipulation. The child can calculate both sides and pick a button, which defeats "by reasoning".
- Distractors are just the other two signs. They carry no misconception logic.
- No sibling activity covers this row. Coverage is PARTIAL: the skill is present, but only in a narrow form.
  - Covered: same addend with a different addend (8+5 vs 8+4), commutativity, near-compensation (8+5 vs 7+6, 30+8 vs 29+9).
  - Not covered: 20-30 range, the subtract-same relation (14-5 vs 14-8 is the only one), missing-number balance (8+☐ = 7+6), and "explain why".

## Objective
The child judges <, > or = by seeing relationships (same part, swapped, one up and one down, bigger part removed). They do not add both sides. Adding a "because" step makes the reasoning visible.

## Target experience
- Reuse the CountersScene or TenFrameScene idea as a balance. Two pans show each expression as grouped counters or ten-frames, with a numeral beneath each.
- Interaction: the child drags a sign token (<, >, =) onto the beam. The beam tilts with reduced-motion-safe snapping. After a correct answer they tap the reason chip: "same number", "swapped", "one more here, one less there", "taking away more leaves less".
- Level 1: shared addend, visible counters (8+5 vs 8+4), within 20.
- Level 2: swapped addends and compensation (7+6 vs 8+5), within 20.
- Level 3: subtraction with the same start, and compensation within 100 (30+8 vs 29+9), numerals only.
- Level 4: missing number, 9 + ☐ = 10 + 4 (balance item).
- Seed the generator so each session has 8 distinct items. Pan colours differ per pair, so the shared part is visible.
- Do not allow quick calculating. Hide the totals until after the answer.

## Misconception feedback
- Child picks `=` for 8+5 vs 8+4: "Both have 8. Which has more left?" Highlight the matching counters.
- Child compares only the first addend (9+6 vs 10+4 -> picks `<`): animate one counter moving from the left pan to the right pan to show the equal change.
- Child picks `>` for 14-5 vs 14-8: "Taking away more leaves less." Show crossing-out counters.
- Child treats `+` as order-dependent (6+3 vs 3+6 -> not `=`): swap the groups with a flip animation.

## String keys (en + fr, no baked text)
- `g2.compareReason.title`
- `g2.compareReason.dragSign`
- `g2.compareReason.whyPrompt`
- `g2.compareReason.reason.same`
- `g2.compareReason.reason.swapped`
- `g2.compareReason.reason.shift`
- `g2.compareReason.reason.takeMore`
- `g2.compareReason.hint.sameAddend`
- `g2.compareReason.hint.firstAddend`
- `g2.compareReason.hint.takeMore`
- `g2.compareReason.hint.swap`
- `g2.compareReason.balance.a11y`: spoken as "Left side is {n} counters. Right side is {m}."
- `g2.compareReason.sign.lt`, `.gt`, `.eq` (aria labels: "less than", "greater than", "equal to")
- French runs about 30% longer. Keep the reason chips to 4 words or fewer and let them wrap.

## Reduced motion and accessibility
- With reduced motion, the beam snaps to the final tilt with no animation. Counter moves become fade-and-highlight.
- Every drag target has a tap alternative: tap a sign, then tap the beam.
- Targets are at least 44px.
- Screen-reader label gives both totals after the answer. The reasoning chips are a native radio group.

## Acceptance
- No two items in one session are identical.
- A level-1 item cannot be answered without looking at the shared part (totals are hidden).
- Items cover all four relation types.
- Every string has en and fr keys.
- Reduced-motion test passes.
- Hints match the misconceptions above.
- Mastery signal works as before.

## Repos touched
- `app` (new "balance" scene in activity-engine scenes, or a CountersScene variant).
- `subjects/mathematics` syllabus-content-g2 (generator and bank, strings en and fr).
- `specs` (spec note).
