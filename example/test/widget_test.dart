import 'package:flutter_test/flutter_test.dart';

import 'package:storybook/main.dart';

void main() {
  testWidgets('StoryBook отображает витрину компонентов', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StoryBookApp());

    expect(find.text('UIKit StoryBook'), findsWidgets);
    expect(find.text('Buttons'), findsOneWidget);
    expect(find.text('Inputs'), findsOneWidget);
    expect(find.text('Enabled'), findsOneWidget);
  });
}
