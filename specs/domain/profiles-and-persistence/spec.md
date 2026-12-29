# Profiles, Privacy and Persistence

**Status**: implemented
**Domain**: child profiles, privacy, on-device progress storage, export/import, delete.
**Sources**: see the end of this file.

## 1. Purpose and scope

A family can create several child profiles on one device, free of charge, with no account, no server and no
personal data beyond an alias. Each child's progress is isolated from every other child's. Everything works
offline. A parent can export one child to a JSON file, import it on another device (or the same one), or delete
the child and all their data.

In scope: profile model and storage, active-child selection, school grade derivation from birth year, avatar,
the app-wide language preference store, the IndexedDB progress store, the in-memory progress cache, the
one-time legacy migration, the export file format and its migrations, import (with conflict handling), delete,
the "storage unavailable" notice, privacy rules.

Out of scope (other domains): how progress is displayed (reports, radar, mastery tags), the mastery algorithm,
navigation/routes, the parent-area layout (only the buttons owned here are described), the i18n mechanism
(only the keys used here are listed).

Non-goals: accounts, login, passwords, payments or upgrade checks, any server, automatic cloud sync (only the manual encrypted backup below; the model does not
preclude a future sync but none exists), leaderboards. Clearing site data loses history (accepted).

## 2. Privacy rules

- **PRIV-1** All data stays on the device (localStorage + IndexedDB). Nothing is sent to a server (client-only
  architecture, ADR-0006). Export/import use only the browser Blob/file APIs, no network.
- **PRIV-2** The only per-child personal data is: alias (free text chosen by the parent, intended to be a
  nickname), optional birth year (a year only, never a date), optional emoji avatar. No name, e-mail, country,
  full date of birth, location or device identifier is collected (GDPR data minimisation). A `country` field
  once proposed was never added.
- **PRIV-3** There is no parent account; the parent is implicit. There is no login.
- **PRIV-4** Any future public, comparison or sharing feature must use aliases or generated identifiers, never
  identifying fields.
- **PRIV-5** The export file contains only the data permitted by PRIV-2 (except the avatar, which is not
  exported) plus progress answers.

## 3. User scenarios and acceptance criteria

**S1 Create a child.** From the "switch kid" card (home page) the parent types an alias and optionally a
four-digit birth year, then submits.
- Alias empty or whitespace-only: nothing is created (the form silently ignores submit).
- Birth year blank: child is created with `birthYear = null`.
- Birth year invalid (non-integer, future, more than 20 years back): the form shows the inline message
  `switchKidCard`/`birthYearInput.invalidYear`-style error, nothing is saved, fields are kept.
- Valid: child appears in the list; if it is the first child ever it becomes active; alias and year inputs reset.

**S2 Several children, switch.** Each child chip shows avatar, alias, a grade/year badge and either an "active"
badge or a "switch to <alias>" button. Switching changes the active child everywhere (nav, home, subject
pages, parent area) at once and loads that child's progress. Children never see each other's data.

**S3 Avatar.** Tapping a chip's avatar circle opens a picture picker (a group of emoji buttons); choosing one
stores it and closes the picker. A child with no avatar shows a default derived deterministically from the
profile id (avatar and colour).

**S4 Birth year and grade.** The grade is never typed. It is derived from the birth year and advances by itself
every 1 September. A profile with no birth year but a legacy stored grade keeps showing that grade and the
parent area invites the parent to enter a birth year (`BirthYearInput`, with a "legacy" prompt when a grade
exists and an "unset" prompt otherwise). Invalid input shows `birthYearInput.invalidYear` ("Enter a valid
four-digit year of birth (not in the future, at most 20 years ago)") and saves nothing. A chip badge shows the
birth year if set, else `P` / `G<n>` from the legacy grade, else "no grade set".

**S5 Practise and persist.** Every answered question is written to IndexedDB (fire-and-forget; a failure never
blocks or crashes the session) and to the in-memory cache so every progress screen updates immediately.

**S6 Storage unavailable.** If IndexedDB cannot be opened (private mode, blocked, quota), practice continues
and a visible notice ("Progress may not be saved on this device right now.", key `storageUnavailable.notice`)
is shown at the app root.

**S7 Export.** In the parent area "Export" downloads `<alias>-export.json` for the active child (disabled when
no child is active). Alias is trimmed; empty gives `child-export.json`. No network.

**S8 Import.** "Import a child's data" opens a hidden file input (`accept="application/json"`, aria-label from
`importChildButton.ariaLabel`). Reachable even with zero profiles or no active child. Outcomes:
- success: child restored, progress screens show results immediately (no reload), `onImported` refreshes the
  profile list;
- id matches an existing local profile: a dialog (`role="dialog"`) offers Import as new profile / Replace
  existing / Cancel; nothing is written before the choice;
- failure: an inline `role="alert"` message, one distinct message per reason (section 8.4); nothing is left
  half-written.

**S9 Delete a child.** The parent area shows "Delete this child" for the active child. The first click only
opens a confirmation dialog (`role="dialog"`, aria-label `deleteChildButton.dialogAriaLabel`) naming the child,
warning the deletion is permanent and suggesting an export first. "Yes, delete permanently" deletes; Cancel
only closes the dialog. All text exists in English and French.

**S10 Round trip.** Export, delete, import yields the same report, radar, mastery tags and activity scores. A
child with no practice still shows "no results yet".

**S11 Upgrade from the legacy localStorage log.** On first launch of a build with the single store, previously
recorded answers are carried into IndexedDB invisibly, then the legacy log is removed.

## 4. Functional requirements

### 4.1 Profiles (FR-PROF)

- **FR-PROF-001** Profiles are local; no login, no payment/upgrade check anywhere in profile code; any number
  of children per device.
- **FR-PROF-002** `createChildProfile(store, alias, birthYear?)`: throws `Error("alias is required")` when
  `alias.trim()` is empty (the stored alias is the untrimmed input); throws `invalid birth year: <n>` when a
  given year fails `isValidBirthYear`; mints `id = crypto.randomUUID()`, `createdAt = Date.now()`,
  `birthYear = birthYear ?? null`; appends to the list. The first child ever created becomes active
  (`activeChildId ?? child.id`); later creations never change the active child.
- **FR-PROF-003** Exactly one child (or none) is active. `switchActiveChild` throws `no such child profile:
  <id>` for an unknown id. One shared `ProfilesProvider`/`useProfiles()` instance serves all components; it
  must be mounted above `AppNav` and the routes, and `useProfiles()` throws outside a provider.
- **FR-PROF-004** Grade derivation, `deriveSchoolGrade(birthYear, today = new Date())`:
  `schoolYearStart = today.getMonth() >= 8 ? year : year - 1` (month index 8 = September); `grade =
  schoolYearStart - birthYear - 5`; `<= 0` gives `"P"` (pre-school tier); `> 5` gives `5`; else the integer.
  Examples: born 2019 is G2 on 2026-09-26; Grade 1 is the school year in which the child turns 6.
- **FR-PROF-005** `isValidBirthYear(y, today)`: `Number.isInteger(y)` and `y <= currentYear` and
  `y >= currentYear - 20`.
- **FR-PROF-006** `resolveSchoolGrade(profile, today)`: derived grade if `birthYear != null`, else
  `profile.currentGrade ?? null` (read-time fallback, no migration pass). `currentGrade` is legacy and
  optional (`"P" | 1..5 | null`); profiles created before it existed have no such key; new profiles never write
  it. `setChildGrade` still exists in the package (legacy writer; throws on unknown id) but no UI path creates
  new data with it.
- **FR-PROF-007** `setChildBirthYear(store, id, year)` throws on an invalid year or unknown id.
  `setChildAvatar(store, id, emoji)` throws on unknown id. `upsertChildProfile(store, profile)` replaces the
  entry with the same id or appends it; if there was no active child the upserted one becomes active,
  otherwise the active child is unchanged.
- **FR-PROF-008** Delete (profile list part): `deleteChildProfile(store, id)` throws on unknown id; removes the
  entry; if it was active, the first remaining child becomes active, or `null` if none remain. It does not
  touch progress (caller's job, FR-PROF-010).
- **FR-PROF-009** `listChildProfiles` returns creation order; `getActiveChildId` returns the active id or null.
  All reads parse `localStorage` JSON on each call (no in-package cache); the hook keeps React state in sync via
  its `refresh()` after each write (also exposed for use after an import).
- **FR-PROF-010 Delete orchestration** (`useProfiles().deleteProfile(childId)`, in this order): (1)
  `deleteChildProgress(childId)` (IndexedDB), (2) `clear(childId)` on the in-memory cache, (3)
  `deleteChildProfile`, (4) `refresh()`. If the deleted child was the only one, there is no active child and
  the parent area shows its "no active child" state with import still available. Other children are
  untouched. The legacy localStorage `<child>.mastery-signals` key is not removed by delete; the legacy log is
  consumed (and removed) only by the migration in 4.3 (a child deleted before migration would leave an orphan
  key that the migration ignores because the child is no longer in the profile list).
- **FR-PROF-011** Language preference: key `learncoreskills.preferences`, value `{language: "en" | "fr"}`,
  default `"en"` when absent; stored once for the whole app, never per child. API `getLanguagePreference`,
  `setLanguagePreference` (package `preferences`).

### 4.2 Progress store and cache (FR-PERS)

- **FR-PERS-001** All progress lives in exactly one place: the IndexedDB database. There is no localStorage
  mastery log and no second copy. The app reads progress synchronously from a hydrated in-memory cache
  (section 7) and every progress screen derives from it.
- **FR-PERS-002** Recording an answer (`recordAnswer`) writes the store (atomically with the monthly score) and
  adds the signal to the cache (`addSignal`) first, so readers update at once. The store write is
  fire-and-forget; its rejection is swallowed.
- **FR-PERS-010 Retention**: keep the 50 most recent rows per bucket `(childId, competencyId, grade,
  activityKey ?? "default")`, ordered by `timestamp` then `id`; trimming happens in the same transaction as the
  insert (`putAnsweredQuestion`). The cache applies the identical per-bucket cap (per child:
  `competencyId|grade|activityKey ?? "default"`). The earlier "50 per subject" rule is superseded (it starved
  mastery below its 20-answer minimum). The bucket is a superset of both consumers (mastery's latest-50 window
  per competency+grade; per-activity score windows), so displays are exact.
- **FR-PERS-011 Monthly score update**: in the same transaction as the answer insert, get-or-create the row for
  `(childId, subjectId, yearMonth(timestamp))`; if `attemptsCount < 50`, increment `attemptsCount` (and
  `correctCount` if correct) and set `lastUpdatedAt = timestamp`. Atomic: a reader never sees one without the
  other. The month score therefore covers up to the first 50 answers of that calendar month, not a rolling
  window across months.
- **FR-PERS-012 Lazy freeze**: no background job. In the same write, any existing row of the same
  `(childId, subjectId)` that is not frozen and whose `yearMonth` differs from the new answer's month is put
  back with `isFrozen: true` (counts untouched). A month with no answers has no row (never a misleading 0/50).
  Monthly scores are kept in full; only answer history is windowed. The store never calls `Date.now()` for
  scoring: the caller supplies the timestamp (deterministic, testable).
- **FR-PERS-013** `yearMonth` is `YYYY-MM` from the device-local date of the timestamp (no timezone
  normalisation); it sorts chronologically as a string. A device clock change only affects which bucket new
  answers land in; frozen months are never rewritten.
- **FR-PERS-014** Row ids: answer `${childId}:${subjectId}:${timestamp}:${questionId}` (two answers to the same
  question in the same millisecond collapse into one row); monthly `${childId}:${subjectId}:${yearMonth}`.
- **FR-PERS-015** `restoreProgress(childId, answers, scores)` replaces, never merges: in ONE transaction it
  deletes every existing answer row of the child, writes the incoming rows whose `childId` matches after
  applying retention, and writes (`put`) incoming monthly rows whose `childId` matches **verbatim** (no
  recomputation, so frozen months outside the answer window stay exact). Existing monthly rows of the child are
  not deleted before the put (rows with the same id are overwritten; rows with other ids survive).
- **FR-PERS-016** `deleteChildProgress(childId)` removes all `answeredQuestions` and `monthlyScores` rows of the
  child in one transaction (compound-index range `[childId, ""]..[childId, "￿"]`).
- **FR-PERS-017** `isStorageAvailable()` resolves true if the database can be opened, false otherwise. A failed
  open does not poison later calls (the cached open promise is cleared so a retry can succeed).
- **FR-PERS-018** `MasterySignal` carries required `correctAnswer` and `submittedAnswer`; every exercise
  plugin passes them through uniformly (no per-plugin logic). `activityKey` is added by `persistSignal` from the
  exercise key; `subjectId` is the exercise's primary competency's subject.
- **FR-PERS-019** The cache's `entryToSignal` maps `timeTakenMs ?? 0` to `timeMs`; a storage failure during
  hydration leaves an empty but hydrated snapshot.

### 4.3 Legacy migration (FR-PERS-02x)

- **FR-PERS-020** `runProgressMigration()` runs once at app start (`App.tsx`, rejections swallowed), never
  blocking first render. It fetches the subjects index (`competencyIds` per subject) to build
  `competencyId -> subjectId`; if the index fails to load the resolver resolves nothing (signals are then
  unresolved and the run is retried next launch). After migration it re-hydrates the active child's cache.
- **FR-PERS-021** `migrateFromLocalStorageIfNeeded(resolveSubjectId, store)`: if the `signalsV2Migration`
  marker exists, return. Otherwise for each child in `learncoreskills.profiles` that has the legacy key
  `learncoreskills.child.<id>.mastery-signals` (JSON array): read signals (renaming old `tier` to `grade`,
  dropping unusable ones lacking `competencyId`/`grade`/`correct`/`timestamp`/`questionId`; missing
  `correctAnswer`/`submittedAnswer` become `""`), map each to a row (`timeMs` becomes `timeTakenMs`, optional
  `activityKey` kept), merge with rows already stored (existing wins on same id), apply retention, write in one
  transaction per child (deleting existing rows trimmed out), then count monthly scores for only the newly
  added rows, then remove the legacy key.
- **FR-PERS-022** The legacy key is kept (and the marker not written) when: the JSON is unparseable, or any
  signal's competency cannot be resolved to a subject. Migration retries on the next launch. When all children
  are done, marker `localStorageMigration` (if absent) and `signalsV2Migration` are written to `meta`. A second
  run changes nothing; a new user with no legacy data just gets the markers.
- **FR-PERS-023** Nothing leaves the device; two children never affect each other.
- **FR-PERS-024** Storage failure UX: `useStorageAvailable()` starts `true` (optimistic), checks once at
  startup, flips to false if the check fails; `StorageUnavailableNotice` renders nothing while available.

### 4.4 Export / import (FR-EXP)

- **FR-EXP-001** Export writes `schemaVersion = 4` always (no "export as older version"), `exportedAt =
  Date.now()` (informational), `profile {id, alias, createdAt, currentGrade (null when absent), birthYear (only
  when defined on the profile)}`, `recentAnswers` (all retained rows for every subject the child has history
  in), `monthlyScores` (all rows for those subjects). `avatar` is not exported (a restored child gets the
  default avatar). Pretty-printed JSON (2 spaces), `application/json`, downloaded via Blob + object URL +
  temporary `<a download>`; filename `${alias.trim() || "child"}-export.json`. `exportChild` throws `no such
  child profile` for an unknown id.
- **FR-EXP-002** A file is fully validated before anything is written (section 8.3/8.4).
- **FR-EXP-003** Import with no id collision: restore progress first (`restoreProgress`, then hydrate the
  cache), then upsert the profile. On a progress write failure: best-effort `deleteChildProgress`, `clear`
  the cache, report `storage-failed`, write no profile. Result: no half-restored child.
- **FR-EXP-004** Id collision with an existing local profile: nothing written; return the parsed data and show
  the conflict dialog with the file's alias. Choices:
  - Import as new profile: new `id = crypto.randomUUID()`, rows' `childId` rewritten to the new id, progress
    restored, profile upserted under the new id with the file's alias etc.; the existing profile is untouched.
    On failure: cleanup as above and `errorStorageFailed` shown.
  - Replace existing: restore (one transaction) into the existing id, then upsert the profile (overwriting
    alias/createdAt/grade/birthYear; the upserted object replaces the whole entry, so the existing avatar is
    dropped). Failure leaves the old rows intact.
  - Cancel: closes the dialog, nothing written.
- **FR-EXP-005** After a successful import the cache for the child is hydrated before the UI refreshes; the
  imported child is not automatically made active unless it is the first profile on the device
  (`upsertChildProfile` rule).
- **FR-EXP-006** Imported mastery percentages reproduce the exported child's within the bounded history the
  file carries (50 per bucket plus full monthly scores).

## 5. Storage schema

### 5.1 localStorage (synchronous key-value; typed through a minimal `KeyValueStore`
`{getItem(key): string|null, setItem(key, value): void}` so tests use an in-memory fake)

| Key | Value |
|---|---|
| `learncoreskills.profiles` | JSON `ProfilesState { children: ChildProfile[]; activeChildId: string \| null }`. Absent means `{children: [], activeChildId: null}` |
| `learncoreskills.preferences` | JSON `{ language: "en" \| "fr" }`, default `en` |
| `learncoreskills.child.<childId>.<key>` | `childStorageKey(childId, key)`; per-child namespace. The only key still read is the legacy `mastery-signals` (migration input only, then deleted) |

`ChildProfile`:

| Field | Type | Notes |
|---|---|---|
| `id` | string | UUID v4 (`crypto.randomUUID()`) |
| `alias` | string | required, non-blank after trim |
| `createdAt` | number | epoch ms |
| `birthYear` | number or null, optional | integer within 20 years before now, not in future; written as `null` when not given |
| `currentGrade` | `"P" \| 1..5 \| null`, optional | legacy only; read as `?? null` |
| `avatar` | string or null, optional | one emoji from the fixed `AVATARS` list; default derived from id |

### 5.2 IndexedDB

Database `learncoreskills`, native `version` 1 (independent of the export `schemaVersion`). Created in
`onupgradeneeded`; one cached open promise is shared. Package `@learncoreskills/progress-store`, zero runtime
dependencies, hand-written against the native API (no `idb`/`dexie`); tests use `fake-indexeddb`. The
version is bumped only with an `onupgradeneeded` step for future structural changes; none exist yet.

**`answeredQuestions`** (keyPath `id`; indexes `childId+subjectId` (compound), `timestamp`):

| Field | Type | Notes |
|---|---|---|
| `id` | string | `${childId}:${subjectId}:${timestamp}:${questionId}` |
| `childId` | string | |
| `subjectId` | string | denormalised at write time so history reads need no catalog join |
| `competencyId` | string | |
| `grade` | number | grade the question was generated at |
| `questionId` | string | |
| `correctAnswer` | string or number | from the plugin's presentation result |
| `submittedAnswer` | string or number | the child's actual value, not only a flag |
| `correct` | boolean | fast pass/fail queries |
| `timestamp` | number | epoch ms; caller supplied |
| `timeTakenMs` | number, optional | question visible to answer/timeout |
| `activityKey` | string, optional | `ExerciseDefinition.key`; absent on legacy rows (bucket `"default"`) |

**`monthlyScores`** (keyPath `id`; index `childId+subjectId`):

| Field | Type | Notes |
|---|---|---|
| `id` | string | `${childId}:${subjectId}:${yearMonth}` |
| `childId`, `subjectId` | string | |
| `yearMonth` | string | `YYYY-MM`, device-local |
| `attemptsCount` | number | 0..50 |
| `correctCount` | number | score is `correctCount` of `attemptsCount` |
| `isFrozen` | boolean | false for the live month; set true once, lazily |
| `lastUpdatedAt` | number | epoch ms of the last counted answer |

**`meta`** (keyPath `id`): `{ id: "localStorageMigration" | "signalsV2Migration", completedAt: number }`.
Markers live in IndexedDB so they share the data's durability.

## 6. Interfaces (`@learncoreskills/progress-store`)

- `recordAnswer(input)`: input = `childId, subjectId, competencyId, grade, questionId, correctAnswer,
  submittedAnswer, correct, timestamp` and optional `timeTakenMs, activityKey`. One transaction over both
  stores (FR-PERS-010..012).
- `getChildAnswers(childId)`: all retained rows of the child, oldest first (feeds the cache).
- `getRecentAnswers(childId, subjectId)`: all retained rows for the pair, newest first.
- `getMonthlyScores(childId, subjectId)`: chronological (oldest first). `getCurrentMonthScore(childId,
  subjectId, yearMonth)`: the row or `undefined`.
- `getSubjectsWithHistory(childId)`: distinct subject ids with answer rows.
- `restoreProgress`, `deleteChildProgress`, `isStorageAvailable`, `migrateFromLocalStorageIfNeeded` (see above).
- Exported helper constants: `MAX_ENTRIES_PER_BUCKET = 50`, `bucketKey`, `applyRetention`, `byOldestFirst`
  (oldest first by timestamp then id), `yearMonthFor`.
- `@learncoreskills/profiles`: `createChildProfile, upsertChildProfile, listChildProfiles, getActiveChildId,
  switchActiveChild, setChildGrade, setChildBirthYear, setChildAvatar, deleteChildProfile, deriveSchoolGrade,
  isValidBirthYear, resolveSchoolGrade, childStorageKey`; types `ChildProfile, ProfilesState, SchoolGrade,
  KeyValueStore`.
- `@learncoreskills/child-export`: `serializeChildExport(profile): Promise<ChildExportFileV4>` (reads the store;
  accepts a structural profile type, so a real `ChildProfile` is passed as is), `parseChildExport(raw,
  resolveSubjectId?)`, types `ChildExportFileV1..V4`, `ParsedChildExport`, `ParseResult`,
  `CURRENT_SCHEMA_VERSION = 4`, `OLDEST_SUPPORTED_SCHEMA_VERSION = 1`.
- App `useProfiles()`: `children, activeChildId, createProfile(alias, birthYear?), switchProfile, setAvatar,
  deleteProfile (async), refresh`.
- App cache (`storage/progressCache.ts`): `hydrateProgress(childId)` async, `getSignals`, `isHydrated`,
  `addSignal`, `clear`, `subscribe`, `getVersion` (for `useSyncExternalStore`); `readMasterySignals(childId)`
  is the synchronous reader (empty until hydrated).
- App import: `importChild(file): Promise<ImportResult>` with `ImportResult = {status:"imported", childId} |
  {status:"conflict", parsed} | {status:"error", reason}`; `importAsNewProfile(parsed): Promise<string>`;
  `importReplacingExisting(parsed): Promise<string>`; `exportChild(childId)`.

## 7. In-memory progress cache

`Map<childId, MasterySignal[]>` plus a hydrated set, subscriber set and a version counter. Never persisted.
Hydrated: at app start for the active child, whenever the active child changes, after migration, and after
import. `addSignal` appends and applies the 50-per-bucket cap; `clear` forgets a child (on delete or failed
import). `hydrateProgress` and `addSignal`/`clear` notify subscribers. `appendMasterySignal` (the old
localStorage writer) no longer exists.

## 8. Export file format

### 8.1 Current shape (v4)

```json
{
  "schemaVersion": 4,
  "exportedAt": 1760000000000,
  "profile": { "id": "uuid", "alias": "Mia", "createdAt": 1750000000000, "currentGrade": null, "birthYear": 2019 },
  "recentAnswers": [ /* AnsweredQuestionEntry rows, section 5.2 */ ],
  "monthlyScores": [ /* MonthlyScore rows, section 5.2 */ ]
}
```

A shipped version's shape is frozen. A change is a new `schemaVersion` plus a migration step appended to the
chain; dropping support for a version means removing its step and raising `OLDEST_SUPPORTED_SCHEMA_VERSION` in
one deliberate change.

| Version | Shape |
|---|---|
| 1 | `profile {id, alias, createdAt}` + `masterySignals[]` (signals carry `tier`) |
| 2 | adds `profile.currentGrade` (null or `"P"`/1..5) |
| 3 | signals' `tier` renamed `grade` |
| 4 | `masterySignals` replaced by `recentAnswers` + `monthlyScores`; `profile.birthYear` optional (added with no bump: a file without it parses) |

### 8.2 Migrations (pure, in `migrations.ts`)

- 1 to 2: `currentGrade = null`.
- 2 to 3: each signal `tier` becomes `grade` (same value).
- 3 to 4: complete signals (string `competencyId`, numeric `grade`, boolean `correct`, numeric `timestamp`,
  string `questionId`, string/number `correctAnswer` and `submittedAnswer`) are mapped to a subject via the
  caller-supplied `resolveSubjectId` (unresolvable or incomplete signals are dropped, never guessed), sorted by
  timestamp, and replayed oldest first: answers keep the last 50 **per subject** (this export-migration replay
  uses the older per-subject cap, not the per-bucket rule; the subsequent `restoreProgress` applies the
  per-bucket rule), row ids are `${subjectId}:${timestamp}:${questionId}` with `childId` filled from
  `profile.id`, and monthly scores are built with the same count-to-50 and lazy-freeze rules as the live store.
  Resulting `recentAnswers` newest first, `monthlyScores` ascending `yearMonth`.

### 8.3 Parsing (`parseChildExport`, pure, never throws)

1. Not a non-null object: `invalid-shape`.
2. `schemaVersion` not a positive integer: `invalid-shape`.
3. `> 4`: `unsupported-newer-version`. `< oldest supported`: `unsupported-older-version` (unreachable today
   as the oldest is 1; also returned if a version has no registered step).
4. Apply migrations step by step to version 4.
5. Shape check on the migrated value: `profile` object; `id` non-empty string; `alias` string; `createdAt`
   number; `currentGrade` null, `"P"` or integer 1..5; `birthYear` absent/null or integer 1900..2200;
   `recentAnswers` and `monthlyScores` arrays (rows themselves are not validated). Failure: `invalid-shape`.
6. Success: `{ok:true, data:{profile{id,alias,createdAt,currentGrade,birthYear?}, recentAnswers,
   monthlyScores}}`.

### 8.4 Import failure reasons and messages

`unreadable` (file read or `JSON.parse` failure, produced by `importChild`), `invalid-shape`,
`unsupported-newer-version`, `unsupported-older-version`, `storage-failed`. Each maps to its own localized
message (`importChildButton.errorUnreadable|errorInvalidShape|errorUnsupportedNewer|errorUnsupportedOlder|
errorStorageFailed`); never a blank or generic error. Messages exist in English and French.

## 9. Edge cases and easy-to-forget behaviour

- `currentGrade` may be missing entirely in old stored profiles; always read `?? null`.
- Same-millisecond answers order stably (timestamp then id).
- The 50-answer cap is per child, competency, grade and activity, not per subject; monthly scores are never
  capped by retention (only 50 attempts per month).
- Old-version files import with missing grade/activity bucketed from file contents only (nothing invented).
- Import with zero existing profiles works (restore onto a new device); the first imported profile becomes
  active.
- Import writes progress before the profile; delete removes progress before the profile.
- The subjects index is needed to import pre-v4 files and to migrate legacy logs; if it cannot be loaded those
  signals are dropped (import) or left for the next launch (migration).
- `progress-store` must stay free of app dependencies; `migrateStoredSignal` (tier to grade) is deliberately
  duplicated there.
- The legacy `ParentProfile`/leaderboard idea is only a design guardrail (PRIV-4), not a feature.
- The shared provider must wrap the nav: a profile written by `SwitchKidCard` must be visible to `AppNav`.

## 10. Key decisions and rationale

- Profiles/preferences in localStorage behind a minimal `KeyValueStore` interface: synchronous, trivially
  faked in tests, `window.localStorage` satisfies it unchanged. Flat `ChildProfile[]` plus an active pointer;
  no parent entity (YAGNI, no accounts).
- `id` via `crypto.randomUUID()`, `createdAt` via `Date.now()` inside the creator: no injection needed.
- Birth year stored, grade derived: the grade advances every September without parent action; converting once
  to a stored grade was rejected (yearly manual bump). The date is injectable for tests on both sides of
  1 September. No schema bump for `birthYear` (a bump would make new exports unreadable by older builds).
- Native IndexedDB, no wrapper library: the surface is small and zero dependencies keeps the bundle small;
  `fake-indexeddb` for tests; one database versioned with `onupgradeneeded`.
- Single progress store (no dual write): one source of truth; the synchronous reader API that screens need is
  preserved through the hydrated cache rather than rewriting every consumer as async.
- Retention bucket = child, competency, grade, activity: superset of both consumers, so scores are exact.
- `subjectId` denormalised onto rows and the competency to subject resolver injected by the app: the store has
  no catalog.
- Markers in IndexedDB, legacy key deleted only after the new copy is committed: interruption-safe.
- Export JSON with a top-level integer `schemaVersion` and forward migration chain in a pure package
  (`child-export`): testable, old fixtures `v1..v4.json` guard every step. Conflict detection matches by
  profile id; the parent decides (never silent merge or overwrite). Native Blob/file APIs, no dependency.
- Monthly freeze is lazy and deterministic (no timers), monthly rows restored verbatim on import.

## 11. Code map

- `app/packages/core/profiles/src/{profiles,namespace,types}.ts`
- `app/packages/core/preferences/src/{preferences,types}.ts`
- `app/packages/core/progress-store/src/{database,answered-questions,monthly-scores,restore,migrate-from-local-storage,index,types}.ts`
- `app/packages/core/child-export/src/{types,parse,serialize,migrations}.ts`, fixtures `tests/fixtures/v1..v4.json`
- `app/apps/web/src/hooks/{useProfiles.tsx,useStorageAvailable.ts}`
- `app/apps/web/src/storage/{progressCache,masterySignals,progressMigration}.ts`
- `app/apps/web/src/io/{exportChild,importChild}.ts`
- `app/apps/web/src/domain/session/practiceSession.ts` (`persistSignal`)
- `app/apps/web/src/components/{SwitchKidCard,BirthYearInput,StorageUnavailableNotice,avatar}.tsx`
- `app/apps/web/src/components/parent/{DeleteChildButton,ExportChildButton,ImportChildButton,ImportConflictDialog}.tsx`
- Strings: `app/apps/web/src/i18n/strings.ts` keys `storageUnavailable.*`, `birthYearInput.*`, `switchKidCard.*`,
  `deleteChildButton.*`, `importChildButton.*`, `importConflictDialog.*`, `exportChildButton.*`.

## Encrypted GitHub backup (opt-in; merged from 090)

A parent can back up every child to a private GitHub Gist and restore on another machine. Data is encrypted in the
browser; GitHub only holds ciphertext. Parent area only (`/:lang/parent/backup`), never required. This is the one
opt-in exception to "data never leaves the device"; the privacy page (en, fr) and the guide `encrypted-backup` say so.
Code: `app/apps/web/src/backup/{crypto,gistClient,payload}.ts`, `components/parent/{BackupPage,AdultCheck}.tsx`.

### Decisions

- Auth is a GitHub personal access token pasted by the parent, held in memory only. "Sign in with GitHub" is not built:
  the token endpoints are not callable from a browser and would need a proxy and its own ADR.
- Encryption: parent passphrase, AES-256-GCM, key from PBKDF2-SHA-256.
- One encrypted file holds all children: profile data, answer history, scores (as in the child export) plus each
  child's math-tips progress (`lcs.mathTips.<childId>`). Payload `{v: 1, children: [{export, mathTips|null}]}`.

### Scenarios

1. **Back up (P1).** Parent area → "Backup to GitHub". Steps: adult check → consent text → paste token, enter and
   confirm passphrase → "Back up now". Result: "Backed up N children at <time>". One gist is created the first time and
   updated afterwards.
2. **Restore (P1).** On any machine (also with zero profiles): adult check → token → passphrase → "Restore". Finds the
   backup gist, decrypts, shows what it contains (child count, aliases), then imports with the existing conflict
   dialog (merge/keep/replace per child). Nothing is overwritten silently.
3. **Wrong passphrase or tampering (P1).** Decryption fails with one generic message ("Wrong passphrase, or the backup
   is damaged"); nothing is imported.
4. **Delete the backup (P2).** "Delete backup from GitHub" removes the gist after a confirm.
5. **Plain-language help (P2).** A short guide (en + fr): how to create the token (classic, **only** the `gist` scope,
   short expiry), why a passphrase is needed, what happens if it is lost (the backup cannot be recovered by anyone).

### Security rules (each has a test)

- Encryption format (versioned JSON, base64 fields): `{ v:1, kdf:"PBKDF2-SHA256", iter:600000, salt, iv, ct }`;
  AES-256-GCM, fresh random 12-byte IV per backup, additional data `"lcs-backup-v1"`. Uses WebCrypto only, no new
  dependency. Unknown `v`/`kdf`/`iter` outside a sane range is rejected before any key derivation.
- Plaintext (child data) and passphrase never leave memory unencrypted: not logged, not in `localStorage`, not in
  URLs, not in analytics, not in error messages, not in the gist description or filename.
- Token: held in React state only, cleared after each operation and on leaving the page; `type="password"`,
  `autocomplete="off"`; never persisted, never exported. The UI says "classic token, `gist` scope only, set an expiry".
- Gist: **secret** gist (unlisted), generic description "learnCoreSkills backup", single file
  `learncoreskills-backup.enc.json`. No alias, no age, no count in names or description.
- Passphrase: at least 12 characters, entered twice when backing up; a strength hint recommends 4+ random words.
  Never stored. (A secret gist's URL is not a secret and an attacker can try passphrases offline, so strength and
  the PBKDF2 cost are the defence.)
- Restore validates the decrypted JSON against the existing child-export schema before touching local data; a
  child's id collision goes through the existing import conflict dialog.
- Network: only `https://api.github.com/gists*`; the site sets no CSP. No token in
  the URL; `Authorization` header only. Errors map to friendly messages (bad token, no gist scope, rate limit,
  offline) without echoing server text.
- Parent gate: the backup screen asks an adult-level question (e.g. a 3-digit × 2-digit product) before it opens;
  not reachable from a child's practice screens. This is a deterrent, not authentication.
- The page loads no ads and does not start analytics while the form is shown.
- Previous gist revisions stay in GitHub history under the old passphrase; the guide says so, and a changed
  passphrase only protects revisions made after the change.

Out of scope: Auto or scheduled backup, multi-gist/per-child backups, sign-in with GitHub (OAuth), recovery codes, sharing a
backup between two parents' accounts, backing up app settings other than children.

## Opt-in practice notes

Off by default. A switch in the parent area (behind the adult check) lets the app keep, per child in
`localStorage`: the questions the child flagged as confusing (activity, level, seed, competency, time) and a random
pseudonym. Nothing is sent. The parent may download a summary file (per-skill counts, median time, flagged question
ids, day offsets, export day; never alias, birth year, avatar, profile id, exact timestamps or typed answers) and send
it to the site owner if they choose. Turning the option off or deleting the child deletes the record. The notes are not
part of the child export or the encrypted backup. The Privacy page (en, fr) has an "Optional practice notes" section.
Purpose limitation: fixing and improving activities only, never ads or profiling.
Code: `storage/practiceSignals.ts`, `hooks/useItemSignals.ts`, `io/exportPracticeSummary.ts`,
`components/parent/PracticeSignalsCard.tsx`, `packages/core/child-export/src/signals.ts`.

## SOURCES

- specs/006-accounts-privacy
- specs/009-v1-app-shell (profile parts)
- specs/011-parent-area-export-import
- specs/015-mixed-operations-grade-rename (v3 export)
- specs/032-indexeddb-persistence
- specs/043-delete-child-profile
- specs/044-birth-year-grade
- specs/063-progress-single-store
- specs/090-gist-encrypted-backup
