# Component library

Reusable, documented, interactive components. Every component is built once,
from tokens, and used everywhere. A page-local duplicate is a defect.

## Inventory

**Basic inputs** — text, number, password, email, phone, URL, currency,
percentage, masked, OTP, textarea, search.

**Selection** — select, multi-select, autocomplete, async autocomplete, tree
select, checkbox, checkbox group, radio, radio group, switch, slider, range
slider, transfer list, tag input, rating, icon picker, color picker.

**Date and time** — date picker, date range, time picker, date-time picker,
calendar, Persian calendar, Gregorian calendar.

**Advanced editors** — rich text, markdown, code, JSON, key-value, dynamic
fields, repeater, signature pad, schema editor.

**File and media** — file upload, multi-file upload, image upload, gallery
upload, video upload, audio upload, file preview, image preview, media picker,
file manager, upload progress, image cropper.

**Location** — location picker, address input, map picker, coordinate input.

**Navigation** — sidebar, header, footer, breadcrumb, tabs, accordion,
pagination, stepper, dropdown menu, context menu, command palette.

**Feedback** — alert, toast, snackbar, tooltip, popover, badge, progress bar,
spinner, skeleton, empty state, error state, confirmation dialog.

**Data display** — data table, data grid, data card, data list, tree, timeline,
calendar view, kanban board, gallery, statistics card, chart, key-value
display, description list, avatar, status indicator, activity feed, audit
viewer, version diff viewer.

**Async and resilience** — async region wrapper (`KapuAsyncRegion`,
`KapuAsyncState`, `KapuAsyncErrorBoundary`, `KapuDataFreshness`), refresh
control (`KapuRefreshButton`, `KapuRefreshAllButton`), system health bar and
indicator (`KapuSystemHealthBar`, `KapuHealthIndicator`, `KapuHealthTooltip`,
`KapuHealthMonitorService`), dashboard (`KapuDashboard`,
`KapuDashboardEditMode`, `KapuDashboardWidget`, `KapuWidgetCatalog`,
`KapuDashboardLayoutService`, `KapuDashboardPreferenceService`), request
coordination (`KapuRequestCoordinator`, `KapuQueryInvalidationService`),
stale-data banner, partial-failure summary.

**Containers** — modal, drawer, panel, card, split panel, resizable panel,
responsive grid, stack, toolbar, form section.

## Required states per component

Default, hover, focus, active, selected, required, optional, disabled,
read-only, error, warning, success, loading, empty, initial value, long content,
RTL, LTR, light theme, dark theme, responsive variants, plus documented
keyboard interaction and screen-reader behavior.

A component that cannot meaningfully have a state documents why rather than
rendering a fake one.

## Required documentation per component

- properties with types, defaults, and constraints
- events with payload shape and ordering guarantees
- methods or imperative API, when it exposes one
- slots or composition points
- default values
- validation rules, including cross-field and async
- accessibility behavior: role, accessible name, keyboard map, announcements
- usage examples: minimal and complete
- anti-patterns with the failure each one causes
- integration example against the project's API contract
- source code example that renders the real component

Documentation that drifts from the implementation is a defect. Code previews
are generated from or verified against the actual component.

## Technical input rules

Every technical input (email, URL, domain, IP, phone, UUID, JSON, username,
slug, OTP, token, path, regex, SQL, command) is LTR with bidi isolation,
correct cursor behavior, strict format validation, and an LTR hint. Password
fields never log, echo, or persist to a local draft.

## Composition rules

- One component owns one interaction concern; a page composes, it does not
  re-implement.
- Bitmaps and icons come from local, licensed assets; no runtime CDN dependency.
- Loading, empty, and error rendering belongs to the component's contract so
  every consumer gets them for free.
- A component with an unreachable focus state, a missing accessible name, or a
  mouse-only path does not ship.

## Playground requirement

Each component is reachable in the playground where properties, size, color,
theme, direction, state, validation, disabled, read-only, required, default
value, data source, responsive width, and density can be changed, with live
preview, current configuration, schema, source, events, and accessibility info
shown together, and the configuration copyable.
