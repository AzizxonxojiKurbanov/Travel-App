import 'package:flutter/material.dart';

class MainTabItem {
  const MainTabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.accentColor,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final Color accentColor;
}
