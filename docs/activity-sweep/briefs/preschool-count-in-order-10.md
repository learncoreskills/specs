# preschool-count-in-order-10 (grade p)
Refs: PK.NUM.1. Coverage: PARTIAL (range FULL to 10; recognition only; every item starts at 1).
Decision: REDESIGN (auto, 2026-10-11; designer REDESIGN, UX TWEAK, QA IMPROVE). Owner to review.
Current: 4-lane picker, 15 items max, L3 has 3 items (below 4-variant bar). Distractors always skip/repeat/swap.
Target: child taps lily pads 1..n in order (existing tap mode, tap.target = n). Ladder: L1 count to 6-7 by tapping; L2 fill a missing pad / "next number"; L3 count to 10 and spot the mistake (4-lane picker).
Also: start-from-n items (count on from 4 to 8) if owner reads the row as more than rote from 1.
Feedback: per-error key (skip, repeat, swap) with en+fr; frog replays correct path.
Tests: wrong-path feedback test; >=4 variants/level; split the lumped P.0 coverage test in syllabus-coverage.test.ts:15 into -5 and -10.
