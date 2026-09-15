# Contract: Number-Sense Exercise Plugin

Applies to all eight new `packages/exercises/number-sense-*` packages. Each one implements
`@learncoreskills/plugin-engine`'s existing `Plugin<TQuestion, TAnswer>` interface, unchanged from
its current definition — this contract only pins down how the eight new packages fill it in.

## Required shape

```ts
interface Plugin<TQuestion extends Question, TAnswer> {
  id: string;                 // e.g. "number-sense-roman-numerals"
  competencyIds: string[];    // exactly one id each — see data-model.md's per-plugin table
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;  // optional, may be omitted
}
```

## Rules every number-sense plugin MUST satisfy

1. **`generateQuestion(grade, seed)` accepts only an integer in `1..competency.gradeCount`**
   (`4` for `number-sense-counting-range`, `5` for the other seven — data-model.md). Calling with
   any other value MUST throw, mirroring `isValidGrade`'s existing reject-and-throw pattern in
   `packages/exercises/mental-addition/src/generate.ts`.
2. **Later grades are genuinely harder than earlier ones**, per the specific ramp dimension
   documented for that plugin in data-model.md (number range, step size, or question-type mix) —
   this is what makes the plugin usable by `deriveTopicGrade`'s automatic up/down progression
   (spec 019); a plugin whose grades don't differ in difficulty would make that progression
   meaningless.
3. **Determinism.** The same `(grade, seed)` MUST always return a deep-equal `TQuestion`. No
   plugin may read wall-clock time, randomness outside its own seeded RNG, or any other
   non-deterministic input inside `generateQuestion` or `validateAnswer`.
4. **`TQuestion.id` is globally unique per generated question** and MUST be prefixed
   `${plugin.id}-`, matching the existing convention `PracticeSession.tsx` relies on to route a
   mixed-session question back to its owning exercise.
5. **`validateAnswer` is pure and total.** For every `TAnswer` value the corresponding
   `ExerciseDefinition.createSession` can produce (a `number` for an `equation`-presentation
   question, a `string` option id for a `choice`-presentation question), `validateAnswer` MUST
   return a definite `{ correct: boolean }` — never throw, never return an ambiguous result.
6. **Exactly one competency per plugin.** Unlike spec 017's baseline modules (some of which
   covered several competencies), every one of these eight plugins has a single-element
   `competencyIds` array — no plugin here mixes questions from more than one competency.
7. **No ambiguous or contested correct answers.** In particular, `number-sense-primes-factors`
   MUST NOT generate an "is this number prime?" question for `1` (spec.md FR-009).
8. **No dependency on `plugin-engine`/`mastery-engine` changes.** Every plugin MUST build against
   the existing, unmodified `Plugin`/`MasterySignal` contracts.

## Non-goals

- `toPrintable` support is not required by spec.md and may be omitted.
- Cross-plugin shared question-generation code is not required or precluded — each package owns
  its own `generate.ts`/`rng.ts`, matching the existing packages' independence.
