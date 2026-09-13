# Phase 0 Research: V1 App Shell (Practice Loop Integration)

## 1. Where does the persisted per-child `MasterySignal[]` log live, and who writes it?

**Decision**: A new `apps/web/src/storage/masterySignals.ts` module: `readMasterySignals(childId):
MasterySignal[]` (parses the JSON array at `childStorageKey(childId, "mastery-signals")`, `[]` if
absent) and `appendMasterySignal(childId, signal): void` (reads, pushes, re-serializes, writes
back). Each answered question calls `appendMasterySignal` immediately — not batched until session
end.

**Rationale**: Every one of the five dependency packages explicitly documents storage as the
caller's job (`003-mastery-engine`'s contract: "no storage, no I/O... the caller owns reading the
signal log"; `006-accounts-privacy`'s contract: "this package does not persist mastery signals...
it only hands out the namespaced key"). Writing immediately per-answer, rather than batching,
is what makes the abandoned-session edge case and SC-003 (survives reload) true without any
extra bookkeeping — there's no "pending" buffer that could be lost.

**Alternatives considered**:
- Batch all 10 signals and write once at session end — rejected: directly contradicts the spec's
  abandoned-session edge case (signals for questions answered so far must remain saved even if the
  session never finishes).
- Put this logic inside one of the five existing packages — rejected: every one of them has
  already, deliberately, drawn its boundary to exclude storage (research.md decisions in `003`'s
  and `006`'s own specs); this is exactly the seam those packages left for `apps/web` to fill.

## 2. How is a fresh session's seed chosen?

**Decision**: `Date.now()` (or `crypto.getRandomValues` if stronger uniqueness is desired) at the
moment "Start session" is pressed, passed once to `createSession(tier, seed)`.

**Rationale**: `002-mental-addition-exercise`'s determinism requirement (FR-005) is "same
`(tier, seed)` → same session," which this app never needs to rely on — every real session should
be a *different* set of questions. `Date.now()` is simplest and sufficient; nothing in any spec
asks two different real sessions to ever produce the same questions.

**Alternatives considered**:
- A persisted "next seed" counter — rejected as unnecessary complexity; no requirement depends on
  seed reproducibility across real sessions, only within a single `generateAdditionQuestion`/
  `createSession` call (already proven by `002`'s own tests).

## 3. How does the UI stay in sync with `@learncoreskills/profiles`, given that package has no
   built-in reactivity (it's a plain synchronous function library over a `KeyValueStore`)?

**Decision**: A `useProfiles()` React hook holds `{ children, activeChildId }` in local component
state, calling `listChildProfiles`/`getActiveChildId` once on mount to initialize it, and after
every mutating call (`createChildProfile`, `switchActiveChild`) re-reading and updating that state
— i.e. the hook is a thin, manually-synced cache in front of the package's pure functions, not a
new persistence mechanism.

**Rationale**: `@learncoreskills/profiles` is intentionally a plain synchronous library (per its
own research.md — no I/O beyond the injected `KeyValueStore`, no framework dependency) so it stays
usable outside React too. Reactivity is a React-specific, `apps/web`-only concern; adding it inside
the package would couple a framework-agnostic core package to React for no benefit any other
consumer would share.

**Alternatives considered**:
- A global state library (Redux/Zustand/Context-based store) — rejected: one hook covering one
  small piece of state is enough for this feature's scope; introducing a new dependency for it
  would be exactly the kind of premature abstraction the project avoids elsewhere.

## 4. Does this feature need an i18n library, given `001`'s `Competency.nameKey`/`descriptionKey`
   are translation keys?

**Decision**: No. `curriculum.ts`'s `Competency` record still carries real key strings (satisfying
`001`'s contract and Constitution Principle VII at the data-model level), but nothing in this
feature resolves them — UI chrome (buttons, headings, feedback text) is hardcoded English text for
now, exactly as `apps/web` already has no i18n setup.

**Rationale**: The spec's own Assumptions section defers visual/UX polish, and Constitution
Principle VII's requirement is that "the architecture MUST NOT be structurally limited to... any
single language, even though... the initial UI ships in one language" — the data model already
satisfies that; adding `react-i18next` now, with only one language and no translated copy to load,
would be speculative infrastructure with no content to justify it yet.

**Alternatives considered**:
- Wire `react-i18next` now with a single `en` locale file — rejected as out of this feature's
  scope per spec.md's Assumptions; revisit when a second language is actually being added.
