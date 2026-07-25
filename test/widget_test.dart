import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:alu_walla/main.dart';

void main() {
  testWidgets('dashboard exposes the three operational tiers', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AluWallaApp());
    await tester.pumpAndSettle();

    expect(find.text('Admin Command Center'), findsOneWidget);
    expect(find.text('Farm Procurement'), findsOneWidget);

    await tester.drag(find.byType(GridView), const Offset(0, -500));
    await tester.pumpAndSettle();

    expect(find.text('Distribution Center'), findsOneWidget);
    expect(find.text('Stall POS'), findsOneWidget);
  });
}
