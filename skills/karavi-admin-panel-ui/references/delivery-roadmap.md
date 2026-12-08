# Delivery roadmap

## Phase 0 — Discovery

Workspace inspection, existing frameworks and design system, reusable
components, package manager and build tools, test infrastructure, repository
conventions, available Karavi skills, security constraints, execution limits.

Then produce: requirements specification, architecture proposal, technology
comparison, ADRs, roadmap, dependency and license inventory, risk assessment,
acceptance criteria, traceability matrix.

Technology is selected on maintainability, performance, accessibility, RTL,
responsive capability, component architecture, test support, extensibility,
license, long-term support, security, developer experience, and integration —
not familiarity. The standard documentation stays framework-independent; the
reference implementation may choose one framework, and cross-framework mapping
is documented without claiming every adapter is implemented.

## Phase 1 — Foundation

Design tokens, themes, layout system, responsive system, localization,
navigation, accessibility foundation.

## Phase 2 — Component library

Basic, advanced, documented components and the playground.

## Phase 3 — Core data management

List, quick and advanced search, filters, create, edit, details, delete,
restore, bulk operations.

## Phase 4 — Hierarchy and presentation

Category tree, relationships, ordering, calendar, kanban, timeline, map,
gallery.

## Phase 5 — Schema-driven UI

Schema engine, form builder, table builder, dashboard builder.

## Phase 6 — Enterprise

Permissions, multi-tenancy, workflow, audit, versioning, reporting.

## Phase 7 — Advanced application

PWA, offline, real-time, command palette, personalization, developer tools.

## Phase 8 — Showcase and demo

Mock API, persistent demo data, interactive demonstrations, simulators, source
previews.

## Phase 9 — Quality assurance

Automated, responsive, accessibility, security, visual regression, performance,
and acceptance tests.

## Phase 10 — Final documentation

Complete docs, implementation reports, traceability matrix, known limitations,
final acceptance review.

At the end of each phase: run applicable tests; review architecture, code
quality, accessibility, security, responsiveness; update docs and traceability;
record blockers; fix identified defects.

A plan is not a delivery. Do not stop after planning when the owner authorized
implementation.

Quality gate loop: discovery and ADR → implement phase → unit, integration, E2E,
and UX checks → responsive, RTL, accessibility, security, and performance →
acceptance evidence complete? if no, fix or document the blocker and return to
the phase → update traceability and docs → every mandatory phase verified? if
no, return to the phase → final expert review and delivery.

## Deliverables

Runnable source, framework-independent standard docs, token library, component
library, page templates, interactive showcase, schema-driven engine, form,
table, and dashboard builders, functional mock API with OpenAPI, persistent demo
data, demo generator, multi-tenant demo, permission demo, workflow designer,
audit trail, version history, playground, source preview, API inspector,
responsive/permission/state simulators, PWA, offline demo, real-time demo, test
suite, visual baselines, accessibility/performance/security reports,
traceability matrix, install/build/run/integration instructions, architecture
diagrams, known limitations, final implementation and acceptance reports.

## Mock API and demo data

Mock API: GET/POST/PUT/PATCH/DELETE, CRUD, pagination, search, advanced
filtering, sorting, bulk, import, export, upload, relationships, hierarchy,
permissions, tenant isolation, workflow, audit, versioning, concurrency,
validation, idempotency. Simulate 200/201/204/400/401/403/404/409/413/422/429/
500/502/503/504 and configurable latency, failures, timeouts, offline, slow,
partial, expired session, permission failure, concurrent modification. Provide
OpenAPI docs and an abstraction that can later bind a real backend.

Persistent demo storage that survives refresh and restart: seed, reset demo
data, reset per entity, data versioning and migration, export and import,
reproducible random seed, a visible reset control with confirmation. Dashboard
layout and settings are authoritative in the backend database, versioned per
user and tenant; `localStorage` holds only small, non-sensitive preferences.

Two-context check: change a dashboard layout, then open the same account in a
second browser and confirm the layout is restored from the database. Change
tenant or user and confirm layout, data, and caches are isolated.

Synthetic data only: at least 3 tenants, 30 users, 8 roles, 50 categories,
1,000 products, 500 customers, 1,000 orders, 100 articles, 100 tasks, 100
tickets, 100 events, 10,000 audit records, plus Persian, English, mixed,
short, long, Unicode, missing-optional, multi-status, multi-relationship,
multi-attachment, deep-hierarchy, and multi-tenant variants. No real personal
data; no unreliable external image URLs. Optional stress sets at 10k, 100k, and
1M records generated on demand.

## Delivery sequence

1. Inspect Git state and technology first; never change anything outside the
   authorized path.
2. Create README, AGENTS, ADRs, and the requirements matrix first; turn every
   clause of the prompt into a traceable ID. The 62 standards keep their IDs;
   list/UX/async work uses the sub-ID groups.
3. Implement incrementally; every phase runs and tests. Record the real install,
   run, seed, reset, build, and test commands in README — never a hypothetical
   command.
4. Exercise list, form, details, and tree on mobile and desktop with demo data
   first. Then change the dashboard and open the same account in a second
   browser; layout must come from the database.
5. In the state simulator, break one widget and confirm the rest stay
   functional. In the permission simulator, switch role and tenant and confirm
   no leakage. In the API inspector, inspect a real demo request and response.
6. For a real project, reuse tokens, components, API contracts, and behavior
   patterns; replace the mock API with the real backend. Authorization and data
   isolation must be enforced on the real server too.
7. The final report shows executed test evidence, blocked items, limitations,
   and real coverage percentages. Owner approval does not replace a test.

## Final acceptance report

Total, implemented, tested, passed, failed, blocked, and not-applicable
requirements; implementation and acceptance coverage; counts of pages,
components, templates, demo entities and records, tests and their results;
responsive, RTL, LTR, accessibility, security, and performance results; known
defects; technical debt; unresolved architecture decisions; environment
limitations; recommended next steps; reproducible commands and evidence.

## Communication

Talk to the owner in Persian; keep code, comments, identifiers, file names, API
contracts, ADRs, technical docs, and test identifiers in English. Ask for
approval only for user-owned decisions: unrelated project changes, protected
configuration, out-of-scope dependency installation, destructive operations
outside demo data, irreversible architecture changes, license selection,
external deployment, external cost.
