# Contract: Pre-Merge Missing-Translation Detection

Modules: `app/eslint.config.js` (extended), a new local rule file under `app/` (e.g.
`app/eslint-rules/no-missing-french-translation.js` — exact path decided during implementation),
`apps/web/src/i18n/strings.ts` (the file the rule inspects).

## Purpose

Satisfy FR-006/SC-003: catch a new or modified interface string added without a real French
translation before it reaches users, distinct from FR-005's runtime fallback (which is for
*pre-existing* gaps, not a silent permanent substitute for translating new strings).

## Interface

A custom ESLint rule registered in the flat config:

```js
// app/eslint.config.js (extended)
import noMissingFrenchTranslation from "./eslint-rules/no-missing-french-translation.js";

export default tseslint.config(
  js.configs.recommended,
  ...tseslint.configs.recommended,
  {
    files: ["apps/web/src/i18n/strings.ts"],
    plugins: { "learn-core-skills": { rules: { "no-missing-french-translation": noMissingFrenchTranslation } } },
    rules: { "learn-core-skills/no-missing-french-translation": "error" },
  },
  { ignores: ["**/dist/**", "**/node_modules/**"] },
);
```

## Behavioral contract

1. **Runs as part of `eslint .`** — no separate command, config flag, or CI job; `npm run lint`
   (already invoked by `validate-before-commit`/`app/scripts/validate.sh`) picks it up automatically.
2. **Flags a `StringKey` entry whose `fr` value is an empty string** (`""`) for a plain key, or whose
   `en`/`fr` string values are byte-for-byte identical for the same key (a placeholder/forgotten
   translation left as a copy of the English text) — this is the concrete, statically-detectable
   signal chosen in research.md Decision 3.
3. **Does not flag** a key whose French *function* (parameterized key) body cannot be statically
   proven non-empty at all inputs — function bodies are not evaluated by the rule; a parameterized
   key's translation quality is caught by rule review / SC-004's native-speaker verification, not
   this lint rule.
4. **Does not replace the compile-time check** — a `StringKey` with no `fr` entry at all is already a
   `tsc` error (data-model.md, unchanged); this rule only adds coverage for the narrower case where
   an entry exists but wasn't actually translated.
5. **Failure is a lint error (not a warning)** — `eslint .` exits non-zero when this rule fires, so
   `validate-before-commit` fails the same way it does for any other lint error, keeping FR-006's
   "before a change reaches users" guarantee tied to the same gate already used for every other
   commit.
6. **Unit-tested with ESLint's `RuleTester`** — the rule itself ships with valid/invalid test cases
   (e.g. a key with matching `en`/`fr` values is invalid; a key with distinct `fr` text is valid),
   consistent with Constitution Principle VI (deterministic, heavily unit-tested).

## Non-goals

- Machine-translation quality scoring, grammar checking, or any NLP-based "is this good French"
  check — SC-004's "reads as natural, grammatically correct French" is satisfied by human
  native/fluent review before release (spec Assumption), not by this lint rule.
- Flagging call sites (`t("some.key")`) directly for missing translations — out of scope per
  data-model.md (the compile-time `StringKey` type already prevents referencing an undeclared key).
