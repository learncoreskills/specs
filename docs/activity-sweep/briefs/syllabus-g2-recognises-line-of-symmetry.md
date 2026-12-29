# Brief: syllabus-g2-recognises-line-of-symmetry (G2, G2.GEO.6)

Decision: REDESIGN.

## Current state
- createTrueFalsePlugin, bank of 2 text statements (one G1, one G2), BOTH isTrue=true, so "always True" wins.
- No figure, no fold, no manipulation. Long sentences for a G2 reader. No sibling activity covers symmetry.
- Reference G2.GEO.6 (recognise symmetric shapes by folding, find a vertical line) is only nominally covered: THIN.

## Objective
Child folds/slides a mirror line over a drawn shape and decides if the two halves match. Then picks or drags the vertical line that splits the shape symmetrically.

## Target experience
- New scene type `SymmetryFoldScene` (no existing scene fits; reuse engine shell, feedback and progress from CountersScene/PickGroupScene).
- Round A (fold test): a shape (heart, butterfly, house, letter A, leaf, plain triangle, L-shape) with a dashed vertical line. Child drags the right half over the left (fold animation). Halves match: "Yes, mirror!" button. Mismatch: "No match." Large Yes/No buttons.
- Round B (find the line): 3 candidate vertical lines over a shape. Child taps the one that makes a perfect fold.
- Round C (symmetric or not): grid of 4 shapes, child taps all symmetric ones (touch once per shape).
- Ladder: L1 simple shapes (square, circle, heart) with the centre line; L2 mix with asymmetric shapes (L, scalene triangle, flag); L3 off-centre candidate lines and near-symmetric traps (one differing cell on a grid shape); L4 shapes on a grid, horizontal lines allowed.
- Seeded variants: shape pool x line offset x mirrored/flawed half gives 30+ distinct items. Balance true/false 50/50.

## Misconception feedback
- Line not at the centre: the fold shows an overhang and the text says "The halves do not match."
- "Any line through the middle works" (e.g. diagonal of rectangle): animate the fold failing.
- "Looks pretty, so symmetric": near-symmetric trap highlights the one cell that differs.
- Correct fold: the halves flash together and a "match" chime plays.

## String keys (en + fr, all required; keep to 6 words or fewer for the prompt)
symmetry.fold.prompt (Does it fold to match?), symmetry.fold.drag.hint, symmetry.yes, symmetry.no,
symmetry.find.prompt (Tap the mirror line), symmetry.sort.prompt (Tap the shapes that match),
symmetry.feedback.match, symmetry.feedback.overhang, symmetry.feedback.offcentre,
symmetry.feedback.oneCellDiffers, symmetry.shape.{heart,butterfly,house,leaf,triangle,lShape,flag}.aria,
symmetry.scene.aria. French about 30% longer; verify fit at 360px.

## Reduced motion and a11y
- Under prefers-reduced-motion, fold becomes an instant cross-fade to the folded state (or a tap on a "Fold" button), with no sliding.
- All targets at least 44px. The drag has a "Fold" button alternative (keyboard/switch accessible).
- Each shape has an aria label ("heart, dashed line down the middle"). Result is announced via aria-live. Don't rely on colour alone; use a dash pattern plus an icon.

## Acceptance
- Item bank generates both true and false cases; no text-only statement items remain.
- Unit tests: seeded generator is deterministic, true/false is balanced, each wrong candidate maps to a misconception id.
- en and fr keys present (key parity test passes). Reduced-motion and a11y tests pass.
- Coverage covers G2.GEO.6; the G4.GEO.7 diagonal case is left out.

## Repos touched
app (web activity-engine scene, scene registry), subjects/mathematics (syllabus-content-g2 plugin and bank, i18n en/fr), specs (this brief, sweep table).
