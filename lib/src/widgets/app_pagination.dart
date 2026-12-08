import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Кастомный компонент пагинации (точечные индикаторы), как на макете.
///
/// Назначение: показать текущую страницу онбординга и допустимо обработать тап.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppPagination extends StatelessWidget {
  const AppPagination({
    super.key,
    required this.currentIndex,
    required this.count,
    this.onPageSelected,
  });

  final int currentIndex;
  final int count;
  final ValueChanged<int>? onPageSelected;

  /// Возвращает индекс в границах списка, чтобы не выйти за [count].
  int get _safeIndex {
    if (count <= 0) return 0;
    if (currentIndex < 0) return 0;
    if (currentIndex >= count) return count - 1;
    return currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List<Widget>.generate(count, (int index) {
        final bool isActive = index == _safeIndex;
        return Semantics(
          selected: isActive,
          button: onPageSelected != null,
          child: InkWell(
            onTap: onPageSelected == null ? null : () => onPageSelected!(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 6,
              width: isActive ? 24 : 6,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.inputStroke,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );
      }),
    );
  }
}
