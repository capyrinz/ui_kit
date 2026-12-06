# ui_kit

Независимая Flutter-библиотека UI-компонентов по макету Figma. Имеет собственную версию по semver и отдельный проект StoryBook в `example/`.

## Состав

- `AppColors`, `AppTextStyles`, `AppTheme` — цвета, типографика Poppins и `ThemeData`.
- `AppButton` — состояния enabled/disabled/loading.
- `AppInput` — состояния по умолчанию, фокус, ошибка и disabled; поддержка валидатора и suffix icon.
- `AppSelect` — выбор значения через bottom sheet.
- `AppPagination`, `AppCard`, `AppBottomBar`, `AppTimer`, `AppCheckbox` — компоненты экранов приложения.
- `AppCard` поддерживает как системную иконку, так и готовую PNG-иллюстрацию через параметр `illustration`.

## Использование

```dart
import 'package:ui_kit/ui_kit.dart';

MaterialApp(
  theme: AppTheme.light,
  home: Scaffold(
    body: AppButton(text: 'Start', onPressed: () {}),
  ),
);
```

## StoryBook

Отдельный проект находится в `example/`. Он показывает все состояния компонентов и подключает библиотеку через path dependency.

```bash
cd example
flutter pub get
flutter run
```

## Тесты

```bash
flutter test
```

## Версия

`1.0.0` — выпуск UIKit с темой Figma, состояниями компонентов, StoryBook и тестами.
