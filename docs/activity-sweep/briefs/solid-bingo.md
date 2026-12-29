# solid-bingo (grade p)
Refs: K.GEO.2 (comment; P.60 mapping unverified). Coverage: PARTIAL alone; flat/solid covered by preschool-solid-or-flat; roll/stack by roll-or-stack.
Decision: REDESIGN (auto, 2026-10-11; UX + designer REDESIGN, QA REBUILD). Owner to review.
Current: 6 text MC items (kProposedIdeas.ts:74-99), word options only. Fails pre-reader test. No bingo board despite name. "a dice" should be "a die"; fr grammar broken ("de un ballon").
Option A (recommended, reuse): rebuild on pick-group scene via sceneEntry with solid glyphs (solid:<x>), reusing THINGS and SOLID_MATCH_FEEDBACK from solidMatch.ts. Board of 4-6 solid cards; child taps the solid matching the shown object.
Option B: merge into preschool-solid-match as a reverse-direction level.
Ladder: L1 2 solids, L2 3 solids, L3 4 solids + flat decoy. >=4 seeded variants per level.
Feedback: per-misconception hint (cube vs square etc.), name the solid after the answer.
Reward: stamp on correct; row-complete celebration; reduced-motion = static stamp.
Strings: keys under math.p.solidbingo.*, en+fr together; fix grammar.
