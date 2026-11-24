import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Элемент нижней навигационной панели.
class AppBottomBarItem {
  const AppBottomBarItem({
    required this.icon,
    required this.label,
    required this.index,
  });

  final IconData icon;
  final String label;
  final int index;
}

/// Нижняя навигационная панель из макета с центральной кнопкой создания игры.
///
/// Назначение: обеспечить переходы между разделами и выделить активный таб.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = const <AppBottomBarItem>[
      AppBottomBarItem(icon: Icons.bar_chart, label: 'Statistics', index: 0),
      AppBottomBarItem(
        icon: Icons.location_on_outlined,
        label: 'Discover',
        index: 1,
      ),
      AppBottomBarItem(icon: Icons.calendar_today, label: 'Schedule', index: 2),
      AppBottomBarItem(
        icon: Icons.chat_bubble_outline,
        label: 'Chat',
        index: 3,
      ),
      AppBottomBarItem(icon: Icons.person_outline, label: 'Profile', index: 4),
    ],
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppBottomBarItem> items;

  bool _isCenter(int index) => index == 2;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 80,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Row(children: items.map(_buildItem).toList(growable: false)),
      ),
    );
  }

  Widget _buildItem(AppBottomBarItem item) {
    final bool isSelected = item.index == currentIndex;
    final Color color = AppColors.white.withValues(alpha: isSelected ? 1 : 0.5);

    if (_isCenter(item.index)) {
      return Expanded(
        child: Semantics(
          button: true,
          selected: isSelected,
          label: item.label,
          child: InkWell(
            onTap: () => onTap(item.index),
            child: Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 3),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(item.icon, color: AppColors.white, size: 28),
              ),
            ),
          ),
        ),
      );
    }

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        label: item.label,
        child: InkWell(
          onTap: () => onTap(item.index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(item.icon, color: color),
              const SizedBox(height: 4),
              Text(
                item.label,
                style: AppTextStyles.caption2Bold.copyWith(
                  color: color,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
