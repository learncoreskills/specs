# Spec 100: Ready for traffic

**Goal**: a visitor arriving from a search or a shared link sees what they clicked and can play at once.
Source: site review of 2026-12-31 (education + acquisition).

## Requirements

- **FR-001 Guest play**: every subject, grade, topic, skill, activity, map and island address opens without a
  child profile. Replaces the redirect of 022 FR-008 and the "nobody is playing" screen.
- **FR-002** Guest progress stays on the device under one guest id and moves to the first profile created.
- **FR-003** No home page promise of a future paid feature (constitution VIII).
- **FR-004** Sitemap lists no page without content; subjects with no activities are not indexed or advertised
  as available.
- **FR-005** Skill and activity pages are prerendered with: what the child learns, ages, an example, a tip for
  parents, links to the games (en + fr).
- **FR-006** Sitemap includes activity pages, printable sheets and maths tips; canonical URLs equal the served
  address; every page with a translation has en, fr and x-default hreflang.
- **FR-007** Age range shown next to each grade name.
- **FR-008** Public, printable worksheet pages, each linking to its game.
- **FR-009** A "Use it in class" page for teachers.
- **FR-010** A social preview image per page family.
- **FR-011** Optional short placement game suggests a starting grade.
- **FR-012** A skill is "mastered" only after a correct recheck on a later day.
- **FR-013** One "play this next" suggestion.
- **FR-014** Every pre-reading activity (K and below) can read its instruction aloud.
- **FR-015** Parent articles are listed apart from project news.

## Owner actions (not code)

- Create the Cloudflare Web Analytics site and give its token (public) for `siteConfig.analyticsToken`.
- Register the domain in Google Search Console and Bing Webmaster Tools; submit the sitemap.
- Share with teacher groups and resource directories once phases 1 to 4 are live.

## Decisions (phase 2)

- A skill page with a playable game is indexed whatever its length; this replaces the 300-word rule of 058 FR-020
  for those pages (there are no ads left for the rule to serve). Activity pages stay out of the index.
- The site shows no advertising anywhere (constitution VIII).
- Seas other than mathematics are marked "Preview" on the main page and on their map until they have enough games (2026-12-31). Mention it in the T014 blog post.
