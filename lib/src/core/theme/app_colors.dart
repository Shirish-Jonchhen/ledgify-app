import 'package:flutter/material.dart';

class AppColors {
  static const blackColor = Colors.black;
  static const whiteColor = Colors.white;

  /// 🌐 Primary Palette (Oripio-inspired)
  static const primaryColor = Color(0xff118BE3); // Bright Blue
  static const secondaryColor = Color(0xff4554E5); // Indigo
  static const backgroundColor = Color(0xffF1F3F7); // Light Surface
  static const cardColor = Color(0xffFFFFFF); // Card White

  /// 🎨 Accent Colors
  static const positiveColor = Color(0xff16C784); // Success Green
  static const negativeColor = Color(0xffEF4444); // Alert Red
  static const neutralColor = Color(0xff0F1941); // Navy

  /// ⚠️ Status & Alert Colors
  static const warningColor = Color(0xffF59E0B); // Amber
  static const successColor = Color(0xff16C784); // Success Green
  static const infoColor = Color(0xff118BE3); // Info Blue

  /// 💬 Supporting Colors
  static const textPrimary = Color(0xff0F1941); // Dark Navy
  static const textSecondary = Color(0xff5E6B7A); // Soft Gray
  static const borderLight = Color(0xffE5E9F0); // Light Border
  static const paleBlue = Color(0xffD9E7FF); // Chart / Selected
  static const navyAccent = Color(0xff0F1941); // Active Navigation

  /// ✨ Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [AppColors.primaryColor, AppColors.secondaryColor],
    stops: [0.0, 1.0],
  );

  /// 🌙 Dark Theme Colors
  static const darkBackground = Color(0xFF080E24);
  static const darkSurface = Color(0xFF1A2139);
  static const darkSurfaceLight = Color(0xFF1E2848);
  static const darkBorder = Color(0xFF293046);
  static const darkTextSecondary = Color(0xFF8C93A3);

  /// 💎 Premium Accents
  static const primaryBlue = Color(0xFF2D62FE);
  static const neonGreen = Color(0xFF00D283);
  static const neonRed = Color(0xFFFF4D4D);

  /// 🌫️ Misc
  static const transparent = Colors.transparent;
}
