# Brief: preschool-explain-answer ("How Do You Know?", K.PSR.1)

Decision: REDESIGN. Grade p. Reference: K.PSR.1 (explains an answer: "I counted", "I matched them").

## Current state
- Bank: `subjects/mathematics/packages/syllabus-content-p/src/banks/dataLanguage.ts` `buildExplainAnswerBank()` (P.69), `createMultipleChoicePlugin`.
- 18 fixed items, no seeding. L1 two emoji rows, "Ben says the first group has more. How does he know?" L2 kids vs cups, "Amy says one for every child." L3 ABABA pattern, "Leo says B comes next."
- Child reads a 20+ word emoji-in-text prompt and picks one of three sentences. Distractors are nonsense ("I closed my eyes", "I just like it"), so the right answer is found by elimination, not by understanding. No scene, no audio, no teaching feedback. Rating: flat.
- Coverage: PARTIAL. Counted / matched / pattern reasons are recognised, never demonstrated. No sibling covers "explaining" (preschool-enough-for-all is K.PSR.2).

## Objective
Child shows how they know by doing the justifying action (count, line up, repeat), then picks the matching spoken explanation icon.

## Target experience
- Reuse `PickGroupScene` (L1) and `CountersScene` (L2/L3). Step 1: solve (tap the bigger group / place one cup per child / extend the pattern). Step 2: "How did you know?" with 3 picture-cards (finger-counting icon, lines-between-items icon, repeating-tiles icon) plus a short label; TTS reads each on tap.
- Child "proves" it: L1 tapping each item counts aloud 1,2,3; L2 dragging a line/cup to each child; L3 tapping the repeating unit highlights it twice. Then the right card is correct.
- Prompts <= 6 words, read aloud with replay button.
- Ladder: L1 counted (1-5 vs 1-5, then to 8), L2 matched (kids/items 2-6, equal and unequal), L3 pattern (AB, then ABB/ABC, unit highlighted).
- Distractors are real strategies that do not fit: "I counted" on a matching task, "I matched" on a pattern, "it looks bigger".
- Seeded generation: >= 12 distinct items per level, objects and counts from seed, no repeats in a session.

## Misconception feedback
- "It looks bigger" (spread-out group). Line up both rows one-to-one and highlight the leftover.
- Picks "I counted" when the task was matching. Show lines pairing each child to a cup, say "matching shows one each".
- Picks a vague reason ("I guessed"). Replay the action and show the real clue.

## Strings (en+fr keys, no baked text)
ea.prompt.which, ea.prompt.howKnow, ea.prompt.oneEach, ea.prompt.next, ea.opt.counted, ea.opt.matched, ea.opt.repeats, ea.opt.looksBigger, ea.opt.guessed, ea.fb.lineUp, ea.fb.matchNotCount, ea.fb.showClue, ea.fb.correct, ea.aria.group, ea.aria.card. French is about 30% longer, so labels must wrap.

## a11y / reduced motion
- Targets >= 44px. aria-label per group and per reason card. Spoken prompt plus replay.
- Reduced motion: counting highlight and lines appear statically, no sweeping animation.

## Acceptance
- No emoji-in-sentence prompt remains. Items seeded. Each wrong answer has a specific feedback key. en/fr parity test passes. Coverage test P.69 still maps to the bank. Validate script ALL PASS.

## Repos touched
subjects/mathematics (syllabus-content-p bank + i18n), app (scene options only if needed).
