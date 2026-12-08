# Coverage matrix

Maps every section of the bundled KAPU specification
([master-prompt.md](master-prompt.md), sections 00–92) to the reference that
owns it. Use it to prove that no mandated area was dropped.

The specification is bundled inside this skill, so the install is
self-contained and needs no external file. Every section it defines is also
carried by the references below; when the specification changes, replace
`master-prompt.md` and update this matrix in the same change.

A retired long-form variant of the standard stopped at section 57 and predates
the UX/async sections; the bundled specification is the single source of record.

| Prompt section | Subject | Owner file |
|---|---|---|
| Master execution contract | mission, mandatory Karavi skills, authorization boundaries | SKILL.md |
| 00–05 | discovery, architecture, 62-item catalog | delivery-roadmap, standard-catalog |
| 06 | universal page anatomy | page-anatomy-layout |
| 06.1 | standardized 3-row shell, unified sidebar, sidebar breakpoints, auth isolation | page-anatomy-layout, responsive-standard, security-permissions |
| 07 | responsive standard | responsive-standard |
| 08 | design tokens | design-tokens-themes |
| 09 | search and filters | data-management |
| 10 | create and edit | data-management |
| 11 | details | data-management |
| 12 | lists | data-management |
| 12.1 | sorting and pagination controls | data-management |
| 12.2 | mobile infinite scroll pagination | data-management, responsive-standard |
| 13 | trees and hierarchy | hierarchy-and-views |
| 14 | component library | component-library |
| 15 | states | states-and-feedback |
| 16 | localization | i18n-accessibility |
| 17 | accessibility | i18n-accessibility |
| 18–19 | security and tenants | security-permissions |
| 20–23 | schema engine and builders | schema-driven-ui |
| 24–25 | workflow and audit | schema-driven-ui, security-permissions |
| 26–28 | actions, import/export, feedback | states-and-feedback, data-management |
| 29–30 | command palette and personalization | page-anatomy-layout, states-and-feedback |
| 31–33 | mock API and data | delivery-roadmap |
| 34–36 | PWA, offline, realtime | states-and-feedback, delivery-roadmap |
| 37–43 | showcase and developer tools | delivery-roadmap, component-library, states-and-feedback |
| 44–47 | performance, testing, UX edge cases | quality-evidence, states-and-feedback |
| 48–57 | documentation, execution, acceptance | delivery-roadmap, quality-evidence |
| 58 | universal UX | ux-behavior-and-journeys |
| 59–60 | behavior contracts and journeys | ux-behavior-and-journeys |
| 61–62 | beginner/professional and cognitive UX | ux-behavior-and-journeys |
| 63–65 | interaction, navigation, actions | ux-behavior-and-journeys |
| 66–68 | risk, feedback, recovery | ux-behavior-and-journeys |
| 69–73 | forms, search, lists, trees UX | ux-behavior-and-journeys |
| 74–76 | motion, onboarding, UX measurement | ux-behavior-and-journeys |
| 77–82 | UX showcase, tests, acceptance | ux-behavior-and-journeys, quality-evidence |
| 83 | global system health indicators | async-health-and-refresh |
| 84 | dashboard edit mode and database persistence | async-health-and-refresh, schema-driven-ui |
| 85 | universal list refresh | async-health-and-refresh, data-management |
| 86 | independent asynchronous regions | async-health-and-refresh, states-and-feedback |
| 87–91 | refresh UX, demos, tests, enforcement | async-health-and-refresh, quality-evidence |
| 92 | unified shell, header, notifications, settings sync, table density, help, connectivity banner | page-anatomy-layout, responsive-standard, data-management, states-and-feedback, design-tokens-themes, async-health-and-refresh, ux-behavior-and-journeys |
| Architecture and flowcharts | shell, CRUD, search, hierarchy, dashboard, health, async, permission, offline, delivery flows | all references; each flow is restated where it applies, and the bundled specification is the source of record |

## Sub-ID coverage

The 62 numbered standards keep their IDs. Sections 06.1, 12.1–12.2, and 58–92 are
traced through the
stable sub-ID groups in
[standard-catalog.md](standard-catalog.md#cross-cutting-sub-ids): `KAPU-UX-*`,
`KAPU-HEALTH-*`, `KAPU-DASH-*`, `KAPU-REFRESH-*`, `KAPU-ASYNC-*`, `KAPU-SHELL-*`,
and `KAPU-LIST-*`.

## Related global rule identifiers

This skill is the procedure owner for UI work already governed by these Karavi
global rules. Cite them alongside KAPU when they apply:

- `theme-aware-ui-all-platforms` — semantic tokens, every theme, every state.
- `i18n-base-locale-fa` — no hardcoded strings, fa/en parity, placeholders.
- `latin-only-input-ltr` — LTR technical inputs and bidi isolation.
- `list-page-features-universal` — pagination, sort, export, quick and
  advanced search, page size.
- `action-button-feedback-universal` — idle/loading/success/error/cancel/retry.
- `offline-mobile-degraded-ux` — offline, retry, queue, stale cache, conflict.
- `browser-check` — in-scope browser pass, no remote transfer without Deploy.
- `no-external-runtime-cdn`, `csp-cors-web-security-headers`,
  `seo-public-pages` — where a surface is public or loads assets.

## Maintenance

When the master prompt changes, update the affected reference and this matrix in
the same change. A section that maps to no file is a gap and is treated as
`NOT STARTED`, not as satisfied.
