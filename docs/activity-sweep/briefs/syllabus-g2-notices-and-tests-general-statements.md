# Brief: syllabus-g2-notices-and-tests-general-statements

Decision: REDESIGN. Ref: G2.PSR.6 (also touches K.ALG.3, G2.ALG.3). Grade 2. Date 2026-10-03.

## Current state
- `createTrueFalsePlugin` (template-true-false), `syllabus-content-g2/src/content.ts:3509`.
- Bank has 3 G1 items and only 4 G2 items (odd+odd, odd+even, n-n=0, a+b=b+a). A 10-question session repeats them heavily.
- Child reads a sentence and taps True/False. Nothing is manipulated and no example is tested.
- `toPresentation` bakes English `prompt` and "True"/"False" labels (not keyed, no fr). The statement is shown with en text only.
- No visual, no teaching feedback. All 4 G2 items are true or false by rote and guessable (50%).
- Siblings: nothing else covers generalising at G2, so the row is only partly covered (THIN).

## Objective
Child tests a claim ("odd + odd is always even") by trying examples with objects, then decides "always / not always" and sees why.

## Target experience
- Reuse CountersScene or TenFrameScene: pair-up counters (odd count leaves one over, two odd groups pair the leftovers).
- Step 1 claim card (icon + <=8 words). Step 2 "Test it": child picks two numbers (seeded stepper chips, 1..9) and drags counters into pairs; the scene shows the leftover and the sum parity.
- Step 3 after >=2 tests, tap "Always" or "Not always" (large buttons, icon + word).
- Ladder: L1 parity claims with objects (even+even, odd+odd, odd+even). L2 order/zero/self claims (a+b=b+a, n-n=0, n+0=n). L3 claims that are false with a counterexample the child must find (e.g. "adding always makes a bigger number" -> +0; "odd + odd is odd").
- Claim pool of >=12 seeded claims in G2 range <=100, numbers drawn from the seed; keep an 'isTrue' mix 50/50.
- Do not let the child answer before testing at least 2 examples (counterexample claims: one test is enough if it breaks).

## Misconception feedback
- "Every example worked, so it is always true" -> show a counterexample claim next.
- "One example proves it" -> prompt "Try another pair."
- "Odd + odd is odd" -> counters show two leftovers pairing up.
- "Adding makes bigger" -> show +0.
- Feedback shows the example on the counters, not words only.

## Strings (en + fr keys; fr ~30% longer)
activity.generalStatements.title, .claimPrefix, .testIt, .pickNumbers, .pairUp, .leftover, .noLeftover, .always, .notAlways, .tryAnother, .counterexampleFound, .correctAlways, .correctNotAlways, .hintOddOdd, .hintZero, .hintOrder, .scene.aria; one claim key per claim (claim.oddPlusOdd, ...). Replace baked "True"/"False" labels.

## Reduced motion / a11y
- Counters snap without animation under prefers-reduced-motion; the leftover is also shown as text count.
- aria-label on scene: "N counters, M pairs, K left over". Targets >=44px; tap alternative to drag.

## Acceptance
- >=12 distinct G2 claims; 10-item session has <=2 repeats; fr strings for all child-visible text.
- Child manipulates counters before answering; wrong answer shows the counterexample.
- Template/engine tests and coverage pass (`scripts/validate.ps1 -Repo all`).

## Repos touched
mathematics (syllabus-content-g2, template-true-false or new template), app (activity-engine scenes, locales en/fr), specs (this brief).
