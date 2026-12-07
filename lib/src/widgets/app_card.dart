import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Карточка раздела с градиентом, описанием и иконкой из макета.
///
/// Назначение: открыть основной сценарий раздела по нажатию.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.title,
    required this.description,
    this.icon,
    this.illustration,
    this.onTap,
    this.enabled = true,
  });

  final String title;
  final String description;

  /// Иконка-заглушка, если не передана готовая иллюстрация.
  final IconData? icon;

  /// Иллюстрация из макета (например, PNG-ассет).
  final Widget? illustration;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: enabled && onTap != null,
      enabled: enabled,
      label: title,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool compact = constraints.maxWidth < 420;
            final Widget content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  title,
                  style: AppTextStyles.title3Semibold.copyWith(
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: AppTextStyles.captionRegular.copyWith(
                    color: AppColors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 16),
                const Icon(Icons.arrow_forward, color: AppColors.white),
              ],
            );
            final double visualSize = compact ? 72 : 100;
            final Widget visual = illustration == null
                ? Icon(
                    icon ?? Icons.arrow_forward,
                    size: compact ? 52 : 76,
                    color: AppColors.white.withValues(alpha: 0.8),
                  )
                : SizedBox(
                    width: visualSize,
                    height: visualSize,
                    child: FittedBox(fit: BoxFit.contain, child: illustration),
                  );
            return Container(
              width: double.infinity,
              padding: EdgeInsets.all(compact ? 16 : 20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(child: content),
                  const SizedBox(width: 8),
                  visual,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
