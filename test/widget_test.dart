// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zrex_assignment/main.dart';

void main() {
  testWidgets('App renders Instagram home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const InstagramClone());
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Instagram'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/icons/Home_icon.png',
      ),
      findsOneWidget,
    );
  });
}
