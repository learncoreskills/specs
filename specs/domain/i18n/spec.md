# Internationalisation (English and French)

**Status**: implemented
**Code map**:
- `app/apps/web/src/i18n/strings.ts` - chrome table (`strings`, `PlainStringKey`, `ParamKey`, `ParamsByKey`, `TranslationValue`)
- `.../i18n/useTranslation.ts` - hook; `.../i18n/contentStrings.ts` (`resolveContent`, `activityDescription`), `activityDescriptions.ts`, `preschoolLabels.fr.ts`, `skillsFrameworkSkills.fr.ts` - content tables
- `.../i18n/keyParity.ts` (`keysWithPrefix`, `keyParityGaps`) and tests `keyParity.test.ts`, `contentKeyParity.test.ts`, `useTranslation.test.tsx`
- `app/apps/web/eslint-rules/no-missing-french-translation.js`, wired in `app/eslint.config.js` for `strings.ts` only
- `app/packages/core/preferences/src/{preferences,types}.ts` - `Language`, `getLanguagePreference`, `setLanguagePreference`
- `app/apps/web/src/App.tsx` - `/:lang/*` routing, bare-path redirects, `bareLanguagePrefix()`
- `app/apps/web/src/components/nav/{LanguageFlagControl.tsx,useLanguagePreference.ts}`, `components/SwitchLanguageCard.tsx`
- `app/apps/web/src/seo/{pageMetadata,sitemap}.ts`, `app/apps/web/scripts/prerenderEntry.ts` - per-language metadata and hreflang
- `app/apps/web/src/content/{legal,intro}/{en,fr}/*.md` - translated long-form content
- `subjects/mathematics/src/{skillsReference,skillsTitles,exerciseDefinitions}.ts` - bilingual subject content

## 1. Purpose and scope

The whole product (interface and practice content) is available in **English (`en`)** and **French (`fr`)**. The language is part of the URL, switchable from any page, never mixed on one screen, and a missing translation degrades to English rather than breaking. The set of languages is the type `Language = "en" | "fr"`; adding one means extending that type and every table.

Two deliberately different mechanisms:
- **Chrome** (buttons, links, labels, headings, messages, empty/error states, ARIA labels, alt text): strict table `strings.ts`, completeness enforced at compile time.
- **Content** (curriculum names, activity descriptions, reference bullets, questions, legal/blog markdown): keyed by existing stable ids, lenient with English fallback.

Never put content in `strings.ts` or chrome in `contentStrings.ts`. Out of scope: right-to-left scripts, locale auto-detection from the browser, per-child language.

## 2. User scenarios and acceptance criteria

1. **Open a localised URL.** Given `/fr/` (or any `/fr/...` page), then every chrome string, page title/description and practice question renders in French; `/en/...` renders English. No screen mixes languages (except documented fallbacks).
2. **Switch language.** Given any page, when the user picks the other language (nav flag, or the Switch Language card at `/<lang>/#switch-language`), then the stored preference is updated and the browser navigates to the same path under the new language segment; the whole visible UI updates at once. From a path with no valid language segment, it goes to `/<next>/`.
3. **Bare/old link.** Given `/`, `/docs`, `/docs/:id`, `/blog`, `/blog/:id`, `/parent` (and other legacy unprefixed routes), then the visitor is redirected (replace) to the same path under the **stored preference language** (default `en`). A returning French visitor therefore lands on `/fr/`.
4. **Bad language segment.** Given `/xx/anything`, redirect to `/en/`. Given an unknown path under a valid language, show the localised 404 page.
5. **Parametrised text.** Counts, names, percentages, dates read naturally in each language (own word order and plural forms).
6. **Missing translation.** A content key lacking French shows English (or the data's own English text); a dynamic chrome key lacking French shows English; nothing renders `undefined`, empty, or throws.
7. **Developer adds a string.** Adding a chrome key without both `en` and `fr` fails `tsc`; adding an empty or English-identical French value fails lint.
8. **Long French text.** At every supported width French labels are not truncated, clipped or overlapping.

## 3. Functional requirements

### Chrome table
- **FR-I18N-001** `strings: Record<Language, ...>` has an `en` and an `fr` object, each covering every `PlainStringKey` and `ParamKey`. The type makes a missing key in either language a TypeScript error.
- **FR-I18N-002** Keys are dot-namespaced `area.part[.sub]` (e.g. `nav.home`, `practiceSession.progressLabel`, `appNav.languageAriaLabel`, `switchLanguageCard.*`, `scene.build-set.zoneAria`, `<activity-id>.<part>`). Each key appears once in the union. Activity/scene namespaces may use the activity id verbatim (`word-number-snap.word.6`).
- **FR-I18N-003** A plain key's value is a `string`. A parameterised key (declared in `ParamsByKey`) has a value that is a **function** `(params) => string` per language, with its own params shape (`TranslationValue<Params>`). The same params object type is used by both languages, but each language places and pluralises params independently. Never concatenate params into fixed-order strings. Examples: `practiceSession.progressLabel {current,total}`, `progressReport.subtitle {grade,date}`, `subjectPage.backTo {parent}`, `radarChart.axisDescription {label,state,current,target}`, `blogIndex.pageOf {page,pageCount}`.
- **FR-I18N-004** `useTranslation()` returns `{ lang, t }`. `t(plainKey)` and `t(paramKey, params)` are overloaded so the key decides whether params are required. Lookup: `strings[lang][key] ?? strings.en[key]`; if the value is a function it is called with `params`. Result is never `undefined` for a known key.
- **FR-I18N-005** Components that cannot use the hook (class components such as error boundaries) take `lang` as a prop and index `strings[lang][key]` directly.
- **FR-I18N-006** Lint rule `no-missing-french-translation` (error, applied only to `strings.ts`) flags a plain key whose `fr` is empty, or whose `fr` is byte-identical to `en`. Function-valued entries are not inspected. Exempt from the identical check (proper nouns/cognates): `appNav.brandName`, `art.shape.rect`, `art.shape.triangle`, `art.solid.cube`, `art.char.robot`, `tiltedShapes.bin.rect`, `teen-train.zone.train`, `word-number-snap.word.6`, `site.footer.contact`, `site.footer.facebook`, `blog.section.articles`. Add a new key to the set only for a true cognate/brand.
- **FR-I18N-007** Test helpers: `keysWithPrefix(prefix)` returns the sorted union of keys in either language starting with the prefix; `keyParityGaps(keys)` returns `{ en, fr, identical }`: keys blank (missing/empty/whitespace) in each language, and plain keys whose French equals English. Scene and bank tests assert `keyParityGaps(keysWithPrefix("scene.x.")).fr` is `[]`, allowlisting legitimate cognates in `identical`.

### Language in the URL and detection
- **FR-I18N-010** Every page route lives under `/:lang/*`, with `lang` in {`en`,`fr`}; the path after the segment is identical in both languages (route slugs are not translated). A non-matching `:lang` redirects to `/en/`.
- **FR-I18N-011** The **rendered language is the URL's language segment**. `useTranslation` reads the `:lang` route param; for components mounted outside `<Routes>` (the nav) it also parses the leading `/(en|fr)(/|$)` of the location pathname; with no router or no match it is `en`. It reads the location context without throwing when no router exists.
- **FR-I18N-012** Stored preference: `localStorage` key `learncoreskills.preferences`, JSON `{ "language": "en"|"fr" }`, default `en` when absent; app-wide, not per child profile. `getLanguagePreference(store)` / `setLanguagePreference(store, lang)` take any `{getItem,setItem}` store. The preference is used **only** to pick the language for bare/unprefixed URLs (synchronously, via `bareLanguagePrefix()`); it never overrides an explicit `:lang`. `useLanguagePreference()` never reads the URL.
- **FR-I18N-013** There is **no** browser-language (`navigator.language`) or `Accept-Language` detection; first-time bare visitors get `en`.
- **FR-I18N-014** Language switch (`LanguageFlagControl` and Switch Language card): call `setLanguage(next)` (persist) and navigate to `pathWithLanguage`: replace only the leading segment, keeping the remainder (query/hash handled by the router location); if the current path has no valid language segment, go to `/<next>/`. Navigation, not the preference, changes the rendered language. The nav shows the flag controls; the full choice is on the Switch Language card, shown when the home hash is `#switch-language` (scrolled into view). Each flag has a localised accessible label (`languageFlagControl.english|french`, `appNav.languageAriaLabel`).
- **FR-I18N-015** Flags are inline SVG (GB, FR), `role="presentation"`, not emoji (emoji flags render as letters on Windows).

### Metadata, numbers, dates
- **FR-I18N-020** Page metadata (title, description, Open Graph, canonical, JSON-LD) is derived per language; each page emits hreflang alternates for `en`, `fr`, and `x-default` = English (details in the seo-and-deployment domain). The sitemap groups URLs that differ only by language segment with `xhtml:link` alternates including self.
- **FR-I18N-021** Dates use `toLocaleDateString(lang)` with the active `Language` (e.g. progress report date). Numbers are interpolated by the per-language parameter functions, which choose the decimal and percent presentation; there is no global `Intl.NumberFormat` layer. Percent and count values are passed to strings as numbers.
- **FR-I18N-022** The prerendered HTML shell carries `<html lang="en">` for every page (including French pages and redirect stubs); the document language attribute is not currently switched per page. Screen readers therefore rely on content, not the root attribute (known limitation).

### Content translations
- **FR-I18N-030** `contentStrings.ts` holds `en` and `fr` tables of `Record<string,string>` keyed by existing stable ids: `subject.<id>.name`, `competency.<id>.name`, area/domain keys, `exercise.<activity id>.label`, plus `syllabus.*` labels (e.g. `syllabus.planned`). Pre-school French names come from `preschoolLabels.fr.ts` spread into the `fr` table. The tables are **not** type-enforced complete (content grows independently of releases); `contentKeyParity.test.ts` reports gaps.
- **FR-I18N-031** `resolveContent(key, lang, fallback)` returns `tables[lang][key] ?? tables.en[key] ?? fallback` (fallback is typically the English text already on the data). `activityDescription(exerciseKey, lang)` returns the one-sentence description from `activityDescriptions.ts` for `lang`, or `undefined` if not written (caller then omits it).
- **FR-I18N-032** Mathematics reference data ships both languages from the subject package: `skillsReference` and `skillsTitles` expose `{ en, fr }`, each `Partial<Record<SkillsFrameworkTier, string[]>>`; French is matched to English **by array index**, so both arrays must keep the same length and order per tier. The 19 hardcoded framework domains' French bullets live in `skillsFrameworkSkills.fr.ts`.
- **FR-I18N-033** Every practice question carries both languages: the exercise runner builds `presentation` (en) and `presentationFr` (via `toPresentation(question, "fr")`) for each question; prompts, options and feedback exist in both. New or reworked banks have at least 3 entries per grade/kind in both languages, enforced by a test.
- **FR-I18N-034** Long-form content: legal pages (privacy, about, contact, terms) and first-visit intro are separate markdown files under `content/{legal,intro}/en/` and `/fr/`, selected by `lang`. Blog posts carry a `lang`; a post is served only under its own language segment; hreflang links connect only true counterparts (same slug in the other language) plus `x-default` = the English one. A language with no articles produces a build warning, not a failure.
- **FR-I18N-035** Layout accommodates French strings (typically 15-30% longer): wrap/grow rather than truncate at all supported widths.

## 4. Edge cases

- Dynamic key built at runtime with no French entry: English value/function result is used.
- Component outside a router: English. Component outside `<Routes>` but inside a router: language from pathname prefix.
- Corrupt `localStorage` JSON: `readState` parses unguarded; storage unavailability is surfaced separately by `StorageUnavailableNotice` (a thrown parse is a known weakness).
- Stored preference differs from URL: URL wins, preference is not rewritten until the user switches.
- Inserting a bullet into only one language's reference array silently shifts all later French translations (index matching).
- `/fr/x` for a removed route: localised 404 inside `/:lang`, language stays in the address bar.
- Identical en/fr text that is legitimately the same (cognates) must be allowlisted in the lint rule, not rephrased.
- Function-valued strings are not lint-checked for translation quality (human review).

## 5. Key decisions and rationale

- **URL is authoritative, preference is a default only**: makes pages shareable/indexable per language and avoids the flag and URL disagreeing.
- **Compile-time strictness for chrome, graceful fallback for content**: chrome ships with the code so a missing string is a build error; content grows independently, so a translator lagging must not block releases.
- **Typed parameter functions** instead of `{placeholder}` templates: word order and plurals differ across languages, and params are type-checked.
- **Plain TypeScript tables, no i18n library or runtime fetch**: static, tree-shakeable, works for prerendering, no network dependency.
- **Lint for identical/empty French** complements `tsc` (which only proves presence).
- **Inline SVG flags** for cross-OS rendering.
- **Both languages inside each question** so a language switch mid-session needs no regeneration.
- **Routes untranslated** (same path tail) so switching is a one-segment substitution.

## SOURCES

- 028-french-localization (spec, data-model, contracts, research); language parts of 023, 027, 031; bilingual-content rules from activity specs 033-039, 051, 062, 070.
