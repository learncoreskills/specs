# Contract: Baseline Exercise Plugin

Applies to all six new `packages/exercises/baseline-*` packages. Each one implements
`@learncoreskills/plugin-engine`'s existing `Plugin<TQuestion, TAnswer>` interface, unchanged from
its current definition — this contract only pins down how the six new packages fill it in.

## Required shape

```ts
interface Plugin<TQuestion extends Question, TAnswer> {
  id: string;                 // e.g. "baseline-shape-recognition"
  competencyIds: string[];    // see data-model.md's per-plugin table — 1 or more ids
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;  // optional, may be omitted (spec is silent on printable-worksheets support for baseline)
}
```

## Rules every baseline plugin MUST satisfy

1. **`generateQuestion(grade, seed)` accepts only `grade === 1`.** Every baseline competency has
   `gradeCount: 1` (data-model.md), so `1` is the only valid grade. Calling with any other value
   MUST throw, mirroring `isValidGrade`'s existing reject-and-throw pattern in
   `packages/exercises/mental-addition/src/generate.ts`.
2. **Determinism.** The same `(grade, seed)` MUST always return a deep-equal `TQuestion`. No
   plugin may read wall-clock time, randomness outside its own seeded RNG, or any other
   non-deterministic input inside `generateQuestion` or `validateAnswer`.
3. **`TQuestion.id` is globally unique per generated question** and MUST be prefixed
   `${plugin.id}-`, matching the existing convention `PracticeSession.tsx` relies on to route a
   mixed-session question back to its owning exercise (`apps/web/src/components/PracticeSession.tsx:40-44`).
4. **`validateAnswer` is pure and total.** For every `TAnswer` value the corresponding
   `ExerciseDefinition.createSession` can produce (a `number` for an `equation`-presentation
   question, a `string` option id for a `choice`-presentation question), `validateAnswer` MUST
   return a definite `{ correct: boolean }` — never throw, never return an ambiguous result.
5. **One competency per generated question.** Even though a plugin's `competencyIds` may list
   several ids (e.g. `baseline-counting-quantities` lists four), each individual generated
   question is about exactly one of them; the corresponding `MasterySignal.competencyId` (built by
   `exercise.createMasterySignal`) MUST identify which one.
6. **No dependency on `plugin-engine`/`mastery-engine` changes.** Every baseline plugin MUST build
   against the existing, unmodified `Plugin`/`MasterySignal` contracts — this feature does not
   touch either package.

## Non-goals

- `toPrintable` support is not required by spec.md and may be omitted, same as any other optional
  contract member.
- Cross-plugin shared question-generation code is not required or precluded — each package owns its
  own `generate.ts`/`rng.ts`, matching the existing four packages' independence (no shared exercise
  utility package exists today).
