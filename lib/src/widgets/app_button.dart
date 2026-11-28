import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Состояния кнопки UIKit.
enum AppButtonState { enabled, disabled, loading }

/// Кастомный виджет кнопки, реализующий дизайн и состояния из макета.
///
/// Назначение: отобразить основное действие экрана и запретить повторные
/// нажатия в состояниях disabled/loading.
///
/// Дата создания: 14-11-2026
/// Автор создания: 7
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.state = AppButtonState.enabled,
    this.semanticsLabel,
  });

  final String text;
  final VoidCallback? onPressed;
  final AppButtonState state;
  final String? semanticsLabel;

  /// Возвращает доступный для нажатия callback только в состоянии enabled.
  VoidCallback? get _callback =>
      state == AppButtonState.enabled ? onPressed : null;

  Color get _backgroundColor => switch (state) {
    AppButtonState.enabled => AppColors.primary,
    AppButtonState.disabled => AppColors.primary.withValues(alpha: 0.5),
    AppButtonState.loading => AppColors.primary,
  };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool compact = constraints.maxWidth < 360;
        return Semantics(
          button: true,
          enabled: _callback != null,
          label: semanticsLabel ?? text,
          child: ElevatedButton(
            onPressed: _callback,
            style: ElevatedButton.styleFrom(
              backgroundColor: _backgroundColor,
              disabledBackgroundColor: _backgroundColor,
              minimumSize: Size(double.infinity, compact ? 52 : 56),
              padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 24),
              shape: const StadiumBorder(),
              elevation: 0,
            ),
            child: state == AppButtonState.loading
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    text,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.textMedium.copyWith(
                      color: AppColors.white,
                      fontSize: compact ? 16 : 18,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
