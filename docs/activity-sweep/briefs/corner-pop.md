# corner-pop (grade p)
Refs: K.GEO.3. Coverage: THIN alone; FULL across family (preschool-count-the-sides, preschool-sides-or-corners, corners-and-curves).
Decision: REDESIGN (auto, 2026-10-11; UX + designer REDESIGN, QA REBUILD). Owner to review.
Current: 6 fixed text MC items (kProposedIdeas.ts:38-68). Only corner count = triangle 3. Code comment says L3 has corner counts; bank has none (mismatch).
Target: tap-the-corners on a shape (ShapeBoardScene mode "tap", parts kind "corner", ask "corner"; see sibling sides-or-corners).
Steps: L1 square/triangle vs circle (tap all corners; allowNone for round); L2 rectangle/pentagon/oval mix; L3 hexagon rotated; then corner-count step (square 4, rectangle 4, pentagon 5, hexagon 6).
Feedback: "That's a side. Corners are the pointy bits." Round shape: "Round shapes have no corners." Pulse on missed corner; reduced-motion = static ring.
Variants: >=4 seeded per level (rotation, tone, layoutSeed). Remove the L3 comment or make it true.
Strings: en+fr keys for all new prompts and hints.
