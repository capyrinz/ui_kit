import 'package:flutter/material.dart';

/// Класс содержит цветовую палитру приложения согласно макету Figma.
///
/// Назначение: единый источник истины для цветов и градиентов UIKit.
///
/// Дата создания: 14-11-2026
/// Автор создания: 7
class AppColors {
  AppColors._();

  /// Основной синий акцент из типографики макета.
  static const Color accent = Color(0xFF2074F2);

  /// Неактивный синий акцент.
  static const Color accentInactive = Color(0xFFC5D2FF);

  /// Основной тёмный цвет текста.
  static const Color black = Color(0xFF000000);

  /// Светлый фон.
  static const Color white = Color(0xFFFFFFFF);

  /// Цвет ошибки.
  static const Color error = Color(0xFFFF4646);

  /// Цвет успешного состояния.
  static const Color success = Color(0xFF00B412);

  /// Фон поля ввода.
  static const Color inputBg = Color(0xFFF7F7FA);

  /// Линия поля ввода.
  static const Color inputLine = Color(0xFFFF3B64);

  /// Иконка поля ввода.
  static const Color inputIcon = Color(0xFFBFC7D1);

  /// Цвет placeholder-текста.
  static const Color placeholder = Color(0xFF98989A);

  /// Цвет второстепенного текста.
  static const Color description = Color(0xFF8787A1);

  /// Серый второстепенный текст из макета.
  static const Color secondary = Color(0xFFA0A0A0);

  /// Линия карточки.
  static const Color cardLine = Color(0xFFF2F2F2);

  /// Основной розовый брендовый цвет.
  static const Color primary = Color(0xFFFF3B64);

  /// Градиент для кнопок, карточек и фонов из макета Figma.
  static const LinearGradient primaryGradient = LinearGradient(
    colors: <Color>[Color(0xFFFF3B64), Color(0xFFE02A52)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
