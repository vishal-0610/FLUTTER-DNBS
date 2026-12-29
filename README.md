# Digital Notice Board Management System

A responsive Flutter prototype for Hindustan Institute of Technology. This
review build includes a campus notice feed, local notice management, offline
SQLite storage, local notification history, and adaptive mobile/desktop
navigation. The demo login is only a screen flow; there is no real account
authentication or server connection.

## Run in Chrome

```sh
flutter pub get
dart run sqflite_common_ffi_web:setup
flutter run -d chrome
```

The web setup command provides the SQLite WebAssembly and worker assets used by
the browser database adapter. It only needs to be repeated if the adapter
version changes.

## Run on Android

```sh
flutter run
```

Connect an Android device or start an emulator first. Android 13 and later may
ask for notification permission. Android and browser notification delivery
depends on the user granting the relevant platform permission.

## Demo sign-in

Enter any valid email address and a password with at least six characters. The
form validates its fields and opens the app; it does not verify an account.

## Included features

- Responsive Home, Notices, Notifications, Reports, and Profile destinations
- Navigation bar on compact screens and navigation rail on wide screens
- Search, category and status filters, sorting, details, and add/edit/delete
- Local SQLite persistence and sample data for initial review
- Theme preference, local notification history, and notice tap routing
- Report totals calculated in a background isolate
- Hindustan Institute of Technology logo integration

## Next phase

The local repository can be replaced with a Node.js/Express API client and
MongoDB-backed service when backend integration begins. The login will need a
real authentication flow then. This project does not use Firebase.

## Review notes

See `docs/UI_UX_AUDIT.md`, `docs/REDESIGN_PLAN.md`, and
`docs/DESIGN_SYSTEM.md` for the screen audit, navigation rationale, and design
tokens. The experiment PDFs and standalone visual reference named in the
request were not accessible in the workspace, so their exact requirements are
called out for later source verification.
