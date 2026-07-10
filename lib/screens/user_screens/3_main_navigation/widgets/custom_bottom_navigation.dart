import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/3_main_navigation/models/main_tab_item.dart';

const double _navigationHorizontalPadding = 20;
const double _navigationBottomPadding = 10;
const double _navigationHeight = 66;
const double _barHeight = 58;
const double _selectedBubbleHeight = 50;
const double _selectedBubbleHorizontalInset = 6;
const Color _selectedTabColor = Color(0xFF3B82F6);

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onChanged,
  });

  final List<MainTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          _navigationHorizontalPadding,
          0,
          _navigationHorizontalPadding,
          _navigationBottomPadding,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double barWidth = constraints.maxWidth;
            final double itemWidth = barWidth / items.length;
            final double selectedWidth =
                (itemWidth - (_selectedBubbleHorizontalInset * 2))
                    .clamp(0.0, itemWidth)
                    .toDouble();

            return SizedBox(
              height: _navigationHeight,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  _GlassBar(
                    items: items,
                    currentIndex: currentIndex,
                    onChanged: onChanged,
                  ),
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 380),
                    curve: Curves.easeOutCubic,
                    left:
                        (itemWidth * currentIndex) +
                        _selectedBubbleHorizontalInset,
                    width: selectedWidth,
                    bottom: 4,
                    child: _FloatingSelectedBubble(item: items[currentIndex]),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _GlassBar extends StatelessWidget {
  const _GlassBar({
    required this.items,
    required this.currentIndex,
    required this.onChanged,
  });

  final List<MainTabItem> items;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final BorderRadius barRadius = BorderRadius.circular(_barHeight / 2);

    return Container(
      height: _barHeight,
      decoration: BoxDecoration(
        borderRadius: barRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: barRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 26, sigmaY: 26),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: barRadius,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.12),
                width: 1,
              ),
            ),
            child: Row(
              children: List.generate(items.length, (index) {
                final bool isSelected = index == currentIndex;
                final item = items[index];
                return Expanded(
                  child: InkWell(
                    onTap: () => onChanged(index),
                    borderRadius: BorderRadius.circular(24),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: isSelected ? 0 : 1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(item.icon, color: Colors.white70, size: 21),
                          const SizedBox(height: 3),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _FloatingSelectedBubble extends StatelessWidget {
  const _FloatingSelectedBubble({required this.item});

  final MainTabItem item;

  @override
  Widget build(BuildContext context) {
    final BorderRadius bubbleRadius = BorderRadius.circular(
      _selectedBubbleHeight / 2,
    );

    return IgnorePointer(
      child: Center(
        child: Container(
          height: _selectedBubbleHeight,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: bubbleRadius,
            gradient: SweepGradient(
              colors: [
                _selectedTabColor.withValues(alpha: 0.35),
                Colors.white.withValues(alpha: 0.25),
                _selectedTabColor.withValues(alpha: 0.35),
                Colors.white.withValues(alpha: 0.15),
                _selectedTabColor.withValues(alpha: 0.35),
              ],
            ),
          ),
          padding: const EdgeInsets.all(1.1),
          child: ClipRRect(
            borderRadius: bubbleRadius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: bubbleRadius,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white.withValues(alpha: 0.18),
                      Colors.black.withValues(alpha: 0.30),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _selectedTabColor.withValues(alpha: 0.45),
                      blurRadius: 14,
                      spreadRadius: -5,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.activeIcon, color: _selectedTabColor, size: 23),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _selectedTabColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
