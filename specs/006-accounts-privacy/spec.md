# Spec 006 — Accounts, Multiple Children & Privacy

## Status
Draft

## Summary
Defines parent/child account structure, support for multiple children per
family, and the minimal-data/GDPR-aligned privacy approach.

## Background
Per `docs/product/vision.md`:

> A parent should be able to manage multiple children without paying per
> child. ... The product should minimize personal data.

## Requirements

* Support parent accounts.
* Support multiple child profiles per parent account, free of charge.
* Child profile fields limited to: optional username/alias, country, age/age
  band where appropriate — no unnecessary personal data.
* Public-facing profiles (if any) must never expose identifying information.
* Any future leaderboard/comparison feature must use aliases or generated
  identifiers, never real names.
* Architecture must align with GDPR principles (data minimization, export,
  deletion).
* Progress data must be exportable/importable per child (ties to local-first
  storage in `docs/architecture/ARCHITECTURE.md`).

## Out of scope
* Teacher/classroom accounts (see `specs/008-teacher-mode/spec.md`).
* Cloud sync implementation (premium feature, later).

## Related
* `docs/architecture/ARCHITECTURE.md`
* `specs/008-teacher-mode/spec.md`
