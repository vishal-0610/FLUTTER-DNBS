# DNBS UI/UX Audit

**Audit date:** 2026-12-29
**Scope:** Flutter project at `C:\Users\visha\OneDrive\Documents\DNB`

## Materials reviewed

- `lib/main.dart`, theme, all existing screens, widgets, notice model, and sample data.
- `pubspec.yaml`, `README.md`, the asset folder, and the available platform files.
- The user-provided feature brief and current design references listed below.

The five MAD experiment PDFs and the separate UI reference image described in the brief were not present in the workspace or attachment index during this audit. Exact experiment aims, algorithms, and reference-specific visual details therefore remain unverified. The implementation can preserve and extend the functionality visible in source and the feature bullets supplied in text; it cannot claim to match missing PDF material.

## Current application map

| Area | Current implementation | State and limitation |
|---|---|---|
| App entry and theme | `main.dart`, `theme/app_theme.dart` | `MaterialApp` opens `LoginPage`; one light theme only. |
| Login | `screens/login_page.dart` | Responsive split/stacked layout, HITECH asset, email format validation, 6-character password check, visibility control, remember checkbox, demo navigation. It does not authenticate or persist a session. |
| Main dashboard | `screens/dashboard_page.dart` | Responsive desktop sidebar and mobile drawer. Four counts are derived from an in-memory list; recent notices are shown in a table. |
| Notice list | `screens/notices_page.dart` | Search, category and status filters, sort by published date, add/edit/delete callbacks. Data is memory-only. |
| Add/edit notice | `screens/add_notice_page.dart` | Validates title/description and date order; category, dates, audience and publish status are editable. |
| Settings | `screens/settings_page.dart` | Static administrator/system information only. No theme or notification preferences. |
| Notice details | — | No screen or route. Table rows do not navigate to details. |
| Notifications | — | Top-bar bell shows a temporary “all caught up” message. No notification centre or platform notification service. |
| Reports | — | No report screen, category aggregation, or background processing. |
| Profile | — | Top bar shows a fixed `AD` avatar and static Admin User label. No profile screen. |
| Categories | Sidebar categories | Several category filters exist inside the notice list, but there is no category destination or card screen. Current sample categories include six labels and differ from the five labels in the MAD brief. |
| Persistence | `data/sample_notices.dart` | Seed data is copied into dashboard state. Changes are lost when the app restarts. No SQLite dependency or database code exists. |
| Navigation | `MaterialApp.home`, `Navigator`, dashboard selection state | Login and logout use replacement routes. Dashboard destinations are selected in a single page; no named route table or back-stack destination state. |
| Reusable UI | `widgets/` | Sidebar, top bar, dashboard statistic card, and table exist. No shared app button, search, empty/loading/error, notification, or profile components. |
| Platform | `web/` exists; no `android/` directory | Current project is configured for Web. Flutter 3.50.2 and Dart 3.14.2 are installed. No emulator or Android device is connected; only Windows, Chrome, and Edge were detected. |

## Existing behavior to preserve

- Demo login remains clearly marked as demo-only and keeps its current validation and password visibility behavior.
- Dashboard statistic calculations and recent-notice ordering remain data-derived.
- Notice search, category/status filters, add, edit, delete confirmation, form validation, and date ordering remain functional.
- The supplied HITECH logo remains an unmodified asset and is reused where the college identity is shown.
- Existing notice fields (title, description, category, published date, expiry date, audience, status) are retained.

## UX findings

1. **The shell is web-first.** A 252 px sidebar and 72 px top bar dominate the compact screen. The mobile drawer provides access, but there is no persistent five-destination student navigation.
2. **Role and content are mixed.** The app is described as a student campus companion, while the current UI presents an administrator dashboard and admin-only notice operations.
3. **Information hierarchy is uneven.** The dashboard statistic grid and recent table are clear on desktop, but a wide data table requires horizontal scrolling on phones and competes with the welcome area.
4. **Notice discovery is functional but dense.** Search and two filters sit above a table. There are no scannable mobile cards, priority treatment, details page, or category landing screen.
5. **Important actions have incomplete destinations.** The notification icon is a snackbar, profile is static, and reports, notification history, detail, and categories are absent.
6. **Design tokens are partial.** A navy/royal/gold palette and input borders exist, but there is no documented typography/spacing scale, dark theme, status system, or reusable state components.
7. **Data and UI are coupled.** `DashboardPage` owns an in-memory mutable list and passes callbacks down. This is adequate for the web demo but not persistent storage or notification-to-detail navigation.
8. **Accessibility needs a system pass.** Controls should retain text labels, visible selected states, semantic names for icon buttons, scalable text, and touch targets around 48 logical pixels.

## Research takeaways

- Material 3 navigation bars suit three to five top-level mobile destinations; labels and selected states should remain visible. The redesign uses five top-level destinations and moves secondary destinations into screen content or profile/settings.
- Flutter recommends selecting layouts based on available window size. DNBS will use a bottom bar for compact phones, a rail for medium/expanded layouts, and constrained content widths where appropriate.
- Campus Connect emphasizes a mobile-friendly route to campus events, student organizations, updates, and reminders. DNBS will prioritize notices and events as discoverable destinations without borrowing its visual identity.
- Moodle’s mobile app emphasizes quick access to course information, progress, and notifications. DNBS will apply that information hierarchy to notices, reminders, and report summaries without reproducing Moodle screens.
- Forms, actions, and selected states will use clear text labels and non-color cues. Search and filters will remain close to the content they affect; destructive actions will ask for confirmation.

### References

- [Material 3 navigation bar guidelines](https://m3.material.io/components/navigation-bar/guidelines)
- [Flutter adaptive and responsive design](https://docs.flutter.dev/ui/adaptive-responsive)
- [Material 3 accessibility and structure](https://m3.material.io/foundations/designing/structure)
- [University of Utah Campus Connect app announcement](https://studentaffairs.utah.edu/blog/posts/2026/september/campus-connect-app.php)
- [Moodle app overview](https://download.moodle.org/mobile)
