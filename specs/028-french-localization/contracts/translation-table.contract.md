# Contract: Full-Coverage Translation Table + Parameterized Strings

Modules: `apps/web/src/i18n/strings.ts` (extended), `apps/web/src/i18n/useTranslation.ts` (extended),
every `apps/web/src/components/**/*.tsx` file that currently renders a hardcoded interface string.

## Purpose

Make `useTranslation()` capable of covering every interface chrome string in the app (FR-001,
FR-002), including strings with embedded dynamic values rendered in grammatically correct French
word order (FR-004), while preserving `027-seo-optimization`'s existing compile-time "every key has
both languages" guarantee and its runtime English-fallback behavior (FR-005).

## Interface

```ts
// apps/web/src/i18n/strings.ts

// Plain (non-parameterized) keys — majority of chrome text.
type PlainStringKey = /* existing 9 keys + every newly enumerated static chrome string */ string;

// Parameterized keys — each maps to its own params interface.
interface ParamsByKey {
  "practiceSession.progressLabel": { completed: number; total: number };
  "parentArea.exportChild.confirmMessage": { childName: string };
  "advancementReport.masteryPercent": { percent: number };
  // ... one entry per key needing dynamic values; exact key set is a Phase 2 (/speckit-tasks)
  // enumeration output, not fixed here.
}
type ParamKey = keyof ParamsByKey;

export type StringKey = PlainStringKey | ParamKey;

export const strings: {
  en: Record<PlainStringKey, string> & { [K in ParamKey]: (params: ParamsByKey[K]) => string };
  fr: Record<PlainStringKey, string> & { [K in ParamKey]: (params: ParamsByKey[K]) => string };
};
```

```ts
// apps/web/src/i18n/useTranslation.ts

export interface UseTranslationResult {
  lang: Language;
  t<K extends PlainStringKey>(key: K): string;
  t<K extends ParamKey>(key: K, params: ParamsByKey[K]): string;
}

export function useTranslation(): UseTranslationResult;
```

## Behavioral contract

1. **Plain keys are called with no second argument; parameterized keys require one** (data-model.md
   `useTranslation()` contract row 1) — a call site passing params to a plain key, or omitting
   params for a parameterized key, MUST fail `tsc`, not merely look wrong at runtime.
2. **Every key has both `en` and `fr` entries of the matching shape** (unchanged rule from `027`,
   extended to cover the function-valued shape for parameterized keys) — enforced by the object
   type above; `tsc` fails on a key present in one language's object but not the other, or present
   as a `string` in one language and a function in the other for the same key.
3. **French rendering of a parameterized string is not required to mirror English's parameter
   position or pluralization branch** (FR-004) — e.g. `en["practiceSession.progressLabel"]` and
   `fr["practiceSession.progressLabel"]` are independent function bodies; nothing in the type system
   or convention requires them to place `completed`/`total` in the same order or handle
   singular/plural the same way.
4. **Runtime fallback to English for a key resolvable at runtime but without a French value** (FR-005) —
   applies only to the defensive runtime guard described in data-model.md (a dynamic/computed key
   path), since every statically-known key is already guaranteed complete by rule 2 above. The guard
   MUST return the English string/function result, never `undefined`, an empty string, or a thrown
   error.
5. **No mixed-language output within one rendered view for keys with both translations present**
   (FR-008) — every component reachable in French mode MUST call `t()` (or use the parameterized
   overload) for 100% of its user-facing text; a component that still contains any hardcoded English
   literal for user-facing text violates this contract regardless of whether other strings on the
   same page are correctly translated.
6. **Accessibility attributes are first-class chrome strings** (FR-001's "accessibility labels"
   scenario) — `aria-label`, `alt`, and `title` HTML attributes on interactive/informational elements
   MUST be sourced from `t()` exactly like visible text; the contract makes no distinction between
   visible-text keys and accessibility-attribute keys.
7. **Metadata (`<title>`, meta description) stays governed by `pageMetadata.ts`, not this table**
   (scope boundary, unchanged from `027`) — this contract covers in-page chrome only; per research.md
   Decision 4, `pageMetadata.ts` already derives per-language values for every current route and needs
   no change under this feature unless a new route is added.

## Non-goals

- Runtime locale negotiation, `Accept-Language` header sniffing, or auto-detection — language
  remains fully explicit via the URL/switcher (unchanged from `027`).
- ICU MessageFormat, plural-category selection beyond what each key's own function body implements,
  or any third-party i18n runtime (research.md Decision 1).
- Translating subject/curriculum/blog/docs body content (FR-010, unchanged scope boundary).
