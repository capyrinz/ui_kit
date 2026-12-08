import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Кастомный компонент выпадающего списка (Select) с вызовом BottomSheet.
///
/// Назначение: выбрать одно значение из списка через системный bottom sheet.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppSelect extends StatelessWidget {
  const AppSelect({
    super.key,
    required this.hintText,
    this.selectedValue,
    required this.items,
    required this.onSelected,
    this.sheetTitle,
    this.enabled = true,
  });

  final String hintText;
  final String? selectedValue;
  final List<String> items;
  final ValueChanged<String> onSelected;
  final String? sheetTitle;
  final bool enabled;

  /// Открывает bottom sheet и возвращает выбранное значение через [onSelected].
  void showBottomSheet(BuildContext context) {
    if (!enabled) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                // Индикатор возможности закрытия свайпом.
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.inputStroke,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  sheetTitle ?? hintText,
                  style: AppTextStyles.title3Semibold,
                ),
                const SizedBox(height: 16),
                const Divider(color: AppColors.cardStroke),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: items.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String item = items[index];
                      return ListTile(
                        title: Text(item, style: AppTextStyles.textRegular),
                        trailing: selectedValue == item
                            ? const Icon(Icons.check, color: AppColors.primary)
                            : null,
                        onTap: () {
                          onSelected(item);
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: enabled,
      label: selectedValue ?? hintText,
      child: InkWell(
        onTap: enabled ? () => showBottomSheet(context) : null,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.inputStroke, width: 1.5),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                selectedValue ?? hintText,
                style: AppTextStyles.textRegular.copyWith(
                  color: selectedValue == null
                      ? AppColors.placeholder
                      : AppColors.black,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
