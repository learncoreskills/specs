# Org roster

Owner: chief-of-staff. Last reviewed: 2026-10-10 (retirement proposal executed). Source of truth for who exists, what they do, who they report to. Files: under `.claude/agents/staff/`, folder tree mirrors reporting lines (see File tree).

## Roster

| Agent | Role | Model | Tools | Trigger | Reports to | Status | Reviewed |
|---|---|---|---|---|---|---|---|
| ceo | Direction, priorities, org needs | sonnet | Bash,R,W,E,G,Gl,WebSearch,WebFetch | Owner / on-demand | Owner | active | 2026-10-10 |
| chief-of-staff | Roster, agent files, CLAUDE.md tables | sonnet | Bash,R,W,E,G,Gl | CEO; on agent change; monthly | ceo | active | 2026-10-10 |
| project-manager | Drives BACKLOG and feature tasks, weekly ship check (ex ship-review) | sonnet | Agent,Bash,R,W,E,G,Gl | On-demand (CEO/owner) | ceo | active | 2026-10-10 |
| syllabus-research | Owns competency reference; turns gaps into specs (new crawls paused) | sonnet | Bash,R,W,E,G,Gl,Skill,Web* | Daily (paused) | ceo | paused | 2026-10-10 |
| activity-designer | Activity format and progression brief | sonnet | R,G,Gl | On-demand | project-manager | active | 2026-10-10 |
| ux-expert | Kid/accessibility review | haiku | R,G,Gl | On-demand | project-manager | active | 2026-10-10 |
| activity-qa | QA per activity: built properly + child-friendly (PASS/IMPROVE/REBUILD), asks for designer and dev | sonnet | R,G,Gl,Bash | activity-sweep (round 1) | project-manager | active | 2026-10-11 |
| competency-coverage-auditor | Coverage of one activity vs reference rows; grade-fit verdicts (ex syllabus-expert) | haiku | R,G,Gl | activity-sweep, topic-level-workflow | project-manager | active | 2026-10-10 |
| speckit-pipeline | Drives a feature specify to implement | haiku | Agent,Bash,R,G,Gl | On-demand main-session agent | project-manager | active | 2026-10-10 |
| speckit-phase-implementer | Single spec-kit worker: phase, step, ticket modes (ex speckit-step, activity-implementer) | sonnet | Bash,R,W,E,G,Gl,Skill | By speckit-pipeline | speckit-pipeline | active | 2026-10-10 |
| architect | Module boundary / constitution drift | sonnet | Bash,R,W,E,G,Gl | Daily/on-demand | ceo | active | 2026-10-10 |
| spec-consolidator | Merge done specs into feature docs | sonnet | Bash,R,W,E,G,Gl | On-demand (plan, then apply) | project-manager | active | 2026-10-10 |
| growth-seo | SEO surface and traffic tickets | sonnet | R,W,E,G,Gl,Bash,Web* | Weekly | ceo | active | 2026-10-10 |
| compliance-analyst | AdSense/COPPA/GDPR checks, owner decisions | sonnet | R,W,E,G,Gl,Bash,Web* | Before ad/data changes; monthly | ceo | active | 2026-10-10 |
| article-reviewer | Pre-review parent articles for 058 | sonnet | R,W,G,Gl,Bash | Before AdSense resubmission | compliance-analyst | active | 2026-10-10 |
| site-health-monitor | Checks deployed site | haiku | R,W,G,Gl,Bash,WebFetch | After deploy; weekly | ceo | active | 2026-10-10 |
| local-site-operator | Builds and serves the whole site locally, runs the SEO/AdSense readiness check | haiku | Bash,R | On request (/local-site) | chief-of-staff | active | 2026-10-21 |

## File tree (Path = `.claude/agents/staff/` + below)

```
staff/
 ├─ ceo.md
 ├─ chief-of-staff.md
 ├─ architect.md
 ├─ syllabus-research.md
 ├─ growth-seo.md
 ├─ site-health-monitor.md
 ├─ local-site-operator.md
 ├─ project-manager/
 │    ├─ project-manager.md
 │    ├─ spec-consolidator.md
 │    ├─ competency-coverage-auditor.md
 │    ├─ ux-expert.md
 │    ├─ activity-designer.md
 │    ├─ activity-qa.md
 │    └─ speckit-pipeline/
 │         ├─ speckit-pipeline.md
 │         └─ speckit-phase-implementer.md
 └─ compliance-analyst/
      ├─ compliance-analyst.md
      └─ article-reviewer.md
```

## Org chart

```
Owner
 └─ ceo
     ├─ chief-of-staff, architect
     ├─ project-manager (backlog, tasks, weekly ship check)
     │    ├─ speckit-pipeline -> speckit-phase-implementer (phase / step / ticket modes)
     │    ├─ spec-consolidator
     │    └─ sweep team: competency-coverage-auditor (also grade-fit), ux-expert, activity-designer
     ├─ syllabus-research (paused)
     └─ Growth: growth-seo, site-health-monitor, compliance-analyst (-> article-reviewer)
```

Handoffs (not reporting lines): syllabus-research -> speckit-phase-implementer ticket mode (tickets); coverage auditor -> ux-expert + activity-designer (sweep); site-health-monitor / growth-seo -> BACKLOG rows; compliance-analyst -> article-reviewer -> owner sign-off. Commit gating is `scripts/validate.ps1`, not an agent.

## Notes
- All 15 agent files live under `.claude/agents/staff/`, nested by reporting line; every file pins `model:` and name matches filename.
- syllabus-research stays paused (owner), kept by owner decision at approval time.
- Wrapper skills ship-review, activity-implementer, syllabus-research, architect deleted 2026-10-10 (see Skills); spawn those agents directly.

## Change log
- 2026-10-11: activity-qa added (reports to project-manager, sweep team, round 1) at owner request. Roster row and activity-sweep skill updated by the owner's session; chief-of-staff to confirm.
- 2026-10-10: first roster created; chief-of-staff added (reports to ceo). CLAUDE.md tables updated.
- 2026-10-10: retirement proposal executed with owner approval (one change: syllabus-research kept, paused). Retired: activity-auditor (unattended batch auditor, 250 briefs already exist), validate-and-commit (replaced by scripts/validate.ps1). Merged: ship-review -> project-manager (weekly ship check); activity-implementer and speckit-step -> speckit-phase-implementer (ticket and step modes); syllabus-expert -> competency-coverage-auditor (grade-fit mode). All surviving agents moved to `.claude/agents/staff/`. Skills, CLAUDE.md. 21 agents to 15.

- 2026-10-10: agent files nested under `staff/` to mirror reporting lines (git mv): `project-manager/` (with `speckit-pipeline/` subfolder) and `compliance-analyst/` folders; skills, CLAUDE.md repointed.

## Skills (non-speckit; `.claude/skills/`, speckit-* untouched)

| Skill | Owning role | Notes |
|---|---|---|
| activity-sweep | project-manager (sweep team: competency-coverage-auditor, ux-expert, activity-designer) | resumable per-activity audit; `spec` mode writes the spec; absorbs activity-review |
| topic-level-workflow | project-manager | one level+topic review -> one spec (used for 064-069) |
| plan-feature | project-manager (speckit-pipeline) | specify -> clarify -> plan -> tasks in one pass |
| implement-feature-group | speckit-pipeline / speckit-phase-implementer | one task group per chat |
| docs-blog | project-manager | spec -> blog write-up completion step |
| ship-and-ci | project-manager (run by owner) | ship.ps1 + ci-status.ps1, Sonnet fix agent |

Deleted 2026-10-10: validate-before-commit (thin wrapper of scripts/validate.ps1), ship-review, activity-implementer, syllabus-research, architect (thin spawners; spawn the agents directly), activity-review (superseded by activity-sweep with a pluginId).
