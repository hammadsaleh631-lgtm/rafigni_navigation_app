// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/filter_capsule.dart';

void main() {
  testWidgets('FilterCapsule widget test', (WidgetTester tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ScreenUtilInit(
            designSize: const Size(360, 860),
            builder: (context, child) => FilterCapsule(
              label: 'Test Label',
              isSelected: true,
              onTap: () => tapped = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Test Label'), findsOneWidget);
    await tester.tap(find.text('Test Label'));
    expect(tapped, isTrue);
  });
}
