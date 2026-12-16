import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

CustomPainter barPainter(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((CustomPaint paint) => paint.painter)
    .whereType<CustomPainter>()
    .singleWhere(
      (CustomPainter painter) =>
          painter.runtimeType.toString().contains('_BarPainter'),
    );

void main() {
  test('AppTheme использует токены UIKit', () {
    expect(
      AppTheme.light.textTheme.bodyLarge?.fontFamily,
      AppTextStyles.fontFamily,
    );
    expect(AppColors.primary, const Color(0xFFFF3B64));
  });

  testWidgets('AppButton активна и вызывает callback', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    await tester.pumpWidget(
      wrap(AppButton(text: 'Start', onPressed: () => taps++)),
    );

    await tester.tap(find.text('Start'));
    expect(taps, 1);
  });

  testWidgets('AppButton disabled не вызывает callback', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    await tester.pumpWidget(
      wrap(const AppButton(text: 'Blocked', state: AppButtonState.disabled)),
    );

    await tester.tap(find.text('Blocked'));
    expect(taps, 0);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('AppButton loading показывает индикатор', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      wrap(const AppButton(text: 'Wait', state: AppButtonState.loading)),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('AppInput отображает ошибку и обрабатывает ввод', (
    WidgetTester tester,
  ) async {
    final TextEditingController controller = TextEditingController();
    String? changed;
    await tester.pumpWidget(
      wrap(
        AppInput(
          hintText: 'Email',
          errorText: 'Некорректный email',
          controller: controller,
          onChanged: (String value) => changed = value,
        ),
      ),
    );

    expect(find.text('Некорректный email'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'name@domenname.ru');
    expect(changed, 'name@domenname.ru');
  });

  testWidgets('AppSelect открывает bottom sheet и возвращает выбор', (
    WidgetTester tester,
  ) async {
    String? selected;
    await tester.pumpWidget(
      wrap(
        AppSelect(
          hintText: 'Category',
          items: const <String>['Image', 'Circle'],
          onSelected: (String value) => selected = value,
        ),
      ),
    );

    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Circle'));
    await tester.pumpAndSettle();

    expect(selected, 'Circle');
  });

  testWidgets('AppCheckbox переключает значение', (WidgetTester tester) async {
    bool? value;
    await tester.pumpWidget(
      wrap(
        AppCheckbox(
          value: false,
          label: 'Notify',
          onChanged: (bool? next) => value = next,
        ),
      ),
    );

    await tester.tap(find.text('Notify'));
    expect(value, isTrue);
  });

  testWidgets('AppPagination выделяет текущую страницу', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      wrap(const AppPagination(currentIndex: 1, count: 3)),
    );

    expect(find.byType(AnimatedContainer), findsNWidgets(3));
    final double inactiveWidth = tester
        .getSize(find.byType(AnimatedContainer).at(0))
        .width;
    final double activeWidth = tester
        .getSize(find.byType(AnimatedContainer).at(1))
        .width;
    expect(activeWidth, greaterThan(inactiveWidth));
  });

  testWidgets('AppBottomBar передает индекс нажатого таба', (
    WidgetTester tester,
  ) async {
    int? tapped;
    await tester.pumpWidget(
      wrap(AppBottomBar(currentIndex: 2, onTap: (int index) => tapped = index)),
    );

    await tester.tap(find.text('Statistics'));
    expect(tapped, 0);
  });

  testWidgets('AppBottomBar сохраняет подпись активной вкладки и safe area', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(
            size: Size(400, 800),
            viewPadding: EdgeInsets.only(bottom: 24),
          ),
          child: Scaffold(
            body: AppBottomBar(currentIndex: 1, onTap: (int index) {}),
          ),
        ),
      ),
    );

    expect(find.text('Discover'), findsOneWidget);
    expect(
      tester.getSize(find.byType(AppBottomBar)).height,
      greaterThanOrEqualTo(136),
    );
  });

  testWidgets(
    'AppBottomBar сохраняет арку над Schedule при переключении вкладок',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(AppBottomBar(currentIndex: 1, onTap: (int index) {})),
      );
      final double discoverX =
          (barPainter(tester) as dynamic).activeX as double;

      await tester.pumpWidget(
        wrap(AppBottomBar(currentIndex: 4, onTap: (int index) {})),
      );
      final double profileX = (barPainter(tester) as dynamic).activeX as double;

      expect(profileX, closeTo(discoverX, 0.001));
      expect(
        discoverX,
        closeTo(tester.getSize(find.byType(AppBottomBar)).width / 2, 0.001),
      );
    },
  );

  testWidgets('AppCard и AppTimer отображают данные и реагируют на тап', (
    WidgetTester tester,
  ) async {
    int taps = 0;
    await tester.pumpWidget(
      wrap(
        Column(
          children: <Widget>[
            AppCard(
              title: 'Schedule',
              description: 'Create game',
              icon: Icons.calendar_month,
              onTap: () => taps++,
            ),
            const AppTimer(time: '01:23'),
          ],
        ),
      ),
    );

    expect(find.text('01:23'), findsOneWidget);
    await tester.tap(find.text('Schedule'));
    expect(taps, 1);
  });
}
