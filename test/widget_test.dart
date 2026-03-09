import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bmi/main.dart';

void main() {
  testWidgets('BMI is calculated and shown with category', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField).at(0), '170');
    await tester.enterText(find.byType(TextField).at(1), '65');
    await tester.tap(find.text('Calculate BMI'));
    await tester.pump();

    expect(find.text('Your BMI: 22.5'), findsOneWidget);
    expect(find.text('Category: Normal'), findsOneWidget);
  });
}
