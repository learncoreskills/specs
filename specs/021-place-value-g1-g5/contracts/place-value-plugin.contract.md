# Contract: Place-Value Exercise Plugin

Applies to all four new `packages/exercises/place-value-*` packages. Each one implements
`@learncoreskills/plugin-engine`'s existing `Plugin<TQuestion, TAnswer>` interface, unchanged from
its current definition — this contract only pins down how the four new packages fill it in.

## Required shape

```ts
interface Plugin<TQuestion extends Question, TAnswer> {
  id: string;                 // e.g. "place-value-rounding"
  competencyIds: string[];    // exactly one id each — see data-model.md's per-plugin table
  generateQuestion(grade: number, seed: number): TQuestion;
  validateAnswer(question: TQuestion, answer: TAnswer): { correct: boolean };
  toPrintable?(question: TQuestion): PrintableQuestion;  // optional, may be omitted
}
```

## Rules every place-value plugin MUST satisfy

1. **`generateQuestion(grade, seed)` accepts only an integer in `1..5`.** Calling with any other
   value MUST throw, mirroring `isValidGrade`'s existing reject-and-throw pattern.
2. **Later grades are genuinely harder than earlier ones**, per the specific ramp dimension
   documented for that plugin in data-model.md (place-value scope, power of ten, or rounding
   precision) — this is what makes the plugin usable by `deriveTopicGrade`'s automatic up/down
   progression.
3. **Determinism.** The same `(grade, seed)` MUST always return a deep-equal `TQuestion`. No
   plugin may read wall-clock time, randomness outside its own seeded RNG, or any other
   non-deterministic input inside `generateQuestion` or `validateAnswer`.
4. **`TQuestion.id` is globally unique per generated question** and MUST be prefixed
   `${plugin.id}-`.
5. **`validateAnswer` is pure and total.** For every `TAnswer` value the corresponding
   `ExerciseDefinition.createSession` can produce, `validateAnswer` MUST return a definite
   `{ correct: boolean }` — never throw, never return an ambiguous result.
6. **Exactly one competency per plugin, one presentation kind per plugin.** Unlike some of spec
   020's modules, none of these four plugins mixes `"equation"`-shaped and `"choice"`-shaped
   questions within itself — `place-value-understanding` and `place-value-rounding` are entirely
   choice-based; `place-value-powers-of-ten` and `place-value-multiply-divide-ten` are entirely
   equation-based (research.md).
7. **`place-value-rounding` MUST apply a fixed "round half up" tie-break** for any number sitting
   exactly halfway between two rounding targets, so every generated question has exactly one
   correct answer (spec.md FR-010).
8. **No dependency on `plugin-engine`/`mastery-engine` changes.** Every plugin MUST build against
   the existing, unmodified `Plugin`/`MasterySignal` contracts.

## Non-goals

- `toPrintable` support is not required by spec.md and may be omitted.
- Cross-plugin shared question-generation code is not required or precluded — each package owns
  its own `generate.ts`/`rng.ts`, matching the existing packages' independence.
