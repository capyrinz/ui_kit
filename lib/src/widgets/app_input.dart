import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Поле ввода с состояниями из макета: по умолчанию, фокус, ошибка, disabled.
///
/// Назначение: инкапсулировать стиль и валидацию текстового ввода.
///
/// Дата создания: 14-11-2026
/// Автор создания: 7
class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    required this.hintText,
    this.errorText,
    this.controller,
    this.obscureText = false,
    this.validator,
    this.suffixIcon,
    this.labelText,
    this.helperText,
    this.onChanged,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
  });

  final String hintText;
  final String? errorText;
  final TextEditingController? controller;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final String? labelText;
  final String? helperText;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int maxLines;

  /// Цвет нижней линии зависит от ошибки и доступности поля.
  Color get _lineColor {
    if (!enabled) return AppColors.inputStroke;
    return errorText == null ? AppColors.inputStroke : AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool compact = constraints.maxWidth < 360;
        return Semantics(
          textField: true,
          enabled: enabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextFormField(
                controller: controller,
                obscureText: obscureText,
                validator: validator,
                onChanged: onChanged,
                enabled: enabled,
                keyboardType: keyboardType,
                textInputAction: textInputAction,
                maxLines: maxLines,
                style: AppTextStyles.textRegular,
                decoration: InputDecoration(
                  hintText: hintText,
                  labelText: labelText,
                  helperText: helperText,
                  hintStyle: AppTextStyles.textRegular.copyWith(
                    color: AppColors.placeholder,
                    fontSize: compact ? 14 : 16,
                  ),
                  suffixIcon: suffixIcon,
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: _lineColor, width: 1.5),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _lineColor, width: 1.5),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary, width: 2),
                  ),
                  errorBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.error, width: 1.5),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: compact ? 10 : 12,
                  ),
                ),
              ),
              if (errorText != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    errorText!,
                    style: AppTextStyles.caption2Regular.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
