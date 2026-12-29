# Brief: preschool-how-many-all-together (grade P)

Decision: REDESIGN. Ref: PK.NUM.3 (cardinality; competency math.number-sense.preschool-cardinality). Related PK.NUM.2, PK.NUM.4.

## Current state
- createMultipleChoicePlugin; bank `syllabus-content-p/src/banks/cardinality.ts` buildHowManyAllTogetherBank.
- 20 items, one per count: L1 1-5, L2 6-10, L3 11-20. Prompt is emoji text rows plus "?" and "How many were there?". The group is never hidden; the "?" is only a character.
- Distractors: numericDistractors, non-contiguous numerals, no misconception logic.
- Child reads text and taps a numeral. Counting is not done, so the "last number said" idea is not taught.
- Range overshoots PK (ref covers up to 10, 5 for count-out). Level 3 (11-20) is off-grade.

## Objective
Child touches each object once while the number word is voiced, then states the total (the last word said). Teaches cardinality, not subitizing.

## Target experience
- Scene: reuse CountersScene (touch-once, spec 050) with a numeral-pick follow-up. Fall back to CountPathScene.
- Flow: objects appear. The child taps each one; each tap is voiced "1, 2, 3...". The last count word pulses on the final tap. Then 3 big numeral cards ask "How many?". A "hide" step is optional at L3, when objects slide under a cloth.
- Ladder: L1 1-3 (counted objects stay visible, objects in a line). L2 4-5 (scattered layout). L3 6-10 (scattered, tapped objects dim, with cloth-hide variant). Remove 11-20.
- Variants: at least 3 object themes and 2 layouts per count, seeded.
- Distractors: n-1 and n+1 (off-by-one from double-counting or skipping), plus the number of objects in the other group where relevant.

## Misconception feedback
- Chose n+1 or n-1: replay the count with highlight ("We said 4 on the last one, so there are 4").
- Re-counts to n but picks the first word ("1"): "The last number tells how many."
- Short, voiced. Wrong tap order is OK; the scene flags only missed or double touches.

## String keys (en + fr, no baked text)
activity.howManyAllTogether.prompt ("How many in all?" / "Combien en tout ?"); .tapEach ("Touch each one" / "Touche chaque objet"); .lastSaid; .hint.recount; .hint.lastWord; .a11y.object ("Object {n}"); .a11y.total; theme object names (x3). French is about 30% longer, so test the 3-card layout.

## Reduced motion / a11y
- Reduced motion: no slide or pulse. Use a static outline highlight and no cloth animation (cloth replaced by an instant hide).
- Targets at least 44px (objects and numeral cards). Each object has an aria-label and a live-region count announcement. Audio voices numbers.

## Acceptance
- No emoji strings in the bank; items carry scene data. Max count 10. Seeds give distinct items. Tests updated in `tests/how-many-all-together.test.ts`. Both locales render. Ladder maps to L1-L3. PK.NUM.3 is marked covered.

## Repos touched
subjects/mathematics (syllabus-content-p bank, tests), app (scene wiring, i18n), specs (the competency ledger row).
