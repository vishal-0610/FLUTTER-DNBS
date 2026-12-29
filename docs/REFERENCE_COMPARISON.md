# Reference Archive Analysis and DNBS Mapping

## Analysis scope

The complete `SRUTHIV-24CS409-main.zip` archive was inventoried and extracted
outside the project for review. It contains 353 ZIP entries: five filled
experiment folders, five experiment PDFs, five filled experiment Word records,
ten additional course Word templates, 16 output PNGs, and a parallel
`24CS409- Web Programming IV/` tree with ten course folders.

The reference's two folder systems are not equally complete. The root `EXP 1`
through `EXP 5` folders have detailed READMEs and the strongest presentation
pattern. `EXP 2` through `EXP 5` include `Source Code/` and `Output/` folders;
the complete source app for `EXP 1` is nested under
`EXP 1/Introduction to MERN Stack/`. Each filled experiment has a matching
DOCX and PDF. Those reports use the same nine-part order:

1. Experiment Number & Title
2. Aim
3. Software Requirements
4. Theory
5. Architecture / Procedure
6. Algorithm / Implementation Steps
7. Program / Source Code
8. Output Screenshots
9. Result

The PDFs are six to eight pages and pair short explanatory sections with
captioned, numbered figures and selected source listings. The five Word records
contain the corresponding experiment narrative, source excerpts, and three or
four embedded output images. Output PNGs are named `output1.png`, `output2.png`,
and so on, at roughly 2040 by 1290 pixels; some dashboard images are reused
between the reference's frontend and authentication experiments.

The parallel course tree is less complete: it has ten DOCX files and ten
README files, but nine READMEs are empty and the remaining README plus all ten
Word files retain blank template prompts. The template lists Title, Aim,
Algorithm, Software Required, Program, Output, Result, submission date, and a
50-mark rubric. These empty files were considered but not used as the primary
format.

## Reference-to-DNBS comparison

| Reference pattern | Existing DNBS source of truth | Experiment folder mapping |
|---|---|---|
| Landing/login plus a complete app in `EXP 1` | `lib/main.dart`, `lib/screens/login_page.dart`, `dashboard_page.dart`, `profile_page.dart` | EXP 1: Login and Landing Page |
| React responsive layout and interactive dashboards in `EXP 3` | `home_page.dart`, `notices_page.dart`, `categories_page.dart`, `widgets/design_components.dart` | EXP 2: Layout Managers and Event Listeners |
| Backend CRUD and database narrative in `EXP 2` | `lib/database/notice_database.dart`, `models/notice.dart`, `screens/add_notice_page.dart`, `services/app_controller.dart`, database test | EXP 3: Database Application (SQLite) |
| Auth/notification UI patterns in reference `EXP 4` | `lib/services/local_notification_service.dart`, `screens/notifications_page.dart`, Android manifest and controller | EXP 4: Notification Manager (local notifications) |
| Procedure and verification narrative from the reference experiments | `lib/services/app_controller.dart` (`compute`), `models/notice_report.dart`, `screens/reports_page.dart` | EXP 5: Multithreading Using Dart Isolates |

## Adaptation decisions

- Keep Flutter and Dart as the only application implementation. No MERN,
  Express, MongoDB, React, or reference screenshot files are copied.
- Keep the existing runnable source under `lib/` as the application source of
  truth. Each experiment's `Source Code/` directory contains focused snapshots
  of the real relevant Dart files plus a map to shared canonical files; the
  READMEs identify the root path for every dependency.
- Use the reference's nine-section lab-report order and numbered screenshot
  captions, but write the content for DNBS and its actual local-first features.
- The reference's `Output/` examples are real screenshots. DNBS outputs will be
  included only when captured from this app. No MERN image is treated as DNBS
  output.

## Capture and verification limits

The project currently has no attached Android device or emulator. The local
Flutter web-server assets load, and the app's startup and UI builder can be
traced, but automated Chrome screenshot capture in this environment produces a
blank canvas. Since that is not a valid program output, the experiment folders
will explicitly mark screenshots as pending rather than include fabricated or
reference-project images. The DOCX/PDF records will carry the same note.

Existing verification: `flutter analyze` reported no issues, and
`test/notice_database_test.dart` passed in a clean temporary project copy. A
later workspace-root test run is blocked by the existing read-only OneDrive
`build/` reparse points. Android APK compilation is blocked by the unavailable
Android NDK `28.2.13676358` on this machine.
