import 'package:flutter_test/flutter_test.dart';
import 'package:story_world/main.dart';

void main() {
  testWidgets('Story World app loads', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Story World'), findsOneWidget);
  });
}
