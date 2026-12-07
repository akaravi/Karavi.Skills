# Quality and evidence

## Traceability matrix

One machine-readable and one human-readable matrix. Columns: requirement ID,
description, priority, modules, implementation status, source files, docs
files, demo URL, test IDs, test result, responsive coverage, accessibility
coverage, RTL coverage, LTR coverage, security coverage, known limitations,
acceptance status.

Statuses: `NOT STARTED`, `IN PROGRESS`, `IMPLEMENTED`, `TESTED`, `PASSED`,
`FAILED`, `BLOCKED`, `NOT APPLICABLE`.

`PASSED` requires executed evidence. `NOT APPLICABLE` requires a technical
justification. Coverage percentages are computed from the matrix, never
estimated. A requirement cannot be downgraded without owner approval.

## Test layers

unit, component, integration, API contract, end-to-end, acceptance, responsive,
RTL, LTR, theme, accessibility, visual regression, performance,
security-oriented, permission, tenant isolation, offline, PWA, real-time,
import, export, workflow, concurrency.

Every standard has an acceptance test or a documented manual verification
procedure. Risk-based combination is allowed; missing mandatory coverage is
not.

Test the supported versions of Chromium, Chrome, Edge, Firefox, WebKit, and
document any unavailable browser rather than claiming it passed.

## Visual regression

Baselines for core components, page templates, forms, lists, details, trees,
dashboards, dialogs, drawers, and system states, across mobile/tablet/desktop,
RTL/LTR, light/dark, and the three densities, with deterministic data,
controlled animation, frozen timestamps, and seeded randomness. An unexplained
diff is investigated, never auto-approved.

## Performance

Optimize initial and route loading, component rendering, large tables and
trees, search, filtering, sorting, pagination, charts, images, requests, memory,
and offline storage with lazy loading, code splitting, virtualization,
debouncing, request cancellation, caching, memoization, efficient rendering,
image optimization, and batching.

Budgets: LCP ≤ 2.5s, INP ≤ 200ms, CLS ≤ 0.1. Record hardware, browser, network
profile, dataset size, and methodology. Large datasets are tested without
rendering all records. Local laboratory results are not production field data.

## Documentation per standard

Include: ID, name, purpose, scope, applicable entities, functional and
non-functional requirements, page anatomy, component structure, layout rules,
simple and full mode, responsive/mobile/tablet/desktop behavior, RTL/LTR,
theme, accessibility, security, permissions, validation, API contracts,
loading/empty/error/success/offline behavior, keyboard and touch interaction,
edge cases, user workflow, mermaid flowcharts, architecture diagrams, demo
data, usage and source examples, anti-patterns, acceptance criteria, test
scenarios, known limitations.

The test is portability: another agent must be able to implement the same
behavior from the document alone.

## UX and async evidence

Sections 58–92 add behavior-level evidence that the matrix must carry:

- a behavior contract per interaction, with Given-When-Then acceptance
- journey coverage for the 62 standards and enterprise features
- the BDD scenarios in [ux-behavior-and-journeys.md](ux-behavior-and-journeys.md):
  context restore, mode preservation, failed-save retention, offline draft,
  unauthorized API rejection, visible bulk scope, mobile essential actions,
  keyboard-only completion, tenant isolation, session recovery
- async-region isolation, refresh context preservation, stale-on-failure, and
  `Refresh all` partial-failure evidence
- health-state evidence for healthy, degraded, unhealthy, stale, and
  monitoring-failure distinction
- dashboard persistence evidence across a second browser, user, tenant, and
  breakpoint, plus unauthorized-widget rejection
- shell evidence: one sidebar and header across modules, a truthful unread
  counter, settings that survive navigation without dropping input, header
  collapse without horizontal scroll at 320–820px, table density/sticky
  header/card preservation, the page help panel, and connectivity-banner
  re-sync

UX metrics are reported separately from test results: automated, heuristic,
simulated, real participant, and production evidence are labeled as such.

## Definition of Done

implemented, functional, integrated, reusable, responsive, RTL and LTR, required
themes, applicable states, permission-respecting, accessible, demo data,
documentation, source examples, acceptance criteria, test coverage, tests
executed, known limitations recorded, traceability updated.

A static UI is not a feature. A non-functional control is a defect. An unexecuted
test is not a verified requirement.

## Reporting rules

Report only executed checks with their command or artifact. Name the skipped
and unavailable ones. Counts for the final report come from the matrix and the
test runner. Never claim 100% completion unless every mandatory requirement has
verified evidence.
