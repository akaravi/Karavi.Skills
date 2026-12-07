# Data management

List, search, create, edit, details, delete, import, and export share one query
model and one state model. Nothing here is optional per entity list.

## List

- views: table, card, compact, grid where appropriate
- server-side pagination with configurable page size, first/previous/next/last,
  direct page entry, total count, visible count, selected count
- infinite or virtual scrolling where it genuinely fits; never as a substitute
  for a countable page
- single and multi-column sort with stable field and direction in the URL
- column visibility, resize, reorder, pin; a header row that stays fixed while
  the table body scrolls
- a row-density switch (`compact`, `normal`, `comfortable`) persisted per user
  and applied consistently across every table in the application
- automatic conversion of table rows to cards in the mobile view, preserving
  every mandatory field and every authorized row action
- row grouping, expandable rows, nested details, inline editing
- row actions and context menu, permission-filtered
- single and multiple selection; select current page; select all matching;
  clear selection
- bulk operations that state their exact scope and handle partial failure
- row status indicators and non-color conditional styling cues
- refresh, optional auto-refresh with cancel, saved table preferences, default
  view, custom views, saved views, print
- a visible shared refresh control that preserves query, filters, sort, page,
  size, columns, selection, expansion, scroll, and tenant, and keeps safe data
  marked stale on failure

## Individual and bulk export

Formats: CSV, XLSX, JSON, PDF, and print. Scope options: selected records,
current page, filtered records, all authorized records; selected columns.
Export respects field, record, and tenant permission, and never exports masked
values in clear.

Guard against spreadsheet formula injection: a cell beginning with `=`, `+`,
`-`, `@`, or a control character is prefixed or quoted per the export policy,
and this is covered by a test with a hostile value.

## Import

File selection, CSV/XLSX/JSON, downloadable sample template, column mapping,
preview, validation, duplicate detection, dry run, error report, progress,
cancellation where supported, partial success, retry of failed rows, and a
final summary with accepted, rejected, and skipped counts.

## Quick and advanced search

Quick search: global text search, icon, clear button, Enter support, debounce,
configurable searchable fields, result count, loading and no-results states,
suggestions, recent searches, quick filters, keyboard accessible.

Advanced search: schema-driven query builder with multiple conditions, nested
groups, AND/OR/NOT, and operators that depend on field type.

| Field type | Operators |
|---|---|
| text | equals, not equals, contains, does not contain, starts with, ends with, is empty, is not empty |
| numeric and currency | equals, not equals, >, >=, <, <=, between, in list, not in list, is null, is not null |
| boolean | is true, is false, is null |
| date and time | equals, before, after, between, in range, is null; calendar-aware |
| enum and multi-select | in list, not in list, equals, not equals |
| category tree | is, is descendant of, is in subtree, is not |
| related entity | equals, in list, not in list |
| tags | has any, has all, has none |
| custom metadata | operators permitted by its declared type |

Mandatory capabilities: save, rename, delete, favorite searches; history;
default search; shareable URL filters; restore previous filters; active filter
chips; remove one filter; reset all; apply; cancel changes; server-side
filtering and searching; request cancellation; stale-response protection; query
validation; error recovery.

Persian and English normalization applies here: Persian/Arabic character
variants, Persian and Latin digits, Unicode normalization, whitespace, zero-width
non-joiner, and case rules where appropriate. Quick and advanced search share
one query model, so a saved quick search and a saved advanced query are the same
object.

## Create and edit

Simple mode: required business fields, frequently used fields, minimum for a
valid submission. Full mode: all authorized editable fields, optional fields,
advanced settings, related entities, metadata, files, localization, publishing,
workflow, custom fields, SEO where applicable.

Mode switching preserves entered data; hidden fields are not silently erased.

Presentation: standalone page, modal, drawer, tabbed, accordion, multi-step
wizard, inline editing where appropriate.

Actions: save, save and close, save and continue, save and create another, save
as draft, cancel, reset, restore initial values, duplicate, preview, submit for
approval where applicable.

Validation: client and server; required, type, length, range, pattern,
cross-field, conditional, async, unique, business rule, file, permission.
Display field-level and form-level errors, a summary, warnings, helper text,
required indicators, and accessible error announcements.

Behavior: auto-save draft without sensitive values, unsaved-changes warning,
dirty tracking, dependencies, conditional visibility and requiredness, dynamic
fields, repeatable groups, defaults, field permissions, read-only and disabled,
duplicate-submission prevention, idempotency, optimistic concurrency with
conflict detection and resolution, network-failure recovery, focus on first
invalid field, scroll to errors, keyboard navigation, progress indicator,
secure upload with preview, progress, cancel, retry.

## Details

Simple: title, primary image, identifier, status, key information, short
description, creation date, quick actions. Full: all authorized information —
basic, extended, description, related entities, categories, tags, images,
files, metadata, creation and modification info, creator, last editor,
revision and audit and workflow history, previous versions, publishing
status, permitted system information.

Modes: quick view, modal, drawer, standalone page, print. Also copy field
value, copy record identifier, copy record link, expand and collapse sections,
related-record navigation, permission-aware actions.

Simple and Full read the same data source. Sensitive fields stay protected in
every mode.

## Delete, recycle bin, and restore

Soft delete by default, permanent delete only with explicit confirmation that
states the consequence, recycle bin with restore, and audit entries for
restore and permanent delete. Cross-tenant deletion is prohibited.

## Verification per surface

Every in-scope list proves: filters in URL, restore after back navigation,
selection scope label, export scope and permission, injection-safe CSV, table
behavior at 320px and 1440px, RTL/LTR, keyboard-only operation.
