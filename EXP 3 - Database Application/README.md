# Experiment 3: Local Database Application and Notice CRUD

## Aim

To implement persistent local notice storage and demonstrate create, read, update, and delete operations through the Flutter interface.

## Software requirements

- Flutter SDK and Dart SDK
- VS Code with Flutter and Dart extensions
- Chrome for Flutter Web review
- Existing DNBS project dependencies from `pubspec.yaml`

## Theory

A repository boundary separates screens from persistence. NoticeDatabase wraps SQLite through sqflite, maps rows to Notice models, and exposes CRUD methods. AppController coordinates the repository and UI state. This phase is local-first; a server API and MongoDB adapter can replace or complement the repository in a later integration phase.

## Architecture and procedure

Notice defines a typed record. NoticeDatabase initializes schema and sample records, then provides insert, list, update, and delete operations. AddNoticePage validates the form and submits create or edit. AppController refreshes app state after writes. The database test exercises persistence behavior.

## Algorithm

1. Initialize the SQLite database and notice table.
2. Load local records into controller state.
3. Validate notice form fields.
4. Insert a new row or update an existing row.
5. Refresh state and display the changed notice.
6. Delete selected records and refresh the list.

## Program and source code

The `Source Code/` folder contains focused copies for this review. The maintained implementation stays under the repository `lib/` and `test/` paths. See `Source Code/README.md` for the mapping.

## Output screenshots

Capture pending. No valid screenshot was available from the current automated Chrome renderer. See `Output/README.md`; no placeholder image is presented as output.

## Result

The notice feature uses local SQLite persistence and supports the CRUD workflow. Backend integration is not claimed as implemented.
