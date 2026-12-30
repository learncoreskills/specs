<!--
Sync Impact Report
Version change: 1.13.0 → 1.14.0
Modified principles: IV "Local-First Privacy" now allows one server-side record, the optional community of
spec 099 US6 (ADR-0010). Product Constraints: the no-backend line names that exception.
Templates requiring updates: none
-->

<!--
Sync Impact Report
Version change: 1.12.0 → 1.13.0
Modified principles: none. Product Constraints: the mathematics-only constraint now also allows early French
and English (maternelle to grade 2, spec 099 US5).
Templates requiring updates: none
-->

<!--
Sync Impact Report
Version change: 1.11.0 → 1.12.0
Modified principles: VIII "Free Core, Paid Convenience" → "Free for Everyone" (no advertisements, no paid
features, donations allowed; spec 099). IV and Product Constraints: "premium" wording removed.
Templates requiring updates: none
-->

<!--
Version change: 1.10.0 → 1.11.0
Added principle IX (Fast Delivery). Coverage gates now run daily and no longer block a deploy.

Sync Impact Report
Version change: 1.9.0 → 1.10.0
Modified principles: none
Updated sections:
  - Development Workflow — work happens on `main` only (no per-feature branches unless genuinely
    needed and owner-approved); implemented features merge into `specs/domain/<domain>/spec.md`
    and their folder is deleted, git history being the archive.
  MINOR: materially changed workflow guidance.
Templates requiring updates: none
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.8.0 → 1.9.0
Modified principles:
  - III. Progressive, Non-Linear Difficulty — tier vocabulary updated per spec 057
    (detailed-syllabus-migration): the baseline tier below Grade 1 is now named "K" (not "P"),
    and the scale is described as K plus a G1-G5 ramp with G6 as a non-gating bridge tier. A
    competency at K MAY still expose a single difficulty level; G6 is a recommended, non-blocking
    bridge, never a prerequisite gate. Non-linear, parallel progression is unchanged.
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — child-facing UI bullet now reads "tier K through G6" instead of
    "the baseline tier through grade 5".
  MINOR: materially expanded guidance on an existing principle (adds the G6 bridge tier, renames P→K).
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.7.0 → 1.8.0
Modified principles: none
Added sections: none
Removed sections: none
Updated sections:
  - Development Workflow — added a rule that automated implementation work (including
    /speckit-implement) MUST NOT launch a dev server or drive the app through a browser/GUI
    automation tool as a validation step; implementation-time validation is the automated suite
    (unit tests, coverage, typecheck, lint via scripts/validate.ps1)
    only. Manual/exploratory GUI verification is the user's own responsibility. Prompted by an
    explicit user correction during 026-web-domain-separation's implementation (an agent had
    started launching the dev server and driving it with Playwright to "verify" the refactor).
    MINOR: new workflow rule, not previously stated anywhere in the constitution.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.6.1 → 1.7.0
Modified principles:
  - III. Progressive, Non-Linear Difficulty — two wording changes, both prompted by spec 017
    (baseline-mastery-tracking), which adds a real tracked "P" (pre-school baseline) tier below
    Grade 1 for mathematics:
    1. "Every competency MUST expose multiple difficulty tiers" is now scoped to competencies
       positioned within the Grade 1-5 scale; a competency at a baseline tier below Grade 1 MAY
       expose a single difficulty level instead, since it represents an age band's expected skill
       set rather than a graduated ramp. The competency data model already permitted a single
       declared difficulty level, so this corrects the principle's prose to match, not the model.
    2. "The user-facing Grade 1–5 progression" is now described as a baseline tier below Grade 1
       plus the Grade 1-5 scale, so the principle no longer describes a closed 1-5 range when a
       real tracked tier exists below it.
    Also added one sentence making explicit that a baseline tier is a recommended, non-blocking
    starting point, not a hard prerequisite gate for Grade 1 — consistent with the principle's
    existing non-linear-progression rule, not a new rule.
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — the playful/game-like child-facing UI bullet now reads "the baseline
    tier through grade 5" instead of "grades 1–5", for the same reason as the Principle III change
    above.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.6.0 → 1.6.1
Modified principles:
  - III. Progressive, Non-Linear Difficulty — wording-only correction: "user-facing Level 1–5
    progression" → "user-facing Grade 1–5 progression". The word "Level" matched neither the
    current UI implementation (which labels this progression "Tier") nor the product's own
    established public vocabulary for a 1-5 progression scale ("Grade", per the P/G1-G5 bands in
    docs/product/PRIMARY-SKILLS-FRAMEWORK.md, already used verbatim in the shipped Competency
    Reference feature, spec 013). No normative change: the principle still requires the
    user-facing progression be a display abstraction over the same underlying tier model, not a
    separately-maintained parallel system. Prompted by spec 015 (mixed-operation practice
    sessions), which renames the internal "tier" concept to "grade" and needed the constitution's
    own illustrative wording to stop contradicting that name. PATCH: wording/clarification only,
    no principle redefinition.
Added sections: none
Removed sections: none
Updated sections: none
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.5.0 → 1.6.0
Modified principles: none
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — broadened the v1.5.0 mathematics-only exception. It previously covered
    only the illustrative whole-child radar chart, with non-mathematics domains shown as bare
    "not tracked yet" placeholders. It now also covers a read-only, parent-facing textual
    competency reference ("what your child will learn") that displays the full grade-by-grade
    (P/G1-G5) skill text from `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` for every domain, not
    only mathematics. Every other guardrail from v1.5.0 is unchanged: non-mathematics domains
    still get zero real mastery data, zero mastery computation, zero new competency/subject data
    model entries, and zero exercises — only the scope of static, illustrative reference *display*
    content widens; mathematics remains the only subject with real tracked competency/mastery
    data. MINOR: materially expanded guidance on an existing narrowly-scoped exception, not a
    principle removal or redefinition.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.4.0 → 1.5.0
Modified principles: none
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — added a narrow, explicit exception to the mathematics-only clause: a
    purely illustrative, read-only "whole-child skill map" visualization (e.g. a radar/spider
    chart spanning all domains in `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`) may render in the
    parent-facing advancement report, showing non-mathematics domains as explicit "not tracked
    yet" placeholders. This is a UI/documentation-scope exception only — it does not lift the
    mathematics-only constraint for actual product functionality (exercises, mastery tracking,
    competency content, new subject data models) in any subject besides mathematics. MINOR: a new
    constraint carve-out, narrowly scoped, not a removal or redefinition of the existing
    constraint.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.3.0 → 1.4.0
Modified principles: none
Added sections: none
Removed sections: none
Updated sections:
  - Development Workflow — added a mandatory three-repo sequence for every feature: specs
    (this repo) MUST be written first, the `app` repo MUST then contain the actual implementation,
    and the `blog` repo MUST then contain a write-up of what was implemented, with the `blog` repo
    serving as a running, chronological record of everything shipped in the project. MINOR: new
    mandatory workflow rule, not previously stated anywhere in the constitution.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.2.0 → 1.3.0
Modified principles: none
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — added a bullet establishing the two-audience look-and-feel split
    (playful/game-like for the child-facing practice loop vs. calm/professional for
    parent/teacher-facing dashboards and account management), pointing to the new "Look & feel"
    section in `docs/product/vision.md` for the full intent. MINOR: new constraint, not previously
    stated anywhere in the specs or constitution.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

<!--
Sync Impact Report (previous amendment)
Version change: 1.1.0 → 1.2.0
Modified principles:
  - IV. Local-First Privacy — reverted the 1.1.0 storage-vs-compute clarification. Per ADR-0006
    (client-only architecture for V1, superseding ADR-0002/0003/0005), there is no backend in V1:
    both data storage AND computation (question generation, mastery calculation) happen on-device.
    The principle now states this plainly again, while explicitly not foreclosing a future
    server-side component if a genuine need arises later (that would require its own ADR and a
    future amendment, not a silent exception). Wording-level correction of a recent amendment,
    hence MINOR not MAJOR/PATCH — it changes what's required, not just clarifies phrasing.
Added sections: none
Removed sections: none
Updated sections:
  - Product Constraints — the "stateless C# backend API is part of V1" bullet (added in 1.1.0) is
    reverted; V1 requires no backend, no database, and no network dependency for the core loop.
Templates requiring updates:
  - .specify/templates/plan-template.md ⚠ pending manual review against these principles
  - .specify/templates/spec-template.md ⚠ pending manual review against these principles
  - .specify/templates/tasks-template.md ⚠ pending manual review against these principles
Follow-up TODOs: none.
-->

# Learn Core Skills Constitution

## Core Principles

### I. Exercise-First, Not Lesson-First
The primary interaction MUST be **Practice → Feedback → Adapt → Practice again → Mastery**.
The first version of any subject MUST NOT be built around lessons. Explanations or lessons MAY
be introduced later, but MUST NOT become a prerequisite gate that blocks a child from practicing.
Rationale: the core loop is the product; lesson content is a later enhancement layered on top of
a working practice loop, not a dependency of it.

### II. Mastery Over Completion
A competency's mastery percentage MUST reflect sustained, reliable performance. A single correct
streak or one-time quiz pass MUST NOT be sufficient to report high mastery. Reaching 100% on the
defined curriculum MUST mean demonstrated mastery of every defined competency, not merely having
attempted it. Any mastery formula shipped before the final algorithm is validated (e.g. a v1
placeholder) MUST be explicitly labeled as provisional in its spec. Rationale: per the product
vision, completing exercises is not the goal — verified, durable mastery is.

### III. Progressive, Non-Linear Difficulty
A competency positioned within the G1–G5 scale MUST expose multiple difficulty tiers spanning
that scale. A competency positioned at the baseline tier K (below Grade 1) MAY expose a single
difficulty level instead, since it represents an age band's expected skill set rather than a
graduated ramp. The user-facing progression — baseline tier K, the G1–G5 scale, and G6 as a
non-gating bridge tier — is an abstraction over the underlying competency/tier model, not a
separate system to keep in sync by hand. The system MUST NOT assume a child progresses through
tiers or competencies strictly linearly or one at a time; a child MAY work on multiple
competencies, at any tier, in parallel — including attempting G1+ content for a skill they are
ahead on while still building baseline skills elsewhere. Tier K MUST be treated as a recommended,
non-blocking starting point for a child's age band, never a hard prerequisite gate for Grade 1;
likewise G6 is a non-gating bridge beyond G5 and MUST NOT block or be required for any other tier. Rationale: children arrive with uneven skill profiles; forcing
strict linear progression would misrepresent real mastery and frustrate advanced or uneven
learners.

### IV. Local-First Privacy
Free-tier usage MUST work with both progress **storage** and the core practice loop's
**computation** happening on-device, without requiring a server-side account or a network
dependency for the core loop (per ADR-0006). Data collected MUST be minimized (optional alias,
country, age band only — no unnecessary personal data). Export, backup, and restore of a child's
progress MUST be supported. Cloud sync and other server-backed accounts MAY be offered as opt-in
additions layered on top, but MUST NEVER be a requirement to use the core product. Any
public-facing profile or future leaderboard MUST use aliases or generated identifiers, never a
child's real name. Rationale: minimizing personal data collected from children, and keeping both
storage and computation on-device, is both a GDPR-alignment strategy and a trust requirement for
the product. This does not permanently rule out a server-side component for some future feature
(e.g. cross-device teacher-mode aggregation) — but introducing one requires its own ADR and an
explicit amendment to this principle, not a silent exception.

One such component is allowed: the **optional community** (ADR-0010). It MUST be off by default, joined only by an
adult who agreed, and send nothing for a child who has not joined. It MUST store only a random player id, a
generated nickname, an optional chosen country, unlocked card ids and the day of joining; MUST delete them on
request; MUST never be needed to learn or collect; and MUST NOT open to the public before a legal review of
children's-data rules is recorded.

### V. Plugin Architecture for Exercises
Every exercise/game MUST be an independent plugin implementing one stable, shared contract.
Adding a new exercise MUST NOT require modifying the core engine, the mastery engine, or any other
plugin. Each plugin's difficulty levels MUST be expressed in terms of the competency's own tier
scale rather than an ad hoc scale invented by the plugin. Rationale: this is the only way the
exercise library can grow to cover an entire curriculum without the core system becoming
unmaintainable.

### VI. Determinism & Testability (NON-NEGOTIABLE)
Question generation, answer validation, and mastery calculations MUST be deterministic given their
inputs (e.g. a seed or explicit state) and MUST be heavily unit-tested. Visual/UX polish MAY be
non-deterministic (animations, layout, etc.); core scoring and mastery logic MUST NOT be. Rationale:
mastery percentages are a trust-critical signal shown to parents and children — they must be
reproducible and verifiable, not a black box.

### VII. Multilingual and Multi-Subject by Design
No user-facing string MUST be hardcoded into an identifier or baked directly into the data model.
The architecture MUST NOT be structurally limited to mathematics or to any single language, even
though mathematics is the only subject built first and the initial UI ships in one language.
Rationale: the long-term goal spans multiple subjects and languages; retrofitting i18n or
multi-subject support later is far more expensive than designing for it from the start.

### VIII. Free for Everyone
The whole product MUST be free. It MUST NOT show advertisements, contact advertising services, or offer paid
features. Donations MAY be accepted: a plain support link shown to adults only, never to a child, never gating
anything, and never claimed to be tax-deductible. Rationale: the product serves children; its mission is free,
accessible mastery without selling their attention.

### IX. Fast Delivery

A normal commit MUST be live within 5 minutes. To keep that true:

- **Fast pipeline**: the deploy path runs only what decides whether a change is safe to publish. A step that
  slows it down is moved after the deploy or to the daily run.
- **Local checks first**: lint and type check run in each repository's pre-push hook, not in the deploy path
  (pull requests from others still run them).
- **Tests before deploy**: core behaviour plus what changed since the last successful deploy. When shared
  code changed, one activity per type before the deploy and all of them after it.
- **Daily safety net**: all tests and coverage run daily; failures and coverage gaps are reported in the GitHub run
  (a failed run, or a warning for coverage) and fixed afterwards. They do not block a deploy.
- **Simple unit tests**: unit tests are fast and simple; slow end-to-end style tests are the exception.
- **Standalone activities**: an activity never imports from another activity (boundary check).

## Product Constraints

* Initial target platform is a responsive web app/PWA covering phone, tablet, and desktop — not
  native mobile apps.
* The product covers primary-school mathematics (tier K through G6) and early French and English
  (maternelle to grade 2, spec 099). Each subject is a sea published on its own, with its own competency
  list in `docs/product/`. Any further subject needs an amendment.
* No AI tutor/chatbot, free-form AI teaching, handwriting OCR, or automatic worksheet scanning in
  the first implementation — these are explicitly deferred future capabilities.
* No backend, API, or database is required for V1 (per ADR-0006) — competency model, plugin
  engine, mastery engine, and the exercise itself all run client-side as independent TypeScript
  packages within the React app. See `specs/006-accounts-privacy/spec.md` Decisions for the
  local-profile approach this enables; a persistence-backed feature (e.g. cloud sync)
  remains a later addition, not a V1 requirement.
* Child-facing UI (the practice loop) MUST use a playful, game-like visual language appropriate
  for tier K through G6 (non-gating bridge); parent/teacher-facing UI (dashboards, account/profile
  management, reports) MUST
  use a calm, professional visual language — see `docs/product/vision.md` ("Look & feel") for the
  full intent. Concrete design tokens remain a UI implementation detail, not fixed here.
* **Subjects without a sea (illustrative/reference only):** the parent area
  MAY render, read-only, content spanning every domain in `docs/product/PRIMARY-SKILLS-FRAMEWORK.md`,
  not only mathematics, in two forms:
  1. A purely illustrative "whole-child skill map" visualization (e.g. the radar/spider chart in
     the advancement report), where domains without a published sea are shown as explicit "not
     tracked yet" placeholders with no underlying skill text.
  2. A textual "what your child will learn" competency reference that displays the actual
     grade-by-grade (P/G1–G5) skill text from `docs/product/PRIMARY-SKILLS-FRAMEWORK.md` for every
     domain, sourced verbatim as static reference content.
  This exception is strictly limited to read-only display: for any domain without a published sea,
  it MUST be backed by no real mastery data, no mastery computation, no new competency/subject data
  model entries, and no exercises — form (2) may show the framework's own skill text and grade
  tags, but that text is presented as reference/context, never as this child's tracked progress. It
  MUST NOT be read as adding any subject to the product: only a subject named above gets tracked data.

## Development Workflow

* Each feature is specified under `specs/feature/<NNN>-<slug>/spec.md` before implementation begins, using
  the Spec Kit templates in `.specify/templates/`. The folder is created via
  `.specify/scripts/bash/create-new-feature.sh`.
* Once a feature is implemented (spec, app and blog done), its requirements MUST be merged into the
  matching `specs/domain/<domain>/spec.md` — a self-sufficient, reimplementation-grade description
  of what is built, with no plan or tasks — and the feature folder is deleted. Git history is the
  archive; there is no separate archive folder.
* All work happens directly on `main` in every repo. Feature or topic branches MUST NOT be created
  unless genuinely needed (e.g. a risky experiment that must stay off `main`), and then only with
  the owner's explicit agreement.
* A spec MUST NOT contradict this constitution. If a spec's requirements conflict with a
  principle above, the conflict MUST be resolved (either by amending the spec or, if the principle
  itself is wrong, by amending this constitution) before implementation starts — not silently
  overridden in code.
* Every feature MUST follow this three-repo sequence, in order:
  1. **`specs` repo (this repo)** — the spec MUST be written and, per the point above, made
     consistent with this constitution before any implementation begins.
  2. **`app` repo** — the actual implementation change for the feature MUST land here, matching
     the approved spec.
  3. **`blog` repo** — a write-up describing what was implemented for the feature MUST be added
     here once the `app` change is in place.
  Implementation MUST NOT begin before a spec exists, and a feature MUST NOT be considered
  complete until its blog write-up has been added. The `blog` repo functions as a running,
  chronological record of everything shipped in this project; skipping it leaves that record
  incomplete, which is treated the same as skipping a spec.
* Suggested build order and phase sequencing are tracked in `README.md` and
  `docs/product/vision.md` ("Development strategy"), not duplicated here.
* Automated implementation work (including `/speckit-implement` and any agent executing it) MUST
  NOT launch a dev server or drive the app through a browser/GUI automation tool (e.g. Playwright)
  as a validation step. Validation during implementation MUST rely on the automated suite — unit
  tests, coverage, typecheck, and lint (`app/scripts/validate.sh`, invoked via the
  `scripts/validate.ps1`) — never a manual or scripted GUI run-through. Manual/exploratory
  verification of the running app is the user's own responsibility, not an implementation task.
  Rationale: GUI-driving is slow, brittle, and burns tokens for a check the human can do directly
  and faster; the automated suite is the implementation-time contract, not a substitute for it.

## Governance

This constitution supersedes ad hoc implementation choices and prior informal practice. All specs
under `specs/` and all pull requests MUST be consistent with it; a reviewer who spots a
contradiction MUST raise it rather than let it merge silently.

Amendments follow semantic versioning:
* **MAJOR** — backward-incompatible principle removal or redefinition.
* **MINOR** — a new principle added, or materially expanded guidance on an existing one.
* **PATCH** — wording, clarification, or non-semantic refinement.

Amending this document requires updating the version and "Last Amended" date below, and recording
the change in a Sync Impact Report comment at the top of this file at amendment time (the report is
scratch material for human review and may be removed once reviewed).

**Version**: 1.14.0 | **Ratified**: 2026-09-13 | **Last Amended**: 2026-12-30
