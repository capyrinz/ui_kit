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
  });

  final IconData icon;
  final String label;
  final int index;
}

/// Нижняя навигационная панель с плавно перемещающимся выступом.
///
/// Назначение: обеспечить переходы между разделами и визуально выделить
/// активный таб приподнятой круглой кнопкой.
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
        icon: Icons.explore_outlined,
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
  static const double _height = 104;
  static const double _panelTop = 46;
  static const double _circleCenterY = 30;
  static const double _bumpTop = 12;

  late final AnimationController _controller;
  late double _fromPosition;
  late double _toPosition;
  late int _selectedPosition;

  double get _currentPosition {
    final double progress = Curves.easeOutCubic.transform(_controller.value);
    return _fromPosition + (_toPosition - _fromPosition) * progress;
  }

  @override
  void initState() {
    super.initState();
    _selectedPosition = _positionFor(widget.currentIndex);
    _fromPosition = _selectedPosition.toDouble();
    _toPosition = _fromPosition;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      value: 1,
    );
  }

  @override
  void didUpdateWidget(covariant AppBottomBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _animateTo(_positionFor(widget.currentIndex));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _positionFor(int index) {
    final int position = widget.items.indexWhere((item) => item.index == index);
    if (position >= 0) return position;
    return math.max(0, math.min(index, widget.items.length - 1));
  }

  void _animateTo(int position) {
    if (position == _selectedPosition) return;
    _fromPosition = _currentPosition;
    _toPosition = position.toDouble();
    setState(() => _selectedPosition = position);
    _controller.forward(from: 0);
  }

  void _handleTap(int position) {
    widget.onTap(widget.items[position].index);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();
    final double bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    return SizedBox(
      height: _height + bottomInset,
      child: ColoredBox(
        color: AppColors.white,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double itemWidth = constraints.maxWidth / widget.items.length;
            final double bubbleSize = math.min(50.0, itemWidth * 0.78);
            final double bumpHalfWidth = math.min(38.0, itemWidth * 0.5);

            return AnimatedBuilder(
              animation: _controller,
              builder: (BuildContext context, Widget? child) {
                final double bumpCenterX = (_currentPosition + 0.5) * itemWidth;

                return Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _BottomBarWavePainter(
                          color: AppColors.primary,
                          bottom: _height + bottomInset,
                          bumpCenterX: bumpCenterX,
                          bumpHalfWidth: bumpHalfWidth,
                          panelTop: _panelTop,
                          bumpTop: _bumpTop,
                        ),
                      ),
                    ),
                    Positioned(
                      top: _panelTop,
                      left: 0,
                      right: 0,
                      bottom: bottomInset,
                      child: Row(
                        children: <Widget>[
                          for (int i = 0; i < widget.items.length; i++)
                            _buildItem(widget.items[i], i),
                        ],
                      ),
                    ),
                    Positioned(
                      left: bumpCenterX - bubbleSize / 2,
                      top: _circleCenterY - bubbleSize / 2,
                      child: _buildActiveBubble(
                        widget.items[_selectedPosition],
                        bubbleSize,
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildItem(AppBottomBarItem item, int position) {
    final bool isSelected = position == _selectedPosition;

    return Expanded(
      child: Semantics(
        button: true,
        selected: isSelected,
        label: item.label,
        child: InkWell(
          onTap: () => _handleTap(position),
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 160),
            opacity: isSelected ? 0 : 1,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  item.icon,
                  size: 22,
                  color: AppColors.white.withValues(alpha: 0.65),
                ),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption2Bold.copyWith(
                    color: AppColors.white.withValues(alpha: 0.65),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveBubble(AppBottomBarItem item, double size) {
    return Semantics(
      button: true,
      selected: true,
      label: item.label,
      child: GestureDetector(
        onTap: () => _handleTap(_selectedPosition),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 3),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.18),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(item.icon, color: AppColors.white, size: size * 0.46),
        ),
      ),
    );
  }
}

/// Рисует панель с плавным выступом под активной вкладкой.
///
/// Дата создания: 06-12-2026
/// Автор создания: 7
class _BottomBarWavePainter extends CustomPainter {
  const _BottomBarWavePainter({
    required this.color,
    required this.bottom,
    required this.bumpCenterX,
    required this.bumpHalfWidth,
    required this.panelTop,
    required this.bumpTop,
  });

  final Color color;
  final double bottom;
  final double bumpCenterX;
  final double bumpHalfWidth;
  final double panelTop;
  final double bumpTop;

  @override
  void paint(Canvas canvas, Size size) {
    const double cornerRadius = 6;
    final double width = size.width;
    final double leftStart = math.max(
      cornerRadius,
      bumpCenterX - bumpHalfWidth,
    );
    final double rightEnd = math.min(
      width - cornerRadius,
      bumpCenterX + bumpHalfWidth,
    );

    final Path path = Path()
      ..moveTo(0, bottom)
      ..lineTo(0, panelTop + cornerRadius)
      ..quadraticBezierTo(0, panelTop, cornerRadius, panelTop);

    if (leftStart > cornerRadius) {
      path.lineTo(leftStart, panelTop);
    }

    final double leftSpan = bumpCenterX - leftStart;
    path.cubicTo(
      leftStart + leftSpan * 0.45,
      panelTop,
      bumpCenterX - leftSpan * 0.45,
      bumpTop,
      bumpCenterX,
      bumpTop,
    );

    final double rightSpan = rightEnd - bumpCenterX;
    path.cubicTo(
      bumpCenterX + rightSpan * 0.45,
      bumpTop,
      rightEnd - rightSpan * 0.45,
      panelTop,
      rightEnd,
      panelTop,
    );

    if (rightEnd < width - cornerRadius) {
      path.lineTo(width - cornerRadius, panelTop);
    }

    path
      ..quadraticBezierTo(width, panelTop, width, panelTop + cornerRadius)
      ..lineTo(width, bottom)
      ..close();

    canvas.drawPath(
      path.shift(const Offset(0, 4)),
      Paint()
        ..color = AppColors.black.withValues(alpha: 0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _BottomBarWavePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.bottom != bottom ||
        oldDelegate.bumpCenterX != bumpCenterX ||
        oldDelegate.bumpHalfWidth != bumpHalfWidth ||
        oldDelegate.panelTop != panelTop ||
        oldDelegate.bumpTop != bumpTop;
  }
}
