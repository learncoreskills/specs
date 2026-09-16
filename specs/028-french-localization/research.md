# Phase 0 Research: Complete French Localization

## Decision 1: Extend the existing `strings.ts`/`useTranslation()` mechanism; no new i18n library

**Decision**: Keep `Record<Language, Record<StringKey, string>>` + `useTranslation()` as the sole
translation mechanism. Grow the `StringKey` union and the `strings` table to cover every remaining
chrome string; do not introduce `react-intl`, `i18next`, `FormatJS`, or any other runtime i18n
dependency.

**Rationale**: `app/package.json` has zero existing i18n-library dependencies — `027-seo-optimization`
deliberately built the minimal hand-rolled table (research.md Decision 4 of that feature) rather than
adopting a framework, and the spec's own Assumption ("existing routing/switching mechanism is reused,
not replaced") extends the same reasoning to string storage. Two supported languages with dynamic-value
interpolation needs are well within what a compile-time-checked `Record` can express (see Decision 2)
without pulling in ICU MessageFormat parsing, locale data, or a runtime library. TypeScript's
structural typing already gives the project the compile-time "every key has both languages" guarantee
for free (`data-model.md`'s existing validation rule) — a library would not improve on that.

**Alternatives considered**:
- **`react-intl` / `FormatJS`**: Full ICU MessageFormat support (plurals, gender, rich formatting)
  but adds a runtime dependency, a message-extraction build step, and locale-data loading for a
  2-language, chrome-only scope that doesn't need ICU's full grammar (French/English pluralization
  here is simple singular/plural, not the complex plural categories ICU targets for e.g. Arabic/
  Russian). Rejected as disproportionate to scope.
- **`i18next`**: Similar reasoning — mature ecosystem, but adds a dependency, its own key-namespacing
  conventions, and a plugin surface not needed for a static, build-time-known string catalog with no
  lazy-loaded namespaces or user-generated locales.
- **Keep it purely flat strings, do string concatenation for dynamic values in the calling
  component** (e.g. `` `${t("x.prefix")} ${count} ${t("x.suffix")}` ``): rejected — this is exactly
  the "literal word-for-word substitution into the English sentence structure" FR-004 prohibits,
  since French word order for a count/name mid-sentence often differs from English and string
  concatenation can't reorder around a fixed key boundary.

## Decision 2: Parameterized strings via a typed template-function value, not string interpolation syntax

**Decision**: For any `StringKey` whose text embeds a dynamic value, the table stores a **function**
`(params: X) => string` instead of a plain `string`, where `X` is a per-key parameter interface
(e.g. `{ count: number }`, `{ name: string }`, `{ percent: number }`). `useTranslation()`'s `t()`
overloads so plain keys still return `t(key): string` and parameterized keys require `t(key, params):
string`, with the parameter shape enforced by TypeScript per-key (not a loose `Record<string, unknown>`
bag). Each language's function independently controls word order, pluralization, and agreement — e.g.
an English "3 items remaining" vs. a French "il reste 3 éléments" (verb-first, different position for
the count) are two independently-written functions in the `en`/`fr` entries for the same key, not one
template string parsed the same way for both languages.

**Rationale**: FR-004 requires "correct French grammar and word order... not a literal word-for-word
substitution." A plain `%s`/`{count}` placeholder template still assumes both languages share the same
token *position* and pluralization *rule* — which is exactly what French and English don't always
share (e.g. French pluralizes some determiners/adjectives differently, and can front-load a count where
English doesn't). Storing a real function per language means each language's author writes a real
sentence, in the grammar of that language, receiving the same typed inputs — nothing about the
positions or forms is forced to match across languages. This stays inside the existing
`Record<Language, Record<StringKey, ...>>` shape (extending its value type, not its structure), so the
existing "every key has both languages, checked by `tsc`" guarantee (data-model.md) extends unchanged
to parameterized keys — a missing French function is still a compile error, not a runtime gap.

**Alternatives considered**:
- **ICU MessageFormat strings** (`"{count, plural, one {# élément} other {# éléments}}"`) parsed at
  runtime: correct linguistically, but requires a parser/runtime (see Decision 1) disproportionate to
  a 2-language, ~10-20-parameterized-key scope.
  strings a place to be more expressive than string concatenation while staying inside a
  dependency-free, one-file, type-checked table. Rejected as it under-delivers on FR-004's word-order
  requirement while still adding a parsing step.

## Decision 3: FR-006 (pre-release missing-translation detection) via a custom ESLint rule, run in CI/lint

**Decision**: Add a small custom ESLint rule (in a local, project-owned ESLint plugin file, not a
published package) that flags any `StringKey` string literal passed to `t(...)` that does not have a
non-empty entry in *both* `strings.en` and `strings.fr` at the point the rule runs, and wire it into
the existing `eslint.config.js` flat config so it runs as part of `npm run lint` (already part of
`validate-before-commit`/`app/scripts/validate.sh`, per constitution + user's own workflow rule). A
key is "missing" for this rule only when its English entry exists but its French entry is absent,
empty, or literally equal to a sentinel the rule treats as unset — not merely "some key somewhere lacks
a French value," since the *type-level* guarantee (Decision 1) already makes an entirely absent key a
`tsc` error. This rule targets the narrower, real gap: a key added with an English string and a
placeholder/copy-pasted-English "French" value that a developer forgot to actually translate, which
`tsc` cannot catch because the field is populated (just not translated).

**Rationale**: FR-006 asks for detection "before a change reaches users" — i.e., pre-merge, not a
runtime warning a developer might not see. The project's existing quality gate is `npm run lint`
(ESLint flat config, `eslint.config.js`) run via `validate-before-commit`, which is already mandatory
per the user's own stated workflow (`testing_before_commit`/`validate_via_skill_not_manually` prior
guidance) — adding the check there means it fires on every commit/PR without a new CI job or process.
A custom rule can walk the `strings.ts` AST directly (no need to import/execute the module at lint
time) and is fully deterministic and unit-testable (`RuleTester`), consistent with Principle VI.

**Alternatives considered**:
- **A `strings.test.ts` unit test that asserts no French value equals its English value** (a same-file
  runtime check instead of a lint rule): simpler to write, but only fails a `vitest run`, not
  `eslint`— most editors/CI show lint failures earlier and separately from test failures, and the
  constitution's `validate-before-commit` already runs both, so this is a viable *complementary* check,
  not a replacement. **Adopted alongside the ESLint rule**, not instead of it: the unit test format
  is data-model.md's existing validation-rule pattern for `strings.ts` (already how the "every key has
  both languages" rule is framed) and gives fast, in-repo feedback in the same file conventions
  contributors already read; the lint rule is what makes the guarantee visible at the same layer as
  other pre-merge code-quality gates and can catch a raw `t("some.new.key")` call for a key that
  exists in one language's object literal but not the other, which a runtime test over the exported
  object might miss if TypeScript already refused to compile it (i.e. the lint rule is the layer that
  can also flag *usage* of an unstranslated key at the call site, not just the table's own shape).
- **A pre-commit git hook script (non-ESLint) that diffs `strings.ts`**: rejected — duplicates
  `validate-before-commit`'s existing role as the single validation entry point (per prior user
  guidance to use that skill "instead of running each check separately"); a second, parallel hook
  would fragment where checks live.
- **CI-only check (e.g. a GitHub Action) with no local lint integration**: rejected as a weaker
  guarantee — a developer could still merge without ever seeing the failure locally, and it would
  require infrastructure (a CI pipeline) not otherwise referenced in this project's tooling.

## Decision 4: FR-003 (page-level metadata for pages "not already covered") — confirmed no new route kind needed

**Decision**: No change to `pageMetadata.ts`'s route-kind coverage is required as new work. Every
current route in `App.tsx` (`/`, `/subjects/:subjectId`, `/docs`, `/docs/:id`, `/blog`, `/blog/:id`,
`/parent`, plus their `/:lang/...` prefixed and bare-redirect forms) already maps onto one of
`RouteDescriptor`'s existing `kind` values (`home`, `subject`, `docsIndex`, `doc`, `blogIndex`,
`blogPost`, `parent`) and already gets a per-language `title`/`description` via `SITE_COPY`/
per-kind derivation in `pageMetadata.ts`. FR-003 is therefore satisfied by the *existing*
`027-seo-optimization` implementation for every page that exists today; this feature's obligation
under FR-003 is to keep that guarantee true (i.e., if this feature's implementation phase adds any
new route/page, its metadata must be added to `pageMetadata.ts` in the same change) rather than to
build new metadata-derivation logic. Recorded here explicitly so Phase 2 (`/speckit-tasks`) does not
manufacture a task against a gap that doesn't exist.

**Rationale**: Verified directly by reading `apps/web/src/App.tsx`'s route table and
`apps/web/src/seo/types.ts`'s `RouteDescriptor.kind` union side by side — no route lacks a `kind`,
and no `kind` lacks `SITE_COPY`/derivation coverage in `pageMetadata.ts`. Confirming this in research
avoids Phase 1 data-model.md inventing a new entity or Phase 2 tasks.md scheduling speculative work.

**Alternatives considered**: N/A — this is a verification finding, not a design choice with
trade-offs.

## Decision 5: Layout audit for longer French text (FR-009) is a per-component testing/CSS review task, not a new abstraction

**Decision**: No new layout primitive, CSS framework, or truncation-detection tool is introduced.
FR-009 is addressed by (a) auditing each converted component's CSS for fixed widths/heights or
`white-space: nowrap`/`text-overflow: ellipsis` that would truncate longer French text and relaxing
those constraints where they're not intentional (e.g. genuinely space-constrained badges may still
legitimately truncate/tooltip — those are a judgment call per component, not a blanket rule), and
(b) component tests that render each converted component in French and assert on structural/
accessibility output (text content, `aria-label`) — visual regression/pixel-diffing is out of scope,
consistent with the constitution's prohibition on GUI-driving during automated implementation.
Manual visual verification across phone/tablet/desktop viewport sizes is called out in
`quickstart.md` as the user's own manual verification step, not an automated implementation task.

**Rationale**: The constitution's Development Workflow rule (v1.8.0) explicitly forbids automated
implementation work from launching a dev server or driving the app via browser/GUI automation as a
validation step — a visual-regression tool would require exactly that. Testing-Library-based
component tests can still verify no *content* is silently dropped/truncated at the DOM level (e.g.
`toHaveTextContent` on the full French string), which is the automatable half of FR-009; the
"looks right on screen" half is inherently a human visual judgment, which the constitution already
assigns to the user.

**Alternatives considered**:
- **Automated screenshot/visual-regression testing (e.g. Playwright + pixel diffing)**: directly
  contradicts the constitution's explicit ban on GUI-automation-driven validation during
  implementation. Rejected.
- **A blanket CSS rule (e.g. global `min-width` removal, `overflow-wrap: anywhere` everywhere)**:
  rejected as too coarse — some fixed-width layouts (e.g. a fixed-size icon button) are intentional
  and not text-driven; a global rule risks masking real design regressions instead of fixing the
  actual longer-text components.
