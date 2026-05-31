import 'package:flutter_test/flutter_test.dart';

import 'package:test_aplication/main.dart';

void main() {
  testWidgets('shows lotti page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Users'), findsOneWidget);
  });
}
