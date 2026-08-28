import 'package:flutter_test/flutter_test.dart';

import 'package:alu_walla/main.dart';

void main() {
  testWidgets('login shell shows Alu Walla branding', (WidgetTester tester) async {
    await tester.pumpWidget(const AluWallaApp());
    await tester.pump();

    expect(find.text('Alu Walla'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Facebook'), findsOneWidget);
  });
}
