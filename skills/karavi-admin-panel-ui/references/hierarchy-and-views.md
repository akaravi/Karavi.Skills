# Hierarchy and views

## Category tree

A reusable hierarchical component supporting: configurable maximum depth, root,
parent, child, leaf, and multiple roots where appropriate; expand, collapse,
expand all, collapse all; lazy loading; virtual scrolling where appropriate;
search within tree with highlighted results and expanded matching ancestors;
single, multiple, and checkbox selection; parent-child propagation and
indeterminate state; node and record counts; icons; status; breadcrumb path.

Actions: create root, create child, edit, delete, restore, duplicate node,
duplicate subtree, move node, change parent, merge nodes, reorder siblings, drag
and drop, keyboard-based movement, touch-friendly movement, activate,
deactivate, context menu, permission-aware actions.

State persists: expansion and selected node.

Prevented, with a server-side check where the data layer can enforce it:
circular reference, moving a node into its own descendants, unauthorized parent
change, invalid depth, cross-tenant movement, deleting a node with dependents
without resolution.

Layouts: tree only, tree with details, tree with data list, tree with editor,
tree in drawer, tree selection dialog, mobile hierarchical navigation.

## Ordering, relationships, move and merge

Ordering has a deterministic, persisted index with keyboard and pointer
alternatives, and it never depends on display-only values.

Relationships declare cardinality, permission, and direction; a relationship
edit revalidates both sides and writes an audit entry.

Move and merge state the affected subtree, the destination constraints, and
what happens to dependent records. Merge previews the result and requires
confirmation.

## Data presentation views

| View | Must support |
|---|---|
| Table | see data-management: sort, filter, resize, pin, group, expand, inline edit |
| Card | primary fields, status, authorized quick actions, consistent height behavior with long text |
| Grid | responsive columns, selection, bulk scope |
| Tree | see category tree |
| Calendar | month/week/agenda, event create and detail, timezone-correct rendering, keyboard navigation, accessible event list alternative |
| Kanban | columns by state, drag with keyboard alternative, WIP indication, permission-aware transitions, no lost card on failure |
| Timeline | chronological events with source and actor, filtering, pagination, accessible list fallback |
| Map | cluster or list fallback when tiles unavailable, permission-masked coordinates, keyboard-accessible results list paired with the map |
| Gallery | lazy media, broken-media fallback, selection, bulk scope, full view preview |
| Content preview | read-only rendering of the record, print, copy link, permission-aware fields hidden |

Every view: loading, empty, no-results, error, and access-denied states; a
responsive variant that preserves mandatory functionality; deep-linkable state
where the view has a meaningful filter or selection.

## Verification

- Tree: circular-reference attempt rejected, unauthorized move rejected, search
  highlights and expands ancestors, keyboard-only move works, expansion
  persists after reload.
- Kanban: an invalid transition is rejected, and a failed drop restores the
  card instead of losing it.
- Calendar: a record created in one timezone renders the same instant in
  another.
- Map: with tiles blocked, the results list still permits the task.
