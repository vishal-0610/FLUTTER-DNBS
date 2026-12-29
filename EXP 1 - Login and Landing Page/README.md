# Experiment 1: Login and Landing Page

## Aim

To build and review the responsive Flutter landing, demo sign-in, and authenticated-session dashboard flow for the Digital Notice Board Management System.

## Software requirements

- Flutter SDK and Dart SDK
- VS Code with Flutter and Dart extensions
- Chrome for Flutter Web review
- Existing DNBS project dependencies from `pubspec.yaml`

## Theory

Flutter composes the interface from widgets. Material components provide consistent controls, while layout constraints and adaptive navigation let the same Dart application work across phone, tablet, and web widths. The demo login validates input and opens the application; it is explicitly not account authentication.

## Architecture and procedure

Start at main.dart. MaterialApp selects the app theme and initial route. LoginPage validates email/password and submits the demo flow. DashboardPage presents the responsive application shell and navigation; ProfilePage exposes profile actions including sign out.

## Algorithm

1. Initialize the Flutter application and theme.
2. Build the login form with email and password controls.
3. Validate non-empty email format and minimum password length.
4. On valid input, open the dashboard route.
5. Use the responsive dashboard shell to switch destinations.
6. Use the profile sign-out action to return to login.

## Program and source code

The `Source Code/` folder contains focused copies for this review. The maintained implementation stays under the repository `lib/` and `test/` paths. See `Source Code/README.md` for the mapping.

## Output screenshots

Capture pending. No valid screenshot was available from the current automated Chrome renderer. See `Output/README.md`; no placeholder image is presented as output.

## Result

The existing app provides a responsive demo sign-in and dashboard navigation flow. No real credentials are checked or stored.
