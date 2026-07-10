import 'package:flutter_test/flutter_test.dart';

import 'package:mascan_travel/main.dart';

void main() {
  testWidgets('shows home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Current Location'), findsOneWidget);
    expect(find.text('Tashkent'), findsOneWidget);
  });
}
