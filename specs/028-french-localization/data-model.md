# Phase 1 Data Model: Complete French Localization

All entities below extend the existing `TranslationTable` introduced in `027-seo-optimization`'s
data-model.md — none are new top-level systems. They live in `apps/web/src/i18n/` and are
build-time-known, static, TypeScript-only values with no runtime fetch, persistence, or network
dependency (Constitution IV).

## `Language`

Unchanged. Reused as-is from `@learncoreskills/preferences` (`"en" | "fr"`).

## `StringKey`

The stable identifier for one piece of interface chrome text (spec's "Interface String" key
entity). Extends the existing `027-seo-optimization` union from 9 keys to full chrome coverage.

| Aspect | Rule |
|---|---|
| Naming | Dot-namespaced by component/area, e.g. `"parentArea.exportButton.label"`, `"switchLanguageCard.ariaLabel"`, matching the existing `nav.*`/`docsIndex.*` convention already in the file. |
| Scope | Chrome/UI text only (buttons, links, labels, placeholders, headings, status/empty/error messages, confirmation dialogs, `aria-label`/alt text) — never subject/curriculum/blog/docs body content (FR-010, unchanged scope boundary from `027`). |
| Uniqueness | Each key appears exactly once in the `StringKey` union; TypeScript rejects a duplicate object-literal key at the value-table level. |

**Validation rules**:
- Every `StringKey` MUST have both an `"en"` and `"fr"` entry in `strings` — enforced at compile
  time (unchanged rule from `027`, `tsc` fails on a missing key).
- A `StringKey` MUST NOT be introduced for text that is sourced from `curriculum.ts`,
  `content/index.ts`, or any other data-driven content array — those remain out of scope (FR-010).

## `TranslationValue` (new — replaces the plain-`string` assumption for parameterized keys)

The value type stored per `(Language, StringKey)` pair. Two shapes, discriminated by whether the
key is declared as parameterized:

```ts
type TranslationValue<Params = undefined> =
  Params extends undefined ? string : (params: Params) => string;
```

| Field / Shape | Type | Notes |
|---|---|---|
| Plain string keys | `string` | Unchanged from `027` — the majority of keys (static labels/headings with no embedded dynamic value). |
| Parameterized keys | `(params: Params) => string` | `Params` is a per-key interface declared alongside the key, e.g. `{ count: number }`, `{ childName: string }`, `{ percent: number }`. Each language's function independently produces grammatically correct output — see research.md Decision 2; the two languages' functions for the same key are not required to place `params` fields in the same textual position or apply the same pluralization branch. |

**Validation rules**:
- A `StringKey` declared as parameterized MUST have a function value (not a plain string) in
  **both** `en` and `fr` — enforced by a shared `Record<Language, Record<K, TranslationValue<ParamsFor<K>>>>`-style
  type keyed off a per-key params map, so `tsc` rejects a plain string standing in for a required
  function on either side.
- A `StringKey` NOT declared as parameterized MUST have a plain-`string` value in both languages —
  symmetric with the rule above; prevents an unnecessary function wrapper on a key that never needed
  interpolation.
- A parameterized key's French function MUST accept the exact same `Params` shape as its English
  counterpart (shared interface, not per-language params) — callers pass one `params` object
  regardless of active language (FR-004: same dynamic *values*, language-appropriate *rendering*).

## `useTranslation()` contract (extended)

| Aspect | Before (`027`) | After (this feature) |
|---|---|---|
| Signature | `t: (key: StringKey) => string` | Overloaded: `t(key: PlainKey): string` and `t(key: ParamKey, params: ParamsFor<ParamKey>): string`, so a parameterized key cannot be called without its params and a plain key cannot be called with extra params (compile-time, not runtime, enforcement). |
| Fallback behavior | N/A (no gap existed at 9 keys, all present in both languages) | **New**: if a French value is absent at runtime for a key present in English (the FR-005 fallback case — distinct from the compile-time-enforced case above, which covers a *known* key; this covers e.g. a future data-driven/dynamic key lookup that bypasses the literal-key type check), `t()` returns the English value rather than `undefined`, an empty string, or throwing. This is a defensive runtime guard **in addition to** the compile-time guarantee — the compile-time check is expected to make this path unreachable for all statically-known keys, but the guard exists so a dynamic/computed key (if one is ever introduced) degrades gracefully rather than crashing, per FR-005's intent. |
| `lang` | Read from `:lang` URL param, `"en"` fallback | Unchanged. |

**State transitions**: None — `useTranslation()` remains a pure read against the current route's
`:lang` segment on every render; switching language re-renders via the existing router mechanism
(FR-007, unchanged from `027`).

## `LintRule: no-missing-french-translation` (new)

Not a data entity but a build-time check, recorded here because it constrains what a valid
`strings.ts` looks like (FR-006).

| Field | Type | Notes |
|---|---|---|
| Target file | `apps/web/src/i18n/strings.ts` | The rule inspects this file's AST (object literal keys/values) directly. |
| Failure condition | A `StringKey`'s `fr` entry is absent, an empty string, or (for a function value) trivially returns an empty string for all sampled inputs is out of scope for static AST analysis — the rule instead flags an empty-string literal or an `fr` value that is byte-for-byte identical to the `en` value for the same key (a strong signal of copy-pasted/forgotten translation), per research.md Decision 3. | Runs as part of `eslint .` (already wired into `validate-before-commit`/`app/scripts/validate.sh`). |
| Scope | `strings.ts` only | Does not flag call sites (`t("some.key")`) directly — the compile-time `StringKey`/`Record` typing already makes referencing a wholly-undeclared key a `tsc` error, so the lint rule's job is narrower: catching a key that *exists* with an untranslated/placeholder French value. |

**Validation rules**:
- The rule MUST run in CI/lint (not only as an editor warning) so FR-006/SC-003 ("flagged
  automatically... before release") holds regardless of whether a contributor's editor surfaces it.

## Relationships

```text
StringKey (union, extended: 9 → full chrome coverage)
    │
    ├─► strings.en[key]  : string | (params) => string   ┐
    ├─► strings.fr[key]  : string | (params) => string   ┼─► TranslationValue (new shape)
    │                                                     ┘
    └─► useTranslation().t(key[, params])
              │
              ├─► reads :lang from route (unchanged from 027)
              ├─► compile-time: params required/forbidden per key (new overloads)
              └─► runtime guard: undefined French value → English fallback (new, FR-005)

strings.ts (AST) ──► eslint rule "no-missing-french-translation" ──► `npm run lint` (validate-before-commit)

pageMetadata.ts ──► unchanged (research.md Decision 4: no new route-kind coverage needed for FR-003)

~29 components under apps/web/src/components/**/*.tsx
    └─► each hardcoded string/aria-label/alt/placeholder literal ──► replaced with t(key[, params])
```

No new persisted state, no new state machine — this feature is a content/coverage expansion of an
existing pure-function lookup table plus one new pre-merge lint check.
