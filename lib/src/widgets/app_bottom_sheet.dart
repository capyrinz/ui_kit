import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Переиспользуемый компонент BottomSheet из UIKit.
///
/// Назначение: единый контейнер нижнего листа с ручкой, заголовком и контентом.
///
/// Дата создания: 12-12-2026
/// Автор создания: 7
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    required this.title,
    required this.child,
    this.showHandle = true,
  });

  final String title;
  final Widget child;
  final bool showHandle;

  /// Показывает UIKit BottomSheet поверх текущего экрана.
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: AppColors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) =>
          AppBottomSheet(title: title, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (showHandle)
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.inputStroke,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            if (showHandle) const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.title3Semibold,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Divider(color: AppColors.cardStroke, height: 1),
            const SizedBox(height: 8),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}
