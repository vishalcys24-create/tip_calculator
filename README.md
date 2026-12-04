# Tip Calculator (Flutter)

A responsive Flutter bill and tip calculator with live results.

## Features
- Numeric bill input using `TextField`
- Safe parsing with `double.tryParse`; invalid or empty input becomes zero
- Tip slider from 0% to 30%
- People counter with plus/minus buttons (minimum 1)
- Live tip, total, tip-per-person, and total-per-person calculations
- Currency values formatted to two decimal places

## Run
Install Flutter, then run from this folder:

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter test
```

Required example: bill 1000, tip 10%, 4 people. Tip = 100.00, total = 1100.00, total per person = **275.00**.

## Structure
```text
tip_calculator/
├── lib/main.dart
├── test/widget_test.dart
├── pubspec.yaml
└── README.md
```

The supplied learner guide also asks for a DartPad link, a screenshot showing a sample calculation, and the test results. This ZIP provides the source project; create those submission items after running and checking the app.
