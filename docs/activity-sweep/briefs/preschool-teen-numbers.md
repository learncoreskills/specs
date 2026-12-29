# Brief: preschool-teen-numbers (A66, grade P) - TWEAK

Source: subjects/mathematics/packages/syllabus-content-p/src/content.ts:585 | bank: src/banks/numberFacts.ts:62 (buildTeenNumbersBank)
Reference: K.PV.2 (builds and decomposes 11-19 as ten and some ones); competency `math.number-sense.preschool-teen-numbers` (P.40).

## Current state
- MC template, no `scene`. Items 1 and 2 per k are emoji text-grids inside the prompt ("A full ten frame and k more.
  How many in all?") and a pure-text "Ten and k more. How many is that?" (a reading-and-pick item). L3 adds
  "17 is ten and how many more?" (text only).
- Range 11-19 (k 1-9), L1 11-13, L2 14-16, L3 17-19. ~24 items after dedupe, 2 emoji colours. Distractors: 10, k, 10+k+-1 (good: "forgot the ten", "off by one").
- Coverage: compose/decompose 11-19 covered; "builds" is only by picking a number. Sibling `preschool-ten-frame` (K.PV.1) is 1-10 only, so no overlap. Verdict PARTIAL.
- UX: flat. Child reads a sentence and taps a number; ten frame is a text glyph block, not the engine scene.

## Objective
Same skill, shown as real ten frames: child sees a full frame plus a second partial frame and says "ten and k".

## Target experience
- Template: keep multiple-choice + existing `ten-frame` scene (TenFrameScene supports 2 frames, filled up to 20, flashMs). No new scene type.
  Set scene {type:"ten-frame", filled:10+k, emoji}; prompt short, e.g. "Ten and how many more?" with numeric options.
- Ladder: L1 11-13 shown static, ask total. L2 14-16, ask "ten and ?" (decompose). L3 17-19 with brief flash (flashMs) then
  recall, plus the reverse "ten and k" -> pick the matching frame (pick-group scene) once pick-group supports frames.
- Drop the pure-text "Ten and k more" item or move it to L3 as numeral (10 + k) with scene.
- Variants: 2 emoji x k 1-9 x two question forms = 36 distinct seeded items; dedupe.

## Misconception feedback
- Chose 10: "The full frame is ten, now count the extra ones too."
- Chose k: "That is only the extras. Add the full ten frame."
- Chose 10+k+-1: "Count the extra ones again, touching each."

## String keys (en + fr, no baked text)
- activity.teen-numbers.prompt.total ("Ten and some more. How many in all?" / "Dix et encore des jetons. Combien en tout ?")
- activity.teen-numbers.prompt.extra ("Ten and how many more?" / "Dix et combien de plus ?")
- activity.teen-numbers.hint.forgot-ten, .hint.only-extras, .hint.recount
- aria: activity.teen-numbers.scene.label ("A full ten frame and {k} more" / "Un cadre plein et {k} de plus")
- Keep prompts <= 8 words; French ~30% longer.

## A11y / reduced motion
- Options >=44px; scene has aria-label with counts. Reduced-motion: TenFrameScene already skips stagger delays; flash
  falls back to static frame (no vanish) with the question shown.

## Acceptance
- Every item carries a ten-frame scene with filled == correct total (or total for decompose); no baked emoji grid in
  prompt text; banks.test.ts + syllabus-coverage.test.ts P.40 invariants updated; en+fr present; validate.ps1 -Repo mathematics ALL PASS.

## Repos touched
- subjects/mathematics (numberFacts.ts, tests, locale strings). app: none expected (reuses TenFrameScene).
