# DNBS Design System

## Brand and visual tone

- **Primary:** deep navy for identity, headers, and stable navigation.
- **Action:** royal blue for primary actions, links, and selected controls.
- **Accent:** restrained warm gold for HITECH branding and important highlights.
- **Surfaces:** white cards on a pale blue-grey canvas; dark theme uses navy/charcoal surfaces with accessible foregrounds.
- **Tone:** calm, clear, campus-focused, and contemporary. Avoid glass effects in dense transactional screens; use elevation only to separate hierarchy.

## Color tokens

| Token | Light value | Usage |
|---|---|---|
| `brandNavy` | `#0B1C38` | App identity, dark navigation surfaces |
| `brandRoyal` | `#245FC2` | Primary action, links, active controls |
| `brandGold` | `#D8B45F` | Accent, brand detail, priority highlight |
| `canvas` | `#F5F7FB` | Screen background |
| `surface` | `#FFFFFF` | Cards, forms, sheets |
| `ink` | `#18263D` | Main text |
| `muted` | `#76849A` | Secondary text and metadata |
| `border` | `#E3E9F2` | Dividers and control outlines |
| `success` | `#21845A` | Active/success state, with label/icon too |
| `warning` | `#A66A0A` | Due soon/scheduled state, with label/icon too |
| `danger` | `#B83C4A` | Expired/destructive state, with label/icon too |

Dark tokens must be derived as a coordinated scheme, not by inverting these values. Status cannot be conveyed by color alone.

## Spacing and shape

- Spacing scale: 4, 8, 12, 16, 20, 24, 32, 40.
- Page inset: 20 on compact phones, 24–32 on medium windows, constrained max width on expanded windows.
- Common card inset: 16–20; dense list row inset: 16 horizontal, 12–16 vertical.
- Radius: 10 for controls, 14 for cards, 20–24 for prominent feature surfaces.
- Elevation: prefer thin borders and surface tone; reserve soft shadow for floating cards and bottom sheets.
- Interactive targets: aim for at least 48 logical pixels, with separation between adjacent icon actions.

## Typography

Use Material 3 text roles with a platform sans-serif fallback and avoid per-widget font-size improvisation.

| Role | Suggested use |
|---|---|
| `headlineSmall` | Screen title or primary notice headline |
| `titleLarge` / `titleMedium` | Card title, section heading |
| `bodyLarge` | Notice description and form content |
| `bodyMedium` | Default list and explanatory text |
| `labelLarge` | Buttons and navigation labels |
| `labelSmall` | Dates, category metadata, helper labels |

Allow text scaling and use wrapping/ellipsis only where the full content remains available in details.

## Components

- **Primary button:** filled royal blue, clear verb label, minimum 48 dp high, loading/disabled states.
- **Secondary button:** tonal or outlined; reserve text button for low-emphasis actions.
- **Text field:** persistent label, hint only as example, leading icon only when it adds meaning, visible focus/error state, inline validation.
- **Search bar:** search icon, clear action, semantic label, debounced filtering only if data size warrants it.
- **Notice card:** category icon/label, title, short preview, priority/status badge, published date, explicit open affordance.
- **Category card/chip:** icon plus text, selected shape/fill and semantics; accessible to tap at 48 dp.
- **Statistic card:** one value and understandable label; avoid implying realtime data when computed locally.
- **Status badge:** text plus color/shape cue; use active, scheduled, expired, read/unread states consistently.
- **Empty state:** short reason, helpful next action when one exists; do not show fake content.
- **Loading/error state:** explain progress/failure and offer retry only when retry is meaningful.
- **Dialogs/sheets:** concise title, consequences, labeled actions, destructive confirmation for delete.

## Navigation and responsive behavior

- Five destinations: Home, Notices, Notifications, Reports, Profile.
- Keep destinations persistent, labeled, and stateful. Keep add/edit and details within the nearest feature flow.
- Compact/medium: bottom `NavigationBar`; expanded: `NavigationRail` with page content.
- Category and status filters belong inside Notices; use horizontally scrollable category chips and a clear filter/reset affordance.
- Do not use swipe as the only way to access an action.

## Motion and feedback

- Use short Material transitions for destination and detail changes; preserve search/filter state when returning.
- Use motion only for state changes (selection, loading, confirmation). Honor reduced-motion settings where available.
- Every action gives visible feedback: navigation, saved state, filter counts, notification read state, or form errors.

## Accessibility

- Maintain readable contrast in light and dark themes.
- Provide semantics for icon-only controls and descriptive labels for navigation destinations.
- Keep keyboard focus visible; support logical traversal and back navigation.
- Preserve content at enlarged text scales and avoid color-only status encoding.
- Use adequate target size and spacing; communicate validation errors beside their fields.
