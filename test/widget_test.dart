import 'package:flutter_test/flutter_test.dart';

import 'package:lymio_app/main.dart';

void main() {
  testWidgets('App starts with LymioApp', (WidgetTester tester) async {
    await tester.pumpWidget(const LymioApp());
    expect(find.byType(LymioApp), findsOneWidget);
  });
}
