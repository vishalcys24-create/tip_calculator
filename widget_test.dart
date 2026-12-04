import 'package:flutter_test/flutter_test.dart';
import 'package:tip_calculator/main.dart';

void main() {
  testWidgets('Example calculation: 1000, 10 percent, 4 people = 275',
      (tester) async {
    await tester.pumpWidget(const TipCalculatorApp());
    await tester.enterText(find.byKey(const Key('billField')), '1000');
    await tester.pump();
    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byKey(const Key('increasePeople')));
    }
    await tester.pump();
    expect(find.text('₹275.00'), findsOneWidget);
  });
}
