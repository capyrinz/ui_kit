import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

/// Точка входа StoryBook-приложения библиотеки ui_kit.
///
/// Назначение: визуально показать все компоненты и их состояния из макета.
///
/// Дата создания: 24-11-2026
/// Автор создания: 7
void main() => runApp(const StoryBookApp());

/// Корневой виджет StoryBook с темой UIKit.
///
/// Дата создания: 24-11-2026
/// Автор создания: 7
class StoryBookApp extends StatelessWidget {
  const StoryBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UIKit StoryBook',
      theme: AppTheme.light,
      home: const StoryBookPage(),
    );
  }
}

/// Страница с визуальным перечнем компонентов и состояний.
///
/// Дата создания: 24-11-2026
/// Автор создания: 7
class StoryBookPage extends StatefulWidget {
  const StoryBookPage({super.key});

  @override
  State<StoryBookPage> createState() => _StoryBookPageState();
}

class _StoryBookPageState extends State<StoryBookPage> {
  String? _selectedCategory;
  bool _checkboxValue = true;
  int _paginationIndex = 0;
  int _bottomIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UIKit StoryBook'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _section('Colors', _buildColors()),
            _section('Typography', _buildTypography()),
            _section('Buttons', _buildButtons()),
            _section('Inputs', _buildInputs()),
            _section('Select + BottomSheet', _buildSelect()),
            _section('Checkbox', _buildCheckbox()),
            _section('Pagination', _buildPagination()),
            _section('Card', _buildCard()),
            _section('Timer', const AppTimer(time: '01:23')),
            _section('BottomBar', _buildBottomBar()),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomBar(
        currentIndex: _bottomIndex,
        onTap: (int index) => setState(() => _bottomIndex = index),
      ),
    );
  }

  Widget _section(String title, Widget child) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: AppTextStyles.title3Semibold),
        const SizedBox(height: 12),
        child,
      ],
    ),
  );

  Widget _buildColors() => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: <Widget>[
      _colorBox(AppColors.primary, 'primary'),
      _colorBox(AppColors.accent, 'accent'),
      _colorBox(AppColors.error, 'error'),
      _colorBox(AppColors.success, 'success'),
      _colorBox(AppColors.black, 'black'),
      _colorBox(AppColors.inputStroke, 'inputStroke'),
    ],
  );

  Widget _colorBox(Color color, String label) => Container(
    width: 96,
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      label,
      style: AppTextStyles.caption2Bold.copyWith(color: AppColors.white),
    ),
  );

  Widget _buildTypography() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const <Widget>[
      Text('Title 1', style: AppTextStyles.title1Semibold),
      Text('Title 2', style: AppTextStyles.title2Semibold),
      Text('Text', style: AppTextStyles.textRegular),
      Text('Caption', style: AppTextStyles.captionRegular),
    ],
  );

  Widget _buildButtons() => const Column(
    children: <Widget>[
      AppButton(text: 'Enabled'),
      SizedBox(height: 12),
      AppButton(text: 'Disabled', state: AppButtonState.disabled),
      SizedBox(height: 12),
      AppButton(text: 'Loading', state: AppButtonState.loading),
    ],
  );

  Widget _buildInputs() => const Column(
    children: <Widget>[
      AppInput(hintText: 'Default'),
      SizedBox(height: 12),
      AppInput(hintText: 'With error', errorText: 'Некорректное значение'),
      SizedBox(height: 12),
      AppInput(
        hintText: 'With label and helper',
        labelText: 'Label',
        helperText: 'Подсказка под полем',
      ),
      SizedBox(height: 12),
      AppInput(hintText: 'Disabled', enabled: false),
    ],
  );

  Widget _buildSelect() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      AppSelect(
        hintText: 'Category',
        sheetTitle: 'Choose category',
        selectedValue: _selectedCategory,
        items: const <String>['Image Puzzle', 'Circle Puzzle'],
        onSelected: (String value) => setState(() => _selectedCategory = value),
      ),
      const SizedBox(height: 12),
      AppSelect(
        hintText: 'Disabled',
        items: const <String>['Image Puzzle', 'Circle Puzzle'],
        onSelected: (String value) {},
        enabled: false,
      ),
      const SizedBox(height: 12),
      const Text(
        'BottomSheet: открывается по тапу на Select. '
        'Внутри есть заголовок, список вариантов, отметка выбранного и закрытие по тапу/свайпу.',
        style: AppTextStyles.captionRegular,
      ),
      const SizedBox(height: 12),
      Builder(
        builder: (BuildContext context) => OutlinedButton(
          onPressed: () => showModalBottomSheet<void>(
            context: context,
            backgroundColor: AppColors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (BuildContext context) => SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.inputStroke,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'BottomSheet preview',
                      style: AppTextStyles.title3Semibold,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Компонент используется Select для выбора категории.',
                      style: AppTextStyles.textRegular,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: 'Close',
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          child: const Text('Open BottomSheet preview'),
        ),
      ),
    ],
  );

  Widget _buildCheckbox() => Column(
    children: <Widget>[
      AppCheckbox(
        value: _checkboxValue,
        label: 'Remind me 1 hour before',
        onChanged: (bool? value) =>
            setState(() => _checkboxValue = value ?? false),
      ),
      const SizedBox(height: 12),
      const AppCheckbox(value: false, label: 'Unchecked'),
      const SizedBox(height: 12),
      const AppCheckbox(value: true, label: 'Disabled', enabled: false),
    ],
  );

  Widget _buildPagination() => AppPagination(
    currentIndex: _paginationIndex,
    count: 3,
    onPageSelected: (int index) => setState(() => _paginationIndex = index),
  );

  Widget _buildCard() => const Column(
    children: <Widget>[
      AppCard(
        title: 'Schedule',
        description: 'Create a game and invite players.',
        icon: Icons.calendar_month,
      ),
      SizedBox(height: 12),
      AppCard(
        title: 'Disabled',
        description: 'Card without action.',
        icon: Icons.block,
        enabled: false,
      ),
    ],
  );

  Widget _buildBottomBar() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      const Text(
        'Schedule (center) shows bump. Other tabs: no bump, selected label becomes bolder.',
        style: AppTextStyles.captionRegular,
      ),
      const SizedBox(height: 12),
      ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: AppColors.white,
          child: AppBottomBar(
            currentIndex: _bottomIndex,
            onTap: (int index) => setState(() => _bottomIndex = index),
          ),
        ),
      ),
    ],
  );
}
