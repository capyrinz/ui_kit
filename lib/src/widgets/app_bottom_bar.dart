import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Элемент нижней навигационной панели.
class AppBottomBarItem {
  const AppBottomBarItem({
    required this.icon,
    required this.label,
    required this.index,
    this.iconBuilder,
  });
  final IconData icon;
  final String label;
  final int index;

  /// Опциональный билдер иконки (для PNG-иконок из макета).
  final Widget Function(Color color, double size)? iconBuilder;
}

/// Нижняя навигационная панель с куполом, зафиксированным над Schedule.
///
/// Назначение: 5 равноправных вкладок; купол и поднятый круг всегда находятся
/// над центральной вкладкой Schedule. При выборе других вкладок арка не движется,
/// а выбранная подпись становится жирнее.
///
/// Дата создания: 15-11-2026
/// Автор создания: 7
class AppBottomBar extends StatefulWidget {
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
      AppBottomBarItem(
        icon: Icons.calendar_month_outlined,
        label: 'Schedule',
        index: 2,
      ),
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
  @override
  State<AppBottomBar> createState() => _AppBottomBarState();
}

class _AppBottomBarState extends State<AppBottomBar>
    with SingleTickerProviderStateMixin {
  static const double _panelTop = 44;
  static const double _barHeight = 68;
  static const double _circleSize = 58;
  static const double _circleTop = 8;
  static const double _bumpRadius = _circleSize / 2 + 5;
  static const double _circleCenterY = _circleTop + _circleSize / 2;

  late final AnimationController _controller;
  late double _from;
  late double _to;

  @override
  void initState() {
    super.initState();
    _from = _indexFor(widget.currentIndex).toDouble();
    _to = _from;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
      value: 1,
    );
  }

  @override
  void didUpdateWidget(covariant AppBottomBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _animateTo(_indexFor(widget.currentIndex));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _indexFor(int index) {
    final int i = widget.items.indexWhere(
      (AppBottomBarItem e) => e.index == index,
    );
    return i >= 0 ? i : index.clamp(0, widget.items.length - 1);
  }

  void _animateTo(int index) {
    _from = _currentPos;
    _to = index.toDouble();
    _controller.forward(from: 0);
  }

  double get _currentPos {
    final double t = Curves.fastOutSlowIn.transform(
      _controller.value.clamp(0.0, 1.0),
    );
    return _from + (_to - _from) * t;
  }

  @override
  Widget build(BuildContext context) {
    // viewPadding не уменьшается клавиатурой; минимум 16 px защищает от
    // наложения системной навигации на подписи на устройствах без inset.
    final double safeBottom = math.max(
      MediaQuery.viewPaddingOf(context).bottom,
      16,
    );
    final double totalHeight = _panelTop + _barHeight + safeBottom;
    return SizedBox(
      height: totalHeight,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double tabW = constraints.maxWidth / widget.items.length;
          return AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              final int schedulePos = _indexFor(2);
              final double scheduleX = (schedulePos + 0.5) * tabW;
              final int activePos = _indexFor(widget.currentIndex);
              return Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _BarPainter(
                        activeX: scheduleX,
                        panelTop: _panelTop,
                        circleCenterY: _circleCenterY,
                        bumpRadius: _bumpRadius,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Positioned(
                    left: scheduleX - _circleSize / 2,
                    top: _circleTop,
                    child: Container(
                      width: _circleSize,
                      height: _circleSize,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 4),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Row(
                      children: <Widget>[
                        for (int i = 0; i < widget.items.length; i++)
                          _TabItem(
                            item: widget.items[i],
                            width: tabW,
                            selected: i == activePos,
                            raised: i == schedulePos,
                            panelTop: _panelTop,
                            barHeight: _barHeight,
                            safeBottom: safeBottom,
                            circleTop: _circleTop,
                            circleSize: _circleSize,
                            onTap: () => widget.onTap(widget.items[i].index),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Вкладка панели: иконка Schedule всегда поднята в центр купола.
class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.item,
    required this.width,
    required this.selected,
    required this.raised,
    required this.panelTop,
    required this.barHeight,
    required this.safeBottom,
    required this.circleTop,
    required this.circleSize,
    required this.onTap,
  });
  final AppBottomBarItem item;
  final double width;
  final bool selected;
  final bool raised;
  final double panelTop;
  final double barHeight;
  final double safeBottom;
  final double circleTop;
  final double circleSize;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final Color color = selected
        ? AppColors.white
        : AppColors.white.withValues(alpha: 0.75);
    final Widget icon =
        item.iconBuilder?.call(color, 24) ??
        Icon(item.icon, color: color, size: 24);
    final double inactiveTop = panelTop + 12;
    final double activeTop = circleTop + (circleSize - 24) / 2;
    final double labelTop = panelTop + 40;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          height: panelTop + barHeight + safeBottom,
          child: Stack(
            children: <Widget>[
              AnimatedPositioned(
                duration: const Duration(milliseconds: 320),
                curve: Curves.fastOutSlowIn,
                left: 0,
                right: 0,
                top: raised ? activeTop : inactiveTop,
                child: Center(
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 300),
                    scale: selected ? 1.08 : 1.0,
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: Center(child: icon),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: labelTop,
                child: Center(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption2Bold.copyWith(
                      color: color,
                      fontSize: 11,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  const _BarPainter({
    required this.activeX,
    required this.panelTop,
    required this.circleCenterY,
    required this.bumpRadius,
    required this.color,
  });
  final double activeX;
  final double panelTop;
  final double circleCenterY;
  final double bumpRadius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final Path path = Path();
    final double w = size.width;
    final double h = size.height;
    final double leftX = activeX - bumpRadius;
    final double rightX = activeX + bumpRadius;
    final double leftStart = math.max(0, leftX - 26);
    final double rightEnd = math.min(w, rightX + 26);

    path.moveTo(0, panelTop);
    path.lineTo(leftStart, panelTop);
    path.cubicTo(
      leftStart + (leftX - leftStart) / 2,
      panelTop,
      leftX,
      circleCenterY + 2,
      leftX,
      circleCenterY,
    );
    path.arcTo(
      Rect.fromCircle(
        center: Offset(activeX, circleCenterY),
        radius: bumpRadius,
      ),
      math.pi,
      math.pi,
      false,
    );
    path.cubicTo(
      rightX,
      circleCenterY + 2,
      rightEnd - (rightEnd - rightX) / 2,
      panelTop,
      rightEnd,
      panelTop,
    );
    path.lineTo(w, panelTop);
    path.lineTo(w, h);
    path.lineTo(0, h);
    path.close();
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.16), 8, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BarPainter oldDelegate) =>
      oldDelegate.activeX != activeX ||
      oldDelegate.panelTop != panelTop ||
      oldDelegate.circleCenterY != circleCenterY ||
      oldDelegate.bumpRadius != bumpRadius ||
      oldDelegate.color != color;
}
