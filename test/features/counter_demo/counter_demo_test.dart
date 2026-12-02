// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:grab/features/counter_demo/presentation/counter_demo_app.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CounterDemoApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Changes the theme and keeps the counter', (tester) async {
    await tester.pumpWidget(const CounterDemoApp());
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    final counter = find.text('1');
    expect(Theme.of(tester.element(counter)).brightness, Brightness.light);

    await tester.tap(find.byTooltip('Change theme'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark blue'));
    await tester.pumpAndSettle();

    expect(counter, findsOneWidget);
    expect(Theme.of(tester.element(counter)).brightness, Brightness.dark);
  });

  testWidgets('Resets the counter to zero', (tester) async {
    await tester.pumpWidget(const CounterDemoApp());

    final resetButton = find.widgetWithText(OutlinedButton, 'Reset');
    final incrementButton = find.byTooltip('Increment');
    expect(tester.widget<OutlinedButton>(resetButton).onPressed, isNull);

    await tester.tap(incrementButton);
    await tester.tap(incrementButton);
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(resetButton);
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(tester.widget<OutlinedButton>(resetButton).onPressed, isNull);
  });
}
