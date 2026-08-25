import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:alert_now/screens/send_alert_screen.dart';

void main() {
  testWidgets(
    'shows validation error on empty submit',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MaterialApp(
          home: SendAlertScreen(),
        ),
      );

      expect(
        find.text('Broadcast Alert'),
        findsOneWidget,
      );

      await tester.tap(
        find.text('Broadcast Alert'),
      );

      await tester.pump();

      expect(
        find.text('Required'),
        findsWidgets,
      );
    },
  );

  testWidgets(
    'allows valid alert submission',
    (WidgetTester tester) async {

      await tester.pumpWidget(
        const MaterialApp(
          home: SendAlertScreen(),
        ),
      );

      await tester.enterText(
        find.byType(TextFormField).at(0),
        'Fire Emergency',
      );

      await tester.enterText(
        find.byType(TextFormField).at(1),
        'Block A',
      );

      await tester.tap(
        find.text('Broadcast Alert'),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Send Alert'),
        findsOneWidget,
      );
    },
  );
}