# Localization and accessibility

## Localization

Persian and English are mandatory; further active locales keep parity in the
same change. Never hardcode a user-facing string: labels, placeholders, helper
text, validation, errors, notifications, exports, printed output,
accessibility labels, page titles, and shareable links are all localized.

- RTL and LTR at runtime, plus runtime language and direction switching without
  a reload losing state.
- Logical CSS properties (`margin-inline-start`, `padding-inline-end`,
  `inset-inline-*`, `border-start-*`) instead of duplicated mirrored rules.
- Persian and Gregorian calendars; Persian and Latin digits; localized
  currency, number, date, time, and timezone formatting.
- Dates are stored in a machine-readable instant and converted only for
  presentation. A localized display value is never a database identifier.
- Pluralization, long translations, and long compound labels must not break the
  layout.
- Mixed Persian and English content uses bidi isolation at the boundary.

## Technical input (LTR)

IP, email, URL, domain, phone, UUID, JSON, code, password, username, slug, OTP,
token, file path, regex, SQL, and commands render LTR with bidi isolation,
correct cursor movement, and strict validation. Hints for these fields are LTR
and concise. Passwords are never displayed or logged.

Normalize or reject per contract: Unicode normalization, whitespace policy,
Persian/Arabic/Latin digit policy, script mixing, confusable characters.

## Accessibility (WCAG 2.2 AA)

Semantic HTML first; ARIA only where semantics are missing. Every control has
an accessible name; every non-obvious input has a description; errors are
programmatically associated and announced.

- Logical, visible focus with a focus indicator that meets contrast; focus
  contained in modal and drawer; focus restored to the invoker on close.
- Keyboard paths for every interaction, including tree movement, kanban
  transitions, drag-and-drop alternatives, and table navigation.
- Sortable table headers expose state; selected rows are exposed textually.
- Skip navigation; landmark regions; heading order.
- Live regions for async result and status changes, announced once.
- Status is never conveyed by color alone.
- Minimum target size 24×24 CSS px (44×44 preferred for primary touch actions).
- Reduced motion honored; no motion-only information.
- 200% zoom and text scaling without clipping or overlap.
- Automated axe-class checks in CI plus a recorded manual keyboard and screen
  reader pass. Automated results alone never constitute conformance.

## Accessibility of complex widgets

| Widget | Required |
|---|---|
| Data table | header semantics, sort state, row count announcement, cell navigation |
| Tree | `tree`/`treeitem` roles, level and expanded state, keyboard expand/collapse/move |
| Dialog | `dialog` role, label, initial focus, containment, Escape, restoration |
| Combobox and autocomplete | `combobox` pattern, `aria-expanded`, active option announcement |
| Tabs | `tablist`/`tab`/`tabpanel`, arrow keys, selected state |
| Toast | polite live region except errors, which are assertive once |
| Chart | text summary or data table alternative |

## Verification

Locale parity test (identical keys and placeholders), RTL and LTR screenshot or
DOM assertion per page template, mixed-script input cases, calendar and digit
cases, axe run per in-scope page, and a dated manual pass record.
