# Technical Architecture

> Status: draft — captures the technical principles from the vision doc. The
> exact production architecture (hosting, API, database choices) should be
> finalized here as decisions are made; log individual decisions as ADRs under
> `docs/architecture/decisions/`.

## Web first

Initial target:

**Responsive PWA**

The same application should work on:

* phone
* tablet
* desktop

## Static-first architecture

Static frontend assets can be deployed through GitHub Pages or a similar static
hosting service.

Dynamic services should be separated behind an API.

Potential architecture:

```text
GitHub
   ↓
Static frontend
   ↓
Cloudflare
   ↓
API / dynamic services
   ↓
Database
```

## Local-first

Free user progress should work without requiring permanent server-side storage.

Users should be able to:

* export their progress
* backup their progress
* restore/import their progress

Cloud synchronization can become a premium feature later.

## Plugin architecture

Exercises must be modular.

Adding an exercise should not require rewriting the core mastery engine.

See `specs/004-exercise-plugin-engine/spec.md` for the plugin contract.

## Testability

Question generation, answer validation and mastery calculations must be
deterministic and heavily tested.

## Privacy & GDPR

The product should minimize personal data.

The system should support:

* child profiles
* parent accounts
* multiple children
* optional username/alias
* country
* age/age band where appropriate

Public profiles must never expose unnecessary identifying information.

Any future public comparison/leaderboard system must use aliases or generated
identifiers rather than children's real names.

The architecture must be designed with GDPR/privacy requirements in mind.

## Open questions / TODO

* [ ] Finalize hosting choice for static frontend (GitHub Pages vs. other).
* [ ] Finalize API/backend stack for dynamic services.
* [ ] Finalize database choice.
* [ ] Define local storage format/schema for progress data (export/import).
