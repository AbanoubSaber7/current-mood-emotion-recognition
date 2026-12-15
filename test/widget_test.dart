// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mood_app/main.dart';

void main() {
  testWidgets('app starts on the welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CurrentMoodApp());

    expect(find.text('GET STARTED'), findsOneWidget);
    final context = tester.element(find.text('GET STARTED'));
    expect(MaterialLocalizations.of(context), isNotNull);
    expect(tester.takeException(), isNull);
  });
}
