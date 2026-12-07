# Responsive standard

Every page, component, form, modal, drawer, table, chart, menu, and interaction
is responsive. "Not responsive because it is an admin panel" is not accepted.

## Supported viewport widths

`320, 360, 375, 390, 414, 480, 576, 768, 820, 1024, 1280, 1366, 1440, 1920, 2560, 3840`

Devices: small mobile, large mobile, tablet, laptop, desktop, ultra-wide, 4K.
Orientations: portrait and landscape. Inputs: touch, mouse, keyboard. Also:
browser zoom and text scaling.

## Non-negotiable behavior

- no unintended horizontal overflow
- no inaccessible control at any width
- no overlapping text
- no clipped dialog, drawer, sheet, or popover
- no broken navigation
- no hidden mandatory action
- no unusable table
- responsive charts, forms, media, trees, calendars, kanban, maps, widgets
- responsive typography and spacing, driven by tokens
- touch-friendly action menus with minimum 24px targets, 44px preferred for
  primary controls
- collapsible navigation with persisted state: `260px`/`68px` on desktop,
  off-canvas drawer with a backdrop below `1024px`
- a header that never forces horizontal scroll: on mobile and tablet the
  secondary controls of header rows 1 and 2 collapse into a single overflow
  menu, keeping identity, search, notifications, theme/language, and the user
  menu reachable
- adaptive search and filter panels
- adaptive modal and drawer sizing with focus containment maintained
- sticky form actions where the form scrolls
- mobile-friendly bulk actions that state their scope
- zoom and text scaling supported to 200% without loss of content or function

## Three-row header on small widths

The header has three rows: identity bar, module bar, page bar. On small mobile,
large mobile, and tablet, the secondary controls of row 1 (system-health
indicators, theme, language, tenant) and of row 2 (module actions) move into one
overflow menu opened by a single button. Row 1 keeps visible: identity, the
global search entry, the notification center, and the user menu. The page bar
keeps visible: the breadcrumb, the page-help button, and the primary action.

Verification: at 320, 360, 375, 390, 414, 480, 576, 768, and 820 the header
shows no horizontal scrollbar, no clipped control, and no overlapping label, and
the overflow menu exposes every collapsed control with a unique accessible name.

## Tables at small widths

Permitted: controlled horizontal scroll with a pinned key column and a pinned
action column, when it is the honest option.

Not permitted: deleting columns, hiding mandatory actions, or silently
truncating values.

Preferred: an alternative card or compact row view that preserves every
mandatory field and every authorized action, switchable by the user and
persisted.

Every table also exposes a row-density switch (`compact`, `normal`,
`comfortable`) persisted per user, keeps its header row fixed while the body
scrolls, and converts its rows to cards in the mobile view with every mandatory
field and every authorized row action preserved.

## Data-display responsive rules

| View | Small | Medium | Large |
|---|---|---|---|
| Table | card or compact rows, optional controlled scroll | reduced columns with a column menu | full columns, resize, pin, reorder |
| Tree | hierarchical navigation with breadcrumb path | collapsed tree with expand control | full tree with details pane |
| Calendar | agenda list per day | week view | month view |
| Kanban | single column selection with status switcher | two columns | full board with drag and keyboard move |
| Dashboard | single-column stacked widgets | two-column grid | full responsive grid with resizing |
| Map | reduced controls, full-height sheet | split with results | split with results and filters |

## Interaction and input

- Drag and drop always has a keyboard alternative (move up/down, move to
  parent, reorder) and a touch-friendly handle.
- Hover is never the only way to reveal required information.
- Focus order follows visual and reading order in both directions.

## Verification

Enumerate the widths above for each in-scope page and record pass or fail per
page width. A screenshot alone is not proof of interaction; run the keyboard
and touch path at the narrowest band and at 200% zoom.

Known limitation is recorded, not hidden: state the viewport, the failing
control, and the planned fix.
