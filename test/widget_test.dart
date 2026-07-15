
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
      group('Pruebas del Contador', () {

            testWidgets('El contador debe incrementarse', (WidgetTester tester) async {
                  await tester.pumpWidget(const MyApp());

                  expect(find.text('0'), findsOneWidget);

                  final incrementButton = find.widgetWithText(ElevatedButton, 'Incrementar');
                  expect(incrementButton, findsOneWidget);

                  await tester.tap(incrementButton);
                  await tester.pump();

                  expect(find.text('1'), findsOneWidget);
            });

            testWidgets('El contador debe decrementarse', (WidgetTester tester) async {
                  await tester.pumpWidget(const MyApp());

                  final incrementButton = find.widgetWithText(ElevatedButton, 'Incrementar');
                  await tester.tap(incrementButton);
                  await tester.tap(incrementButton);
                  await tester.pump();

                  expect(find.text('2'), findsOneWidget);

                  final decrementButton = find.widgetWithText(ElevatedButton, 'Decrementar');
                  await tester.tap(decrementButton);
                  await tester.pump();

                  expect(find.text('1'), findsOneWidget);
            });

            testWidgets('El contador debe resetearse', (WidgetTester tester) async {
                  await tester.pumpWidget(const MyApp());

                  final incrementButton = find.widgetWithText(ElevatedButton, 'Incrementar');
                  await tester.tap(incrementButton);
                  await tester.tap(incrementButton);
                  await tester.tap(incrementButton);
                  await tester.pump();

                  expect(find.text('3'), findsOneWidget);

                  final resetButton = find.widgetWithText(ElevatedButton, 'Resetear');
                  await tester.tap(resetButton);
                  await tester.pump();

                  expect(find.text('0'), findsOneWidget);
            });

            testWidgets('El contador no debe ser negativo', (WidgetTester tester) async {
                  await tester.pumpWidget(const MyApp());

                  final decrementButton = find.widgetWithText(ElevatedButton, 'Decrementar');
                  await tester.tap(decrementButton);
                  await tester.pump();

                  expect(find.text('0'), findsOneWidget);
            });
      });
}