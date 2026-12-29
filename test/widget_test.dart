import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_app/main.dart';

void main() {
  testWidgets('Warmup app loads', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: WarmupTodoPage()),
    );
    expect(find.text('Flutter Warmup'), findsOneWidget);
  });
}