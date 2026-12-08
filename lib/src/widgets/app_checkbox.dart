import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Кастомный виджет чекбокса, реализующий дизайн из макета.
///
/// Назначение: отобразить бинарное состояние и вернуть изменение наверх.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    this.onChanged,
    this.label,
    this.enabled = true,
  });

  final bool value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final bool enabled;

  /// Создаёт заливку и обводку для текущего состояния.
  BoxDecoration get _decoration => BoxDecoration(
    color: value ? AppColors.primary : Colors.transparent,
    borderRadius: BorderRadius.circular(6),
    border: Border.all(
      color: !enabled
          ? AppColors.inputStroke
          : value
          ? AppColors.primary
          : AppColors.inputStroke,
      width: 2,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final Widget box = Container(
      width: 24,
      height: 24,
      decoration: _decoration,
      child: value
          ? const Icon(Icons.check, size: 18, color: AppColors.white)
          : null,
    );

    final Widget content = label == null
        ? box
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              box,
              const SizedBox(width: 8),
              Text(
                label!,
                style: AppTextStyles.captionRegular.copyWith(
                  color: enabled ? AppColors.black : AppColors.description,
                ),
              ),
            ],
          );

    return Semantics(
      checked: value,
      enabled: enabled,
      child: InkWell(
        onTap: enabled ? () => onChanged?.call(!value) : null,
        child: content,
      ),
    );
  }
}
