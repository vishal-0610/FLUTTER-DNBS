# Experiment 5: Background Report Processing Using Dart Isolates

## Aim

To move notice report aggregation off the UI isolate and present the generated report in the Reports screen.

## Software requirements

- Flutter SDK and Dart SDK
- VS Code with Flutter and Dart extensions
- Chrome for Flutter Web review
- Existing DNBS project dependencies from `pubspec.yaml`

## Theory

Dart isolates have separate memory and communicate through messages. Flutter compute() runs a top-level or static computation with a message and returns a result, keeping CPU work away from UI event handling. For small demo data this is an architectural example; it does not guarantee a measurable speedup.

## Architecture and procedure

AppController prepares the notice input and invokes a report computation through compute(). The top-level worker creates a NoticeReport summary. ReportsPage presents counts and derived report data. Immutable serializable inputs and outputs keep the isolate boundary clear.

## Algorithm

1. Collect the current notice records.
2. Pass the serializable input to compute().
3. Aggregate notice counts in the worker function.
4. Return a NoticeReport result to the UI isolate.
5. Render the report summary in ReportsPage.

## Program and source code

The `Source Code/` folder contains focused copies for this review. The maintained implementation stays under the repository `lib/` and `test/` paths. See `Source Code/README.md` for the mapping.

## Output screenshots

Capture pending. No valid screenshot was available from the current automated Chrome renderer. See `Output/README.md`; no placeholder image is presented as output.

## Result

Notice report totals are computed through a background isolate path and displayed by the report screen.
