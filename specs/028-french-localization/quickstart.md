# Quickstart: Validating Complete French Localization

This is a validation guide for a human (or the automated test suite) to confirm the feature works
end-to-end once implemented — not implementation code. See `contracts/*.md` for exact interfaces
and `data-model.md` for the entities referenced below.

## Prerequisites

- `app` repo checked out, dependencies installed (`npm install` at the `app` repo root).
- Node version per `app/.nvmrc`.
- Familiarity with the existing `/:lang/...` routing from `027-seo-optimization`
  (`contracts/language-routing.contract.md` in that feature's spec folder) — this feature reuses it
  unchanged.

## 1. Automated checks (run during implementation, per constitution's no-GUI-driving rule)

```bash
cd app
npm run lint          # includes the new no-missing-french-translation rule
npm run typecheck      # includes the extended t(key, params?) overload checking
npm run test --workspace apps/web       # includes i18n/, every converted component's tests
npm run coverage --workspace apps/web
```

Or simply the existing gate script: `app/scripts/validate.sh` (via the `validate-before-commit`
skill) — no separate invocation needed.

## 2. Confirm full chrome coverage per component (User Story 1, SC-001)

For each component under `apps/web/src/components/**/*.tsx`, its corresponding `*.test.tsx` should
render the component with a French `:lang` route param and assert (via React Testing Library) that:
- every visible text node matches the French value from `strings.ts` for that key, not the English
  literal;
- every `aria-label`/`alt`/`title` attribute on an interactive/informational element matches the
  French value.

Spot-check by grep: after implementation, no `.tsx` file under `apps/web/src/components/` should
contain a raw quoted English UI string outside of `strings.ts` itself or a code comment — e.g.:

```bash
cd app/apps/web
grep -rnE '"[A-Z][a-z]+( [a-z]+){2,}"' src/components --include="*.tsx" | grep -v ".test.tsx"
```

Expected: no matches (any match is a hardcoded string that should have been routed through `t()`).

## 3. Confirm the parameterized-string contract (FR-004)

Pick one parameterized key (e.g. a progress/count label) and inspect both its `en` and `fr`
function bodies in `strings.ts` side by side — confirm the French version is a genuine sentence in
French grammar (word order, agreement, pluralization), not the English sentence with `${count}`
substituted at the same position. Run the corresponding unit test asserting the rendered output for
at least two different parameter values (e.g. count = 1 vs. count = 5, to exercise singular/plural
if applicable).

## 4. Confirm the runtime fallback (User Story 3, FR-005)

Run `useTranslation.test.ts`'s fallback case: call `t()` against a key with an English value but a
deliberately-absent French entry (test-only fixture, not a real `strings.ts` gap) and assert the
English value is returned, not `undefined`/empty/a thrown error.

## 5. Confirm the missing-translation lint rule fires (FR-006, SC-003)

```bash
cd app
# Temporarily edit apps/web/src/i18n/strings.ts: set one fr[key] equal to its en[key] value
npm run lint
# Expect: lint fails with the no-missing-french-translation rule's error on that key
# Revert the temporary edit afterward.
```

Also run the rule's own `RuleTester` unit tests (co-located with the rule file) to confirm valid/
invalid cases are covered without needing to hand-edit `strings.ts`.

## 6. Confirm English is unaffected (User Story 2, FR-002)

Run the full component test suite in its default (English) mode — every pre-existing English
assertion should be unchanged; this feature must not regress current English copy or behavior.

## 7. Metadata spot check (FR-003)

Per research.md Decision 4, no change is expected here — confirm by running
`apps/web/src/seo/pageMetadata.test.ts` (unchanged) and checking it still passes, i.e. this
feature introduced no route without metadata coverage.

## 8. Manual visual verification (FR-009, SC-005) — user's own responsibility

Not an automated implementation task (constitution's no-GUI-driving rule). Once implementation is
complete, the user runs the app locally (or on a preview deploy) and visually checks, in French, on
phone/tablet/desktop viewport sizes:
- no truncated, overlapping, or clipped text on any page;
- no visible flash of English text on first paint of a `/fr/...` URL;
- switching language from any page updates the whole visible interface without a full reload.

## Expected outcome

SC-001 through SC-003 and SC-005 (the automatable half) are verified by steps 2, 3, 5, and the
existing test suite; SC-004 (native/fluent French review) and the visual half of SC-005 are human
verification steps outside automated implementation, per the constitution.
