import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon/app/app.dart';

/// Day 1 check: the app starts and shows the start screen.
/// (Replaced on Day 2 with tests for the sign-in screens.)
void main() {
  testWidgets('the app starts and shows Sukoon', (tester) async {
    await tester.pumpWidget(const SukoonApp());

    expect(find.text('Sukoon'), findsOneWidget);
    expect(find.text('Day 1 complete: the app runs.'), findsOneWidget);
  });
}