import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:final_project/widgets/state_views.dart';
void main() {
  testWidgets('ErrorView shows the message and calls onRetry', (tester) async {
    var retried = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorView(
            message: 'No internet connection.',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('No internet connection.'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}