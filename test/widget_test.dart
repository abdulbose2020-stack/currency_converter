import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:currency_converter/main.dart';

void main() {
  Future<void> pumpConverter(WidgetTester tester) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.view.setPhysicalSize(const Size(800, 1200));
    await tester.view.setDevicePixelRatio(1);
    await tester.pumpWidget(const MyApp());
  }

  Future<void> enterAmount(WidgetTester tester, String amount) async {
    await tester.ensureVisible(find.byType(TextField));
    await tester.enterText(find.byType(TextField), amount);
  }

  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, label));
    await tester.tap(find.widgetWithText(ElevatedButton, label));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the converter with USD to NGN selected by default', (tester) async {
    await pumpConverter(tester);

    expect(find.text('Currency Converter'), findsOneWidget);
    expect(find.text('Amount (USD)'), findsOneWidget);
    expect(find.text('USD'), findsWidgets);
    expect(find.text('NGN'), findsWidgets);
  });

  testWidgets('converts USD to NGN using the configured demo rate', (tester) async {
    await pumpConverter(tester);

    await enterAmount(tester, '1');
    await tapButton(tester, 'Convert');

    expect(find.text('1,350.00'), findsOneWidget);
  });

  testWidgets('swaps the selected currencies before converting', (tester) async {
    await pumpConverter(tester);

    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pumpAndSettle();

    expect(find.text('Amount (NGN)'), findsOneWidget);
    await enterAmount(tester, '1');
    await tapButton(tester, 'Convert');

    expect(find.text('1.00'), findsOneWidget);
  });

  testWidgets('shows validation feedback when the amount is empty', (tester) async {
    await pumpConverter(tester);

    await tapButton(tester, 'Convert');

    expect(find.text('Please enter a valid number.'), findsOneWidget);
  });

  testWidgets('clear empties the amount and resets the result', (tester) async {
    await pumpConverter(tester);

    await enterAmount(tester, '2');
    await tapButton(tester, 'Convert');
    expect(find.text('2,700.00'), findsOneWidget);

    await tapButton(tester, 'Clear');

    expect(find.text('0.00'), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
  });
}
