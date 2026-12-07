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

/// Нижняя навигационная панель с перетекающим куполом и активным кружком.
///
/// Назначение: 5 равноправных вкладок; активная иконка поднимается в круг.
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
    final double safeBottom = MediaQuery.paddingOf(context).bottom;
    const double panelTop = 34;
    const double barHeight = 68;
    const double circleSize = 58;
    const double circleTop = 2;
    final double totalHeight = panelTop + barHeight + safeBottom;
    return SizedBox(
      height: totalHeight,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double tabW = constraints.maxWidth / widget.items.length;
          return AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              final double activeX = (_currentPos + 0.5) * tabW;
              final int activePos = _indexFor(widget.currentIndex);
              return Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _BarPainter(
                        activeX: activeX,
                        panelTop: panelTop,
                        bumpHeight: 28,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  Positioned(
                    left: activeX - circleSize / 2,
                    top: circleTop,
                    child: Container(
                      width: circleSize,
                      height: circleSize,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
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
                            panelTop: panelTop,
                            barHeight: barHeight,
                            safeBottom: safeBottom,
                            circleTop: circleTop,
                            circleSize: circleSize,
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

/// Вкладка панели: иконка поднимается в круг, подпись скрывается.
class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.item,
    required this.width,
    required this.selected,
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
    final double inactiveTop = panelTop + 10;
    final double activeTop = circleTop + (circleSize - 24) / 2;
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
          child: Column(
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 320),
                curve: Curves.fastOutSlowIn,
                height: selected ? activeTop : inactiveTop,
              ),
              AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: selected ? 1.15 : 1.0,
                child: icon,
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: selected ? 0.0 : 1.0,
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption2Bold.copyWith(
                      color: color,
                      fontSize: 11,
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
    required this.bumpHeight,
    required this.color,
  });
  final double activeX;
  final double panelTop;
  final double bumpHeight;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final Path path = Path();
    final double w = size.width;
    final double h = size.height;
    const double bumpW = 46;
    final double top = panelTop;
    final double peak = panelTop - bumpHeight;
    path.moveTo(0, top);
    path.lineTo(activeX - bumpW - 18, top);
    path.cubicTo(
      activeX - bumpW + 8,
      top,
      activeX - bumpW + 8,
      peak,
      activeX,
      peak,
    );
    path.cubicTo(
      activeX + bumpW - 8,
      peak,
      activeX + bumpW - 8,
      top,
      activeX + bumpW + 18,
      top,
    );
    path.lineTo(w, top);
    path.lineTo(w, h);
    path.lineTo(0, h);
    path.close();
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.18), 8, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BarPainter oldDelegate) =>
      oldDelegate.activeX != activeX ||
      oldDelegate.panelTop != panelTop ||
      oldDelegate.bumpHeight != bumpHeight ||
      oldDelegate.color != color;
}
