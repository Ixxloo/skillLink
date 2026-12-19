import 'package:flutter_test/flutter_test.dart';

import 'package:flutterproject/main.dart';

void main() {
  testWidgets('SkillLink welcome screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const SkillLinkApp());

    expect(find.text('Welcome to SkillLink'), findsOneWidget);
    expect(find.text('Login / Sign Up'), findsOneWidget);
    expect(find.text('Explore as Guest'), findsOneWidget);
  });
}
