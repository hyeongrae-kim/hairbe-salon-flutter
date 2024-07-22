import 'package:flutter/material.dart';

class HbColor {
  static Color primaryColor = const Color(0xFF5956FF);
  static List<Color> primaryGradientColor = [
    const Color(0xFF5BD9F6),
    const Color(0xFFA39BFF),
    const Color(0xFFF194ED),
  ];
  static Color lightGrey = const Color(0xFFF3F3F3);
  static Color midGrey = const Color(0xFFD4D4D4);
  static Color darkGrey = const Color(0xFFB4B4B4);
  static Color deepDarkGrey = const Color(0xFFA4A4A4);
  static Color skeletonGrey = const Color(0xFFF6F4F7);

  static Color unableBtnDark = const Color(0xFF868686);

  static List<Color> tagColors = [
    const Color(0xFFD8A5A5),
    const Color(0xFFEFBA8A),
    const Color(0xFFA5BFD8),
    const Color(0xFFDCD4AD),
    const Color(0xFF8E7C74),
    const Color(0xFF667987),
  ];

  static Gradient shimmerGradient = LinearGradient(
    colors: [
      Colors.grey.shade300,
      Colors.grey.shade300,
      Colors.grey.shade200,
      Colors.grey.shade300,
      Colors.grey.shade300,
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    tileMode: TileMode.clamp,
  );
}
