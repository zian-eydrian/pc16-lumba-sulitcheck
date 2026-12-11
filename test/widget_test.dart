import 'package:flutter_test/flutter_test.dart';
import 'package:sulitcheck/main.dart';

void main() {
  testWidgets('SulitCheck loads its dashboard successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SulitCheckApp());

    expect(find.text('SulitCheck'), findsOneWidget);
    expect(find.text('Preparing your shopping experience...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Shopper!'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Recent Comparisons'), findsOneWidget);
  });
}
