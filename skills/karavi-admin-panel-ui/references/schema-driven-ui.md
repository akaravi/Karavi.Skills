# Schema-driven UI and builders

## Engine

A metadata-driven engine generates forms, details views, data lists, tables,
search fields, advanced-search conditions, filters, validation rules, field
groups, field visibility, permissions, and defaults from schemas.

Schema kinds: entity, field, form, table, search, filter, details, validation,
permission, layout, workflow, dashboard.

## Field metadata

identifier, data type, label, description, placeholder, default, required,
read-only, disabled, visible, searchable, filterable, sortable, exportable,
sensitive, simple-mode visibility, full-mode visibility, display order, group,
validation, dependencies, conditional rules, permission requirement,
localization, data source, formatting.

## Rules

1. Schemas are versioned and validated against a declared schema version.
2. A schema never executes arbitrary untrusted code. Expressions are evaluated
   by a bounded, auditable evaluator over a whitelisted operation set.
3. Unknown field types, forward references, dependency cycles, and invalid
   operators fail validation with a precise message, not a silent ignore.
4. Rendered output uses the shared component library and semantic tokens.
5. Permissions inside a schema are presentation hints only; enforcement is
   server-side.
6. Simple and Full mode selection lives in schema metadata, so the two modes
   cannot drift apart.
7. Provide examples in JSON and YAML.

## Form builder

Drag-and-drop field placement plus keyboard-based arrangement, reordering,
groups, tabs, sections, multi-step forms, responsive columns, field config,
validation config, conditional visibility and requiredness, dependencies,
permission config, simple/full config, live preview, schema preview, schema
import and export, save, duplicate, versioning, and restore of a previous
version. Generated forms use the shared library only.

## Table builder

Add, remove, reorder, resize, pin columns; column data types and formatters;
visibility; column permissions; sort, filter, and search configuration; row and
bulk actions; row expansion; grouping; responsive behavior; export
configuration; live preview; schema import and export; save and duplicate.

## Dashboard builder

Explicit `View` / `Edit` toggle. View locks layout and keeps widget function.
Edit supports add, remove, resize, move, reorder, duplicate, configure, undo,
and redo, with drag-and-drop plus keyboard and touch alternatives, grid snap,
collision handling, and min/max constraints. The widget catalog is searchable
(simple and advanced), with categories, preview, permissions, configuration,
default size, and breakpoints.

Save, cancel, reset, preview, undo, redo, and add are explicit. Autosave is
optional and communicated. Dirty exit offers Save / Discard / Continue. Cancel
restores the saved layout; reset restores the authorized default.

Layout and settings persist in the backend database, versioned per user and
tenant, and restore in a separate session. A conflict returns `409` and the
client preserves the draft for resolution. `localStorage` never holds the
authoritative layout.

Widgets: KPI, statistics, line, bar, pie, donut, area, progress, recent
activity, notifications, recent records, tasks, calendar, system health, data
table, map, custom text, quick actions.

Each widget is an async region with its own state and refresh control. A
widget with no data source is a decorative panel and is not delivered as a
feature.

## Workflow UI

Designer and visualization with nodes, transitions, conditions, approvals,
rejections, assignments, comments, history, status changes, permission-aware
transitions, versioning, and simulation.

Reference flow: Draft → Submitted → Under Review → Approved → Published →
Archived, plus Rejected, Returned for correction, Cancelled, Reopened.

Invalid transitions are rejected by the API, not only hidden in the UI. Every
transition writes an audit entry with actor, from, to, timestamp, and result.

## Audit and versioning

Creation, modification, deletion, restoration, user and tenant activity,
permission changes, workflow changes, login, export, and bulk-operation events.
Each event records identifier, actor, tenant, entity, record identifier,
action, timestamp, previous and new values where permitted, correlation
identifier, and result.

Surfaces: audit list, quick and advanced search, filters, details, timeline,
version comparison, field-level diff, revision history, authorized restoration.
Secrets and sensitive values are masked. Ordinary users cannot rewrite audit
history.

## Verification

Schema round-trip (export then import produces identical behavior), builder
output renders through the shared library, invalid transition rejected with a
localized message, version diff shows field-level change, and restoring a
version is authorized and audited.
