import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tag_widget/tag_widget.dart';

void main() {
  testWidgets('TagWidget renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: TagWidget(
            label: 'Test Tag',
          ),
        ),
      ),
    );

    expect(find.text('Test Tag'), findsOneWidget);
  });
}