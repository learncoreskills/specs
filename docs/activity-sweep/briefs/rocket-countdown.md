# rocket-countdown (grade p)
Refs: K.NUM.3 ("counts backward from 10, then from 20"). Coverage: PARTIAL (recognition only; sibling preschool-count-backward is recognition too).
Decision: REDESIGN (auto, 2026-10-11; UX + designer REDESIGN, QA REBUILD). Owner to review.
Current: one "?" in a visible run (numberSenseK.ts:165-197). The "?" sits in a fixed position so position is a cue; distractors are already printed on screen; L3 gaps only 0,1,2,5 so no teen number is ever produced.
Target: launch-pad scene. Child taps the next number down on a big keypad (>=44px) from a start (3-10 at L1/L2, 11-20 at L3) until 0, then launches. Gap-free starts so no position cue. Recognition rung stays in preschool-count-backward.
Feedback: "After 5 comes 4" (reuse count.back.feedback.up pattern). Rocket wobble on wrong tap; reduced-motion = static rocket.
Fix activityDescriptions.ts:265 ("pick the next number" vs "which is missing").
Variants: >=4 starts per level, seeded.
