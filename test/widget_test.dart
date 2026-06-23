import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_royale/main.dart';

void main() {
  testWidgets('App renders home screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const QuizRoyaleApp());
    await tester.pump();
    expect(find.text('QUIZ ROYALE'), findsWidgets);
  });
}
