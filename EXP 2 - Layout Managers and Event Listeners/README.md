# Experiment 2: Responsive Layout Managers and Event Listeners

## Aim

To demonstrate adaptive Flutter layouts and interactive notice browsing using navigation destinations, search, filters, sort controls, and event callbacks.

## Software requirements

- Flutter SDK and Dart SDK
- VS Code with Flutter and Dart extensions
- Chrome for Flutter Web review
- Existing DNBS project dependencies from `pubspec.yaml`

## Theory

Flutter layout widgets arrange content according to available constraints. The app uses compact bottom navigation and a wider navigation rail, reusable design components, and state-driven callbacks. User actions such as typing a search query or selecting a filter update the visible notice list.

## Architecture and procedure

The DashboardPage chooses the navigation shell based on available width. HomePage displays a campus overview. NoticesPage combines the list/table presentation with search, category, and status filters. CategoriesPage provides category navigation and reusable presentation components.

## Algorithm

1. Read the available screen width.
2. Choose compact or wide navigation presentation.
3. Render the selected destination.
4. Accept search text and category/status/sort events.
5. Apply the selected conditions to the local notice collection.
6. Rebuild the visible list when state changes.

## Program and source code

The `Source Code/` folder contains focused copies for this review. The maintained implementation stays under the repository `lib/` and `test/` paths. See `Source Code/README.md` for the mapping.

## Output screenshots

Capture pending. No valid screenshot was available from the current automated Chrome renderer. See `Output/README.md`; no placeholder image is presented as output.

## Result

The interface adapts across screen sizes and notice browsing controls update the displayed local records.
