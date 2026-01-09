import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:final_dev/main.dart';

void main() {
  testWidgets('EduConnect app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const EduConnectApp());

    // Pump frames to allow the splash screen to render
    await tester.pump();

    // Verify that the splash screen appears
    expect(find.text('EduConnect'), findsOneWidget);
    expect(find.text('Learn Anywhere, Anytime'), findsOneWidget);
    expect(find.byIcon(Icons.school), findsOneWidget);
  });
}