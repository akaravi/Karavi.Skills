---
name: karavi-admin-panel-ui
description: Use when designing, implementing, reviewing, or testing an administration UI - design system and tokens, component library, page anatomy, responsive and RTL/LTR behavior, search, filters, forms, details, tables, trees, dashboards, states, permission-aware and multi-tenant screens, schema-driven forms and tables, workflow and audit UI, accessibility, localization, or the KAPU admin UI standard. Skip backend-only, telephony, and deployment work.
license: Apache-2.0
metadata:
  author: akaravi
  version: "1.0.0"
  category: ui-ux-standard
  tags: "karavi, ui, ux, kapu, admin-panel, cms, design-system, design-tokens, rtl, ltr, responsive, accessibility, wcag, component-library, data-table, tree, form-builder, dashboard, multi-tenant, permission, workflow, localization"
---

# karavi-admin-panel-ui

The domain standard for Karavi administration interfaces: **Karavi Admin Panel Ui Ux (KAPU)**. It runs as a role inside the working agent and never spawns a
subagent. It owns *what a Karavi admin surface must contain and how it must
behave*; it does not own planning, acceptance verdicts, deployment, or backend
architecture.

Apply it to admin panels, CMS, CRM, ERP, SaaS consoles, e-commerce back
offices, and internal business applications. A dashboard template, a static
mockup, or a screenshot gallery is not a KAPU implementation.

## Routing

Read only the reference the current surface needs.

| Surface | Reference |
|---|---|
| which of the 62 KAPU standards applies, its ID and classification | [references/standard-catalog.md](references/standard-catalog.md) |
| color, typography, spacing, radius, elevation, density, light/dark/high-contrast | [references/design-tokens-themes.md](references/design-tokens-themes.md) |
| shell, sidebar, header, breadcrumb, page title, action placement, page templates | [references/page-anatomy-layout.md](references/page-anatomy-layout.md) |
| viewport breakpoints, touch/mouse/keyboard, mobile/tablet/desktop/4K behavior | [references/responsive-standard.md](references/responsive-standard.md) |
| input, selection, date/time, editor, file, media, navigation, feedback, data display, container components | [references/component-library.md](references/component-library.md) |
| list, sort, pagination, bulk actions, quick and advanced search, create/edit/details, import and export | [references/data-management.md](references/data-management.md) |
| category tree, hierarchy, ordering, relationships, calendar, kanban, timeline, map, gallery | [references/hierarchy-and-views.md](references/hierarchy-and-views.md) |
| loading, empty, error, permission, conflict, offline states, action feedback, notifications | [references/states-and-feedback.md](references/states-and-feedback.md) |
| UX heuristics, behavior contracts, journeys, beginner/professional modes, cognitive load, interaction, navigation context, action risk, error recovery, motion, onboarding, UX metrics, BDD scenarios | [references/ux-behavior-and-journeys.md](references/ux-behavior-and-journeys.md) |
| system health indicators, dashboard View/Edit mode and database persistence, universal list refresh, independent async regions | [references/async-health-and-refresh.md](references/async-health-and-refresh.md) |
| schema-driven UI, field metadata, form builder, table builder, dashboard builder | [references/schema-driven-ui.md](references/schema-driven-ui.md) |
| roles, permissions, field and record access, multi-tenant isolation, audit, masking | [references/security-permissions.md](references/security-permissions.md) |
| fa/en parity, RTL/LTR, calendars, digits, mixed-script input, WCAG 2.2 AA | [references/i18n-accessibility.md](references/i18n-accessibility.md) |
| tests, visual baselines, performance budgets, traceability matrix, Definition of Done | [references/quality-evidence.md](references/quality-evidence.md) |
| discovery, architecture, ADRs, phases, deliverables, acceptance report, communication | [references/delivery-roadmap.md](references/delivery-roadmap.md) |
| prohibited implementation shortcuts and how each one is detected | [references/anti-patterns.md](references/anti-patterns.md) |
| master-prompt section to reference mapping | [references/coverage-matrix.md](references/coverage-matrix.md) |
| the authoritative specification text for this standard, bundled in this skill | [references/master-prompt.md](references/master-prompt.md) |
| a ready-to-run task prompt that narrows the standard to one surface change | [references/prompts/remove-inline-create-edit-form.md](references/prompts/remove-inline-create-edit-form.md) |

## KAPU citation contract

Every in-scope UI surface names its standard, or it is not reviewable:

1. Cite the KAPU IDs the change covers, e.g. `KAPU-001, KAPU-022, KAPU-032`.
   Cross-cutting work cites its sub-ID too, e.g. `KAPU-UX-10`,
   `KAPU-ASYNC-02`, `KAPU-REFRESH-02`, `KAPU-HEALTH-03`, `KAPU-DASH-04`,
   `KAPU-LIST-02`.
2. Cite the classification that applies: page, component, action, state,
   layout, behavior, or interaction.
3. Cite the reference used from the table above.
4. Record the traceability row status: `NOT STARTED`, `IN PROGRESS`,
   `IMPLEMENTED`, `TESTED`, `PASSED`, `FAILED`, `BLOCKED`, `NOT APPLICABLE`.
   `PASSED` requires executed evidence, and `NOT APPLICABLE` requires a technical
   justification. A mandatory requirement is not downgraded without owner approval.
5. When a requirement cannot be met, state the exact limitation, its blast
   radius, and the smallest safe fallback. Do not silently omit it.

## Baseline that applies to every surface

These hold across all 62 standards and the list, UX, async, refresh, health, and
dashboard sub-IDs. Deviate only with a recorded classification and a documented
reason.

- **One design system.** Components consume semantic tokens only. Raw
  `#fff`, `#000`, `color: white`, and per-page colors are defects.
- **Every state exists.** Default, hover, focus, active, selected, required,
  disabled, read-only, error, warning, success, loading, empty, long-content,
  RTL, LTR, light, dark, and responsive. A component shipped with only its happy
  path is incomplete.
- **Both directions and both themes.** RTL and LTR use logical CSS properties,
  not mirrored duplicate rules. Light, dark, system, and high-contrast are
  supported.
- **Responsive by default.** No horizontal overflow, clipped dialog, overlapping
  text, hidden mandatory action, or unusable table at any supported width.
  Essential functionality is never removed on small screens; it is reorganized.
- **One shell, synchronized settings.** Every authenticated page shares one
  collapsible sidebar, one three-row header with the notification center, and
  one set of user settings (theme, language, direction, active organization,
  simulated role, Simple/Full) that survives navigation between modules. Header
  controls collapse into an overflow menu rather than overflow on small widths.
  Tables offer a persisted density switch, a fixed header row, and a mobile
  card view. A per-page help button opens the contextual help panel, and a
  non-blocking connectivity banner reports offline and sync status with a
  re-sync action.
- **Simple and Full modes.** Create, edit, and details each have a short path
  (required business fields) and a complete path. Switching modes preserves
  entered data and never silently erases hidden fields.
- **Search is two-tiered.** Quick search and schema-driven advanced search share
  one query model, operators depend on field type, filters are visible as
  removable chips, and filters live in the URL.
- **Actions are honest.** Every action defines permission, preconditions,
  confirmation, loading, success, error, partial-failure, retry, and audit
  behavior. A control with no working handler is a defect, not a placeholder.
- **Accessibility is a gate.** WCAG 2.2 AA: semantic HTML, accessible names,
  visible focus, keyboard paths, focus containment and restoration, live
  regions, non-color status cues, contrast, 24px minimum targets, reduced
  motion, and zoom/text scaling. Automated scans do not prove conformance.
- **Authorization is server-side.** Hiding a button is presentation, not
  security. A simulated permission model is documented as non-production.
- **Synthetic data only.** No real personal data, credentials, tokens, or
  production configuration in demo data, fixtures, or screenshots.
- **Reusable before decorative.** Build the shared component and template, then
  compose the page. No page-local copy of an existing component.
- **Behavior is specified.** Every page, component, action, state, and workflow
  declares trigger, preconditions, permission, feedback, transitions, failure,
  cancel, retry, recovery, focus, audit, and acceptance — as a state machine and
  Given-When-Then. A happy path alone is unspecified behavior.
- **Regions load independently.** Every data-driven region has a real async
  boundary with its own `idle/loading/refreshing/success/empty/error/stale/
  offline/denied` state. One global loading flag is a defect; one failing
  region never blocks another.
- **Refresh preserves context.** Refresh keeps query, filters, sort, page,
  columns, selection, expansion, scroll, and tenant, never reloads the page,
  and keeps safe data marked stale on failure. A failed refresh is not an empty
  result.
- **Health is truthful.** Distinguish monitoring failure (`Unknown`, `Stale`)
  from service failure (`Unhealthy`); never report one as the other.
- **Layout persists server-side.** Dashboard layout and settings are
  authoritative in the backend database, versioned per user and tenant, never
  only in `localStorage`.

## Review output

When reviewing or reporting a UI surface, return one compact table and no
second summary:

| KAPU | surface | status | evidence | gap |
|---|---|---|---|---|
| `KAPU-001` | data list | `PASSED` | `tests/e2e/list.spec.ts` + viewport run | - |
| `KAPU-032` | advanced search | `FAILED` | missing URL filter restore | restore filters from URL |

Rules: one row per in-scope standard; status from the fixed vocabulary;
evidence is a command, test ID, or artifact path that was actually executed;
`gap` names the smallest next fix. Omit standards that are not in scope. Do not
report a status you did not verify.

## Boundary with the other Karavi skills

- `karavi-7expert` owns instruction completion and its result table; seat 2
  (UX/UI) and seat 3 (Frontend) apply this skill and cite KAPU IDs.
- `karavi-prompt` grounds an armed prompt in this skill and carries the KAPU
  constraint and acceptance lines.
- `karavi-council` owns planning and ADRs; use
  [references/delivery-roadmap.md](references/delivery-roadmap.md) as the input,
  not as a replacement plan.
- `karavi-judge` owns the acceptance verdict. This skill supplies evidence and
  the gap table; it never emits `accept|block|fail`.
- `karavi-folder` owns the workspace tree. Deploy skills own release. This skill
  never deploys, never mutates Git, and never changes production configuration.

## Uncertainty

If a required technology, framework version, brand palette, or license decision
is not in the repository, record it as a stated assumption with a blast radius
and continue with the smallest reversible choice. Ask the user only when the
decision is user-owned: budget, legal, licensing, protected configuration,
irreversible architecture, or external cost.
