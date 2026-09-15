# Contract: Question Presentation (`apps/web`)

Governs the boundary between an `ExerciseDefinition.createSession` (in `apps/web/src/exercises.ts`)
and `PracticeSession.tsx`'s rendering/submission logic. This is an app-level contract, not part of
`@learncoreskills/plugin-engine` — see research.md's "no changes to plugin-engine/mastery-engine"
decision.

## Shape

```ts
type QuestionPresentation =
  | { kind: "equation"; equation: string }
  | { kind: "choice"; prompt: string; options: { id: string; label: string }[] };
```

Every `NormalizedQuestion` carries exactly one `presentation` value, chosen by the
`ExerciseDefinition.createSession` that produced it.

## Rules

1. **`"equation"` behaves exactly as `equation` did before this feature.** Existing exercises
   (addition/subtraction/multiplication/division) and the baseline `counting-quantities` /
   `concrete-addition-subtraction` modules use this kind. `PracticeSession` renders `equation` text
   and a numeric `<input>`, and submits `Number(answer)`.
2. **`"choice"` questions MUST have 2-4 `options`, each with a unique `id` within that question.**
   `PracticeSession` renders `prompt` and one button per option; submitting taps exactly one
   option's `id` as the answer. Used by the `comparing groups` and `digit recognition` questions
   inside `counting-quantities`, and by `direct-comparison`, `calendar-time-basics`,
   `shape-recognition`, and `positional-language`.
3. **`correctAnswer` matches the presentation kind**: a `number` for `"equation"`, one of
   `options[].id` for `"choice"`. `PracticeSession`'s feedback banner ("the answer was ...") MUST
   render the corresponding option's `label` for a `"choice"` question, not its raw `id`.
4. **Option order MUST be part of the deterministic generation** (research.md's determinism
   decision) — the same `(competency, grade, seed)` always yields the same `options` array in the
   same order, so tests can assert exact question shapes the same way existing exercise tests do.
5. **No third `kind` is introduced by this feature.** If a future exercise needs a genuinely
   different interaction, that is a new decision for that feature, not a silent extension smuggled
   in here.

## Non-goals

- Free-text answer input (e.g. spelling a day name) is not required by spec.md and is not covered by
  this contract — every baseline skill maps to either `"equation"` or `"choice"`.
