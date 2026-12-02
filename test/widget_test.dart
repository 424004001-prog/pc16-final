import 'package:flutter_test/flutter_test.dart';
import 'package:mobdev_final/main.dart';

void main() {
  testWidgets('URide app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const URideApp());
    expect(find.text('Get Started'), findsOneWidget);
  });
}