import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Тема приложения, собранная из токенов UIKit.
///
/// Назначение: единый источник истины для ThemeData, чтобы приложение и
/// StoryBook использовали одинаковые цвета и типографику.
///
/// Дата создания: 24-11-2026
/// Автор создания: 7
class AppTheme {
  AppTheme._();

  /// Светлая тема по макету Figma.
  static ThemeData get light {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      error: AppColors.error,
      surface: AppColors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppTextStyles.fontFamily,
      scaffoldBackgroundColor: AppColors.white,
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.title1ExtraBold,
        displayMedium: AppTextStyles.title2ExtraBold,
        titleLarge: AppTextStyles.title3Semibold,
        bodyLarge: AppTextStyles.textRegular,
        bodyMedium: AppTextStyles.captionRegular,
        labelSmall: AppTextStyles.caption2Regular,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: AppTextStyles.textRegular,
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
