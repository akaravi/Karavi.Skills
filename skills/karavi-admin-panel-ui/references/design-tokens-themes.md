# Design tokens and themes

One token layer feeds every component, page, theme, and framework adapter.

## Token groups

| Group | Tokens |
|---|---|
| Color | primary, secondary, accent, neutral, background, surface, text, border, success, error, warning, information, disabled, focus indicator |
| Typography | font family, font size, font weight, line height, letter spacing |
| Space | spacing scale, padding, margin, gap |
| Shape | border width, border radius |
| Depth | shadow, elevation, opacity, z-index |
| Layout | breakpoint, container width, component dimension, icon size |
| Motion | duration, easing, transition |

Every group defines light, dark, and high-contrast values where the token is
visual. Density variants: compact, normal, comfortable.

## Reference palette (Warm Ivory and Burnt Amber)

The reference implementation uses a Warm Ivory and Burnt Amber palette. A project
may replace the values but keeps the semantic roles. Reference values: light
background `#FFF8F6`, `surface-container-lowest` `#FFFFFF`, surface tiers
`#FFF1EB`..`#F2DFD6`, light primary `#903F00`, dark primary `#FFB68E`, secondary
`#545F73`, tertiary `#005998`, `outline-variant` `#DDC1B3` (1px borders).
Typography: `Noto Sans Arabic` for bilingual UI, `Fira Code` monospace with
`tabular-nums`. Base spacing `4px` (`gutter-xs`..`section`). Sharp technical
geometry: `4px` default radius, `2px` dense badges, `9999px` status dots and
avatars, flat tonal layering with no glassmorphism. Motion tokens `100ms` and
`200ms`. Tokens are generated from `tailwind.config.js` into CSS variables.

## Primitive versus semantic

Primitive tokens are raw scales: `space-4`, `radius-md`, `blue-600`.

Semantic tokens are intent: `surface.default`, `text.muted`, `border.focus`,
`status.error.background`, `control.height.md`. Components consume semantic
tokens only.

Forbidden in semantic UI without a documented classification and reason:

- `#fff`, `#000`, `rgb(...)`, `hsl(...)` literals
- `white`, `black`, `gray` named colors
- per-page local color variables
- inline `style="color: ..."` for theme-controlled properties

Raw values remain valid for images, chart series supplied by a chart library,
and brand assets, with that classification recorded.

## Required theme variants

- light
- dark
- system (follows the OS preference and updates without reload)
- high contrast
- custom brand colors, where the brand palette is authorized
- compact, normal, comfortable density

Switching a theme never remounts the page, loses form input, resets table
state, or flashes an unstyled frame. The selected theme persists per user.

## Cross-page settings synchronization

The user's presentation and scope settings are stored once and restored on every
page, so moving between modules never resets them. At minimum: theme
(light/dark/system/high-contrast), language, direction (RTL/LTR), active
organization or tenant, simulated role, and Simple/Full mode.

- Persisted per user so a setting survives navigation, reload, and a new
  session. Small non-sensitive presentational preferences (theme, language,
  direction, density, sidebar state) may live in `localStorage`; they are never
  trusted for authorization, and a scope setting such as the active organization
  follows the same authorization-scoped storage rules as the rest of the app.
- Applied at the shell before first paint to avoid an unstyled or
  wrong-direction flash.
- Changed on one page, reflected on every other open page without a reload.
- Never resets form input, table state, filters, or navigation position when the
  setting changes.
- Resettable individually and together, and importable/exportable with the other
  preferences.

## Delivery formats

1. machine-readable tokens (JSON or equivalent, one file per theme layer)
2. CSS custom properties generated from the machine-readable source
3. framework-independent documentation: token name, purpose, allowed range,
   and the components that consume it

Never hand-maintain the CSS output separately from the source; a drift between
them is a defect.

## Contract for each token

Document name, type, default per theme, purpose, contrast pair, and usage
constraint. A color token states its text-on-background pairing so contrast is
checkable, not guessed.

## Verification

- No literal color or spacing value inside a component stylesheet, except a
  recorded exception.
- Contrast measured per theme for text, icons, borders, and focus rings.
- Both directions and all densities rendered for at least one representative
  page, one form, one table, one dialog.
- Token rename or removal has a migration note and every consumer updated in
  the same change.

## Adapters

Document how the same token set is consumed in Angular, React, Vue, Blazor,
ASP.NET Core, and another web framework without changing token names. The
standard stays framework-independent; the reference implementation may use one
framework.

Freeze scope: do not implement every framework adapter unless the owner
authorized it. Document the mapping and the one implemented adapter.
