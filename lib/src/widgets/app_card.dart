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
    required this.icon,
    this.onTap,
    this.enabled = true,
  });

  final String title;
  final String description;
  final IconData icon;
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
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                icon,
                size: 70,
                color: AppColors.white.withValues(alpha: 0.8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
