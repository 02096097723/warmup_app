import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_app/main.dart';

void main() {
  testWidgets('Warmup app loads', (tester) async {
    await tester.pumpWidget(const WarmupApp());
    // ໜ້າຫຼັກມຸ້ນລາຍການ Todo.
    expect(find.text('ເພີ່ມລາຍການ...'), findsOneWidget);
    // ມີ NavigationBar 3 ໜ້າ.
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
