# DNBS Redesign Plan

## Product direction

Make DNBS a student-first campus companion while keeping notice management available as a clearly grouped staff/admin capability. Preserve the current demo login and the known notice CRUD/filter behavior. Build screens around actual app state rather than decorative controls.

## Navigation and screen map

### Top-level mobile navigation

1. **Home** — greeting, profile shortcut, unread indicator, urgent notice, category shortcuts, latest notices, and upcoming events.
2. **Notices** — searchable/filterable/sortable notice feed with priority and date metadata; tap opens details.
3. **Notifications** — local-device notification history with read/unread state and deep navigation to notice details.
4. **Reports** — notice totals, category breakdown, processing state, and computed report results.
5. **Profile** — student/admin identity and access to settings and logout.

Use a Material 3 navigation bar on compact and medium widths. Use a navigation rail on expanded widths. Categories are a destination within Notices/Home rather than a sixth bottom item.

### Screen inventory

| Screen | Main content and actions | Data/flow |
|---|---|---|
| Login | HITECH identity, email/password, validation, show/hide, demo note | Existing route to app shell; no real authentication claim. |
| Home | Important notice, category shortcuts, current counts, latest items, event preview | Read from notice repository. |
| Notices | Search, category chips, status/priority filters, sort, list cards, add action | CRUD through repository; tap card opens details. |
| Notice details | Title, category/priority, dates, description, audience, share if platform support is sound | Receives notice ID and reloads from repository. |
| Categories | Academics, Events, Examinations, Departments, General | Selecting a category opens filtered Notices. |
| Add/edit notice | Validated title, body, category, date, priority, audience, status | Save to SQLite; edit updates same row; delete confirms. |
| Notifications | Read/unread, local timestamps, category, empty state, tap to detail | Local notification records; Android local notification tap routes to notice. Clearly labeled local, not server push. |
| Reports | Total and category counts, simple chart/list, progress and result states | `compute()` receives serializable notice summaries and returns aggregate counts. |
| Profile | Identity card, role, settings link, theme shortcut, logout | Demo profile until real authentication exists. |
| Settings | System/light/dark, notification preference, app info/version/privacy | Theme state persists locally; preference controls map to actual services. |

## Implementation sequence

1. Finish the audit and record the missing experiment source materials.
2. Add the design tokens and shared button, field, search, card, badge, state, and section-header widgets.
3. Add an app shell with persistent destination state and responsive bottom navigation/navigation rail.
4. Separate notice repository and services from screens. Use SQLite on Android and a compatible web storage adapter where supported so the existing Chrome target remains usable.
5. Add the detail, category, notification, report, profile, and settings destinations and connect them to shared data.
6. Add local Android notifications and notification-permission handling; route notification taps using notice IDs.
7. Add background report aggregation using `compute()` and explicit loading/completed/error UI.
8. Add Android platform scaffolding only after checking generated project files and dependency compatibility.
9. Run package resolution, analysis, Android/Web builds where possible, and manual flows. Document device-dependent checks that cannot be performed.

## Functional preservation and constraints

- Existing demo login is preserved; do not turn its validation into a claim of real auth.
- Existing category/status/search and notice form fields are retained.
- Existing project currently contains no SQLite, notification, or isolate implementation. Those capabilities must be added as new services, not described as already preserved.
- The workspace has no Android platform folder and no detected Android device/emulator. Android notification delivery and runtime CRUD/persistence cannot be claimed tested until a device/emulator exists.
- The five MAD experiment PDFs and standalone reference image were not available in the attachment index/workspace during audit. Exact PDF aims/algorithms remain to be checked against the source material; use the supplied text requirements only until those PDFs are provided.

## Quality checks

- Verify labels and actions remain usable with larger text and keyboard/screen-reader navigation.
- Check compact, medium, and expanded layouts with the same data.
- Exercise login validation, navigation/back, search/filter/sort, detail, add/edit/delete, theme changes, notification history, local-notification tap routing, and report loading/results.
- Verify SQLite restart persistence on Android and web adapter behavior on Chrome.
- Capture real screenshots only from a running app/device; do not substitute mockups.

## Implementation and verification update

- Implemented the adaptive five-destination app shell, home feed, categories,
  notice list/details/form, notification history, report, profile, and settings.
- Added SQLite persistence, browser SQLite worker/WASM assets, local
  notifications, stored theme preferences, and background report aggregation.
- `flutter analyze` completed with no issues.
- The SQLite seed/add/edit/delete test passed with `flutter test` in a clean
  temporary copy. The workspace's existing OneDrive build assets prevented a
  later root-folder test invocation from cleaning its generated test assets.
- The updated web app started in Chrome and loaded the logo asset successfully.
  No Android device or emulator is attached.
- Android APK compilation was attempted in a clean copy and stopped because the
  machine lacks NDK `28.2.13676358`; the installed SDK Manager reports that
  package as unavailable.
- Chrome does not support Flutter's native `flutter screenshot` path here. No
  emulator screenshot is claimed. The experiment PDFs and standalone reference
  image remain unavailable for exact source comparison.
