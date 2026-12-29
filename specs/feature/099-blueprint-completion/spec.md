# Feature Specification: Blueprint completion

**Feature Branch**: none (work on `main`)

**Created**: 2026-12-29

**Status**: Draft, waiting for owner review. Nothing implemented.

**Input**: "Implement what is missing from the LearnCoreSkills Project Vision & Technical Blueprint. Remove all ads.
Everything in the blueprint should be in the spec."

## Clarifications

### Session 2026-12-29

- Q: The blueprint says no advertisements, but AdSense is set up. → A: Remove all ads.
- Q: Which missing areas are in scope? → A: All of them: offline and security, contributor docs, French and
  English seas, community leaderboard, and everything else in the blueprint.

## Gap analysis

### Already met, or replaced by a later owner decision (no work here)

| Blueprint | Today |
|---|---|
| Use without account; local progress; export/import | Child profiles, progress on device, export/import, encrypted backup |
| First name and age kept on device | Alias and birth year, on device (kept: less personal data than the blueprint asks) |
| Worlds and islands | One sea per subject, islands, topic path, games (095, 096) |
| One character per topic, up to six stages | One friend per island, keepsakes per topic, growth by grade (097). **097 wins** |
| Collection book | `/collection` with three card states, never lowers (097) |
| Reusable activity plugins, build-time assembly, manifests, validation | Activity plugins, catalogue with schema, conformance tests (072, 096) |
| Core/shell separation | Covered by 078 (modularisation) and 096. **Not repeated here** |
| Core/shell/world repository split | `app`, `specs`, `blog`, one repo per subject. Kept |
| Static-first hosting | Cloudflare (098) |
| Final mixed challenge | Island and group reviews (095, open task T051) |
| Registry of subjects and versions | Published subject list with a compatibility check. Kept |
| Visual identity, better characters | 095 and 097. **Not repeated here** |
| Licences | AGPL-3.0, CC BY-SA 4.0, artwork reserved |
| Child never pushes to production unreviewed | Outside contributions come by pull request. Owner and owner's agents keep working on `main` (constitution) |

### Missing (this spec)

Ads removal, privacy-safe analytics, offline use, security baseline, data-loss notice, contributor documentation,
French and English seas, community, synchronisation, content quality pipeline, collection completion percentage.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - No advertisements anywhere (Priority: P1)

A parent or child visits any page and never sees an ad, and no advertising service is contacted.

**Why this priority**: it is the blueprint's first principle and today's site contradicts it.

**Independent Test**: visit home, a syllabus page, an article and an activity; no ad appears and no request goes to
an advertising domain.

**Acceptance Scenarios**:

1. **Given** any page in en or fr, **When** it loads, **Then** no ad slot, ad script or ad consent message exists.
2. **Given** the privacy, terms, about, home and help texts, **When** read, **Then** none of them says the site has ads.
3. **Given** a parent area page, **When** a donation address is configured, **Then** a plain "support the project"
   link is shown to adults only; with none configured, nothing is shown.

### User Story 2 - Play without internet (Priority: P2)

A child who has opened the site once keeps playing on a train or with the network down.

**Why this priority**: "local-first" is a stated principle; learning must not depend on a server.

**Independent Test**: open the site, open a sea, switch the network off, reload and play a game.

**Acceptance Scenarios**:

1. **Given** a sea was opened once, **When** the network is off, **Then** its islands and games open and record stars.
2. **Given** the site was updated, **When** the device reconnects, **Then** the new version is used by the next visit
   and no progress is lost.
3. **Given** content never downloaded, **When** opened offline, **Then** a friendly message says it needs internet once.
4. **Given** a parent opens the save page, **Then** it explains that clearing the browser or changing device loses
   progress, and offers export.

### User Story 3 - A safe site and no tracking (Priority: P2)

A parent can trust that the site runs only its own code, keeps nothing about their child, and does not follow them.

**Why this priority**: children's service; the owner carries the legal risk.

**Independent Test**: inspect response headers and stored cookies on a fresh visit; run the dependency scan.

**Acceptance Scenarios**:

1. **Given** a fresh visit, **When** pages are browsed, **Then** no tracking cookie or persistent identifier is created.
2. **Given** an injected script from another origin, **When** the page runs, **Then** the browser blocks it.
3. **Given** a dependency with a known vulnerability, **When** the daily run happens, **Then** it is reported.
4. **Given** audience figures, **Then** they are totals only (visits, popular seas and games, games started and
   finished, errors), with no name, age, answer or identifier.

### User Story 4 - Someone else can contribute (Priority: P3)

A developer or teacher reads the public documentation, adds a game, and sends it for review.

**Why this priority**: the project is meant to be open source and contributions are impossible without this.

**Independent Test**: a person new to the project follows the guide and gets a new game passing checks locally.

**Acceptance Scenarios**:

1. **Given** the contribution guide, **When** followed, **Then** a new game using an existing answer format passes all
   checks and appears in the preview.
2. **Given** a pull request from outside, **When** opened, **Then** automated checks run without access to any secret,
   and it cannot be merged without owner approval.
3. **Given** a security problem, **Then** the documentation says how to report it privately.

### User Story 5 - French and English seas (Priority: P3)

A child leaves the maths sea, sails to the French or English sea, plays, earns stars and finds friends there.

**Why this priority**: the blueprint's three initial subjects. It is content work of large size.

**Independent Test**: choose each new sea, finish one topic in en and in fr interface, and see its keepsake.

**Acceptance Scenarios**:

1. **Given** the seas home, **When** a new sea is published, **Then** it appears without a change to the framework.
2. **Given** a French or English sea, **When** a topic is finished, **Then** stars, keepsakes, friends and reports
   work as in maths.
3. **Given** a listening game, **When** played, **Then** the device reads in the sea's language; without a voice for
   it, the game is still playable. No voice is recorded.
4. **Given** the parent area, **Then** progress is shown per subject.

### User Story 6 - Optional community (Priority: P4)

A parent chooses to join. The child gets a generated nickname and sees how many explorers found each friend, and
rankings, worldwide and by country.

**Why this priority**: blueprint Phase 4, only after learning is mature, and it needs legal review first.

**Independent Test**: join, earn a friend, see counts and rank; leave, and see the profile gone; block the service and
see the games unaffected.

**Acceptance Scenarios**:

1. **Given** a new install, **Then** community is off and nothing is sent.
2. **Given** an adult passed the adult check and agreed, **When** joining, **Then** a nickname is generated; only a
   random player id, nickname, optional country chosen from a list, and unlocked card ids are sent.
3. **Given** a card earned twice or on two devices of the same player, **Then** it counts once.
4. **Given** a player leaves, **Then** the server deletes the profile and its cards.
5. **Given** the service is down, **Then** learning and collection work as usual.

### User Story 7 - Same progress on two devices (Priority: P4)

A parent keeps a child's progress the same on a tablet and a computer.

**Why this priority**: blueprint Phase 5; export/import and encrypted backup already cover the basic need.

**Independent Test**: play on two devices, sync both, and see the union of stars on each.

**Acceptance Scenarios**:

1. **Given** two devices with different progress, **When** synced, **Then** both hold the best of each and no star,
   friend or history is lost.
2. **Given** a wrong passphrase, **Then** nothing is changed on either side.
3. **Given** a parent stops syncing, **Then** they can delete the remote copy from the site.

### Edge Cases

- A visitor has an old ad-consent choice stored: it is removed and ignored.
- The device storage is full while saving content for offline use: games still work online; progress is never evicted
  to make room for content.
- An old offline version is open while content changes format: progress stays readable.
- Two community players draw the same nickname: allowed; identity is the player id.
- A forged community request claims unknown cards or floods the service: rejected and rate limited.
- A device syncs after a child was deleted elsewhere: the parent is asked, nothing is silently restored.

## Requirements *(mandatory)*

### Functional Requirements

**Free and private**

- **FR-001**: The site MUST NOT show advertisements or contact advertising services, and MUST NOT offer paid features.
- **FR-002**: All public texts in en and fr MUST match FR-001.
- **FR-003**: A donation link MAY be shown, to adults only; it MUST NOT claim tax deductibility.
- **FR-004**: Audience measurement MUST be aggregated, without cookies or persistent identifiers, and MUST never
  include alias, birth year or answers.

**Local-first and security**

- **FR-005**: Content opened once MUST work offline, and updates MUST apply without losing progress.
- **FR-006**: The save page MUST explain how local progress can be lost and offer a backup.
- **FR-007**: The site MUST restrict which code and connections a page may use.
- **FR-008**: Dependencies MUST be scanned automatically and findings reported without blocking deploys.
- **FR-009**: Outside pull requests MUST run checks without secrets and require owner approval.

**Open source**

- **FR-010**: Each public repository MUST carry or link: readme, contribution guide with contribution terms, agent
  instructions, security reporting policy.
- **FR-011**: Documentation MUST cover architecture, educational rules, content and manifest schemas, activity
  contract, design system, collection rules, privacy and security.
- **FR-012**: A documented content pipeline MUST include correctness, age-fit and translation checks, a visual
  description per character, and human approval. No child data may reach a content tool.

**Subjects**

- **FR-013**: A subject MUST own its islands, topics, games, friends, friend drawings and card rules.
- **FR-014**: A French sea and an English sea MUST ship, each with at least 3 islands, 3 topics per island and 2 games
  per topic, for maternelle to grade 2, with en and fr interface.
- **FR-015**: A new game in these seas using an existing answer format MUST need no framework change.

**Community**

- **FR-016**: Community MUST be off by default, opt-in by an adult, and removable with full deletion.
- **FR-017**: It MUST store only player id, nickname, optional country and unlocked card ids; nickname is generated,
  never typed; country is chosen, never inferred.
- **FR-018**: It MUST show card popularity (once per player), a world ranking and a country ranking, computed by the
  server from card ids.
- **FR-019**: The service MUST validate input, limit request rates, be backed up, and never be needed for learning.
- **FR-020**: Community MUST NOT open to the public before the owner records a legal review of children's-data rules.

**Collection**

- **FR-022**: The collection MUST show, for each sea, the percentage of friends found. It never decreases.

**Synchronisation**

- **FR-021**: Synchronisation MUST be parent-managed, encrypted on the device, build on the existing encrypted backup,
  merge without losing earned progress, and allow deleting the remote copy.

### Key Entities

- **Sea (subject)**: islands, topics, games, friends, drawings; published on its own.
- **Offline copy**: the site and subject content stored on the device; replaceable, never holds progress.
- **Community player**: random id, nickname, optional country, set of card ids.
- **Card**: stable id of a friend (at a step) in a subject.
- **Sync copy**: the encrypted bundle of a family's children, with the date of each save.

## Success Criteria *(mandatory)*

- **SC-001**: A crawl of all pages finds 0 requests to advertising domains and 0 tracking cookies.
- **SC-002**: After one visit to a sea, 100% of its games open and save stars with the network off.
- **SC-003**: A newcomer adds a passing game following the guide alone, within 2 hours.
- **SC-004**: Each new sea has at least 18 games, all passing checks in both interface languages.
- **SC-005**: With the community service off, 100% of learning and collection journeys still work.
- **SC-006**: Leaving the community removes the player from rankings and counts within 1 day.
- **SC-007**: Syncing two devices in any order gives the same progress on both, with 0 stars lost.

## Assumptions

- Ads removal supersedes the monetisation parts of constitution VIII and the AdSense tasks in 077; the constitution
  is amended before implementation.
- Community and subjects other than maths need constitution amendments and, for the community service, a new
  decision record (constitution IV and VI of ADR-0006). These are the first tasks of their stories.
- Sync uses the parent's own existing backup storage; no accounts are created on a project server.
- Speaking practice is "say it aloud, then check yourself"; no microphone.
- "First name" stays the existing alias; "age" stays birth year.
- Owner decisions are required, and block only their own story, for: analytics provider, donation platform, French and
  English syllabus and sea/friend names, community legal review and launch.
- Depends on 078 (framework modularisation), 096 T024 (subject template, on hold until story 5 starts) and 097.
