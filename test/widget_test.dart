import 'package:flutter_test/flutter_test.dart';

import 'package:cadenza/main.dart';

void main() {
  testWidgets('Home screen navigates to the quiz', (WidgetTester tester) async {
    await tester.pumpWidget(const CadenzaApp());

    // Home screen shows the title and Begin button.
    expect(find.text('Cadenza'), findsOneWidget);
    expect(find.text('Begin'), findsOneWidget);

    // Tapping Begin opens the first quiz question.
    await tester.tap(find.text('Begin'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Question 1 of'), findsOneWidget);
  });
}
