import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  group('Unit Tests: Function Calculation', () {
    test('Function calculates y = (x+3)*(4-x) correctly', () {
      final calculator = FunctionCalculator();

      expect(calculator.calculate(0), 12.0);

      expect(calculator.calculate(1), 12.0);

      expect(calculator.calculate(4), 0.0);

      expect(calculator.calculate(-3), 0.0);

      expect(calculator.calculate(2), 10.0);
    });
  });

  group('Widget Tests: UI Elements', () {
    testWidgets('Verify App Title Text Pattern', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      final titleFinder = find.text("IPZ-31: Maksym's last Flutter App");

      expect(titleFinder, findsOneWidget);
    });

    testWidgets('Verify FloatingActionButton icon', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);

      final iconFinder = find.descendant(
        of: fabFinder,
        matching: find.byIcon(Icons.add),
      );

      expect(iconFinder, findsOneWidget);
    });

    testWidgets('Verify Counter Increment Step', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('0'), findsOneWidget);
      expect(find.text('1'), findsNothing);

      await tester.tap(find.byType(FloatingActionButton));

      await tester.pump();

      expect(find.text('0'), findsNothing);
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();

      expect(find.text('2'), findsOneWidget);
    });
  });
}