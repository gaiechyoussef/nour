import 'package:flutter_test/flutter_test.dart';
import 'package:nour_work_safety/main.dart';

void main() {
  testWidgets('login page renders', (tester) async {
    await tester.pumpWidget(const NourApp());
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
