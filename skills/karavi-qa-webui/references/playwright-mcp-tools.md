# Playwright MCP — QA execution patterns

Tool names vary slightly across Playwright MCP versions; this table lists the
common names. If the host exposes a different name, use the equivalent
capability and do not report the tool as missing unless it is truly unavailable.

## Tool mapping

| Task | Common Playwright MCP tool | Note |
|---|---|---|
| Open a URL | `browser_navigate` | Take a fresh snapshot after every navigation |
| Inspect the page | `browser_snapshot` | Source of element refs; take again after every interaction |
| Click | `browser_click` (with `ref` or `text`) | Non-destructive elements only, per the gates |
| Type and fill | `browser_type` / `browser_fill_form` | `fill` for full values, `type` for real typing |
| Select/checkbox/radio | `browser_select_option` / `browser_fill_form` | Confirm the chosen value in the next snapshot |
| Press a key | `browser_press_key` | `Escape` closes a modal, `Enter` submits |
| Hover and dropdown | `browser_hover` | Menus and submenus |
| Browser tabs | `browser_tabs` | Open/switch/close tabs for `target=_blank` links |
| Resize viewport | `browser_resize` | `1920x1080`, `768x1024`, `375x812` |
| Screenshot | `browser_take_screenshot` | Evidence for a bug, descriptive name only |
| Console log | `browser_console_messages` | Capture `error` and `warning` on each page |
| Network requests | `browser_network_requests` | Filter `4xx`/`5xx` or review the list |
| Wait | `browser_wait_for` | Text/element/short delay for animation end |
| Bounded JS evaluation | `browser_evaluate` | Read-only: `scrollWidth`, cookie presence, loading detection |
| Close browser | `browser_close` | At the end of the run |

If the host has no Playwright MCP but another browser controller (for example
browser relay), use it with the equivalent tools and note in the report which
backend was used.

## Smart Waiting

Before any check or click:

1. **Fresh snapshot:** after navigation or interaction take `browser_snapshot`
   so refs are never stale.
2. **Loading finished:** with `browser_wait_for` or a read-only
   `browser_evaluate`, confirm no Spinner/Skeleton is visible:
   `document.querySelectorAll('[class*="spinner"],[class*="skeleton"],[aria-busy="true"]').length`.
3. **Network settled:** use `browser_wait_for` for in-flight requests (tool
   equivalent of `waitForLoadState('networkidle')`) or a proportionate short
   wait; a long fixed timeout is not a substitute for this check.
4. **Feedback:** after a mutating click, confirm the Toast/Snackbar/Dialog or
   content change in the next snapshot, never by assumption.
5. **Timeout:** if an element is not found, record it as a finding on that page
   and continue; never wait indefinitely.

## Per-page pattern

1. `browser_navigate` to the path -> `browser_snapshot`.
2. Capture `browser_console_messages` and `browser_network_requests` for that page.
3. Check broken images with read-only `browser_evaluate`:
   `[...document.images].filter(i => !i.complete || i.naturalWidth === 0).map(i => i.src)`.
4. Untranslated text: scan visible page text (read-only) for patterns like
   `\b[a-z]+(\.[a-z]+){1,}\b` and review hits manually.
5. Extract every internal link from the snapshot and add it to the navigation queue.

## CRUD and cleanup pattern

- Test data: `TEST_AI_<section>_<number>` (for example `TEST_AI_customer_01`).
- Before creating, search the list for `TEST_AI_` to find leftover data and know
  the cleanup state.
- After the update test, confirm the item with the new value.
- On delete, record the confirmation dialog text and the result after confirming.
- At the end of the section, search `TEST_AI_` again; record every leftover with
  its identifier.

## Console and network

- Record console errors with full text and level (`error`/`warning`); only red
  errors count as bugs. Put known warnings in a separate section.
- In network, record method + path (without sensitive query) + status code +
  originating page.
- A `401` caused by an intentional logout is not a bug; a sudden `401`/`403`
  mid-session is recorded.
- Never record URLs containing tokens or passwords.

## Session and logout check

- Check session cookie/storage presence as a boolean only
  (`document.cookie !== ''` or reading storage keys without values).
- After Logout, returning to a protected path must redirect to login; otherwise
  record a critical security bug.

## Responsive

1. `browser_resize` to the target viewport -> `browser_snapshot` -> smart wait.
2. Horizontal scroll with `browser_evaluate`: `document.documentElement.scrollWidth > document.documentElement.clientWidth`.
3. On mobile, open the hamburger menu, view the items, then close it.
4. On mobile, check modal dimensions against the viewport with read-only
   `getBoundingClientRect()`.
5. After the tests, return to the desktop viewport and close the session.

## Common execution risks

- **Stale ref:** take a new snapshot after every DOM change.
- **Clicking a covered element:** verify with a snapshot that no modal/overlay sits on it.
- **Deleting real data:** delete only `TEST_AI_`; when in doubt, stop and record.
- **Expired session:** if redirected to login, log in again and continue.
- **Shared browser with the user:** do not close or alter the user's other tabs;
  stay within the tab created by Playwright MCP.
