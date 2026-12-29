# Experiment 4: Local Notification Manager

## Aim

To connect notice lifecycle events with a local notification service and provide an in-app notification history.

## Software requirements

- Flutter SDK and Dart SDK
- VS Code with Flutter and Dart extensions
- Chrome for Flutter Web review
- Existing DNBS project dependencies from `pubspec.yaml`

## Theory

Local notifications are platform-mediated messages scheduled or displayed on a user device. Platform permissions and plugin initialization affect delivery. The project includes a local notification service and an in-app history view; successful delivery depends on runtime permission and platform support.

## Architecture and procedure

AppController coordinates notice operations and notification events. LocalNotificationService configures platform behavior and dispatch. NotificationsPage shows notification history and routes a selected notice to its details. Android manifest declares required notification-related configuration.

## Algorithm

1. Initialize the notification plugin for the platform.
2. Request or check platform permission where supported.
3. Create a notice notification event.
4. Dispatch through LocalNotificationService.
5. Store/display the in-app notification history.
6. Open the associated notice when a history item is selected.

## Program and source code

The `Source Code/` folder contains focused copies for this review. The maintained implementation stays under the repository `lib/` and `test/` paths. See `Source Code/README.md` for the mapping.

## Output screenshots

Capture pending. No valid screenshot was available from the current automated Chrome renderer. See `Output/README.md`; no placeholder image is presented as output.

## Result

The project contains a local notification manager and in-app notification history. Device/browser delivery must be verified on a supported runtime with permission enabled.
