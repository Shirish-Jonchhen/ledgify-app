import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// Define device breakpoints
enum DeviceType { small, medium, large }

DeviceType getDeviceType(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  if (width < 360) return DeviceType.small; // very small devices
  if (width < 600) return DeviceType.medium; // normal phones
  return DeviceType.large; // tablets/large screens
}

/// App Styles with responsive fonts
class AppStyles {
  AppStyles._();

  static String? get fontFamily => GoogleFonts.inter().fontFamily;

  /// Responsive font size calculator
  static double responsiveFontSize(BuildContext context, double baseSize) {
    final type = getDeviceType(context);

    switch (type) {
      case DeviceType.small:
        return (baseSize * 0.9).sp; // shrink slightly
      case DeviceType.medium:
        return (baseSize).sp; // normal size
      case DeviceType.large:
        return (baseSize * 1.2).sp; // enlarge slightly
    }
  }

  // ---------------- Light ----------------
  static TextStyle text30PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 30),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text28PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 28),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text26PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 26),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text24PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 24),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text20PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 20),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text18PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 18),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text16PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 16),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text14PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 14),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  static TextStyle text12PxLight(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 12),
    fontWeight: FontWeight.w300,
    fontFamily: fontFamily,
  );

  // ---------------- Regular ----------------
  static TextStyle text30PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 30),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text28PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 28),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text26PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 26),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text24PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 24),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text20PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 20),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text18PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 18),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text16PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 16),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text14PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 14),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text12PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 12),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static TextStyle text10PxRegular(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 10),
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  // ---------------- Medium ----------------
  static TextStyle text30PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 30),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text28PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 28),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text26PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 26),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text24PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 24),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text20PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 20),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text18PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 18),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text16PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 16),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text14PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 14),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text12PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 12),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  static TextStyle text10PxMedium(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 10),
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );

  // ---------------- SemiBold ----------------
  static TextStyle text30PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 30),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text28PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 28),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text26PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 26),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text24PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 24),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text20PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 20),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text18PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 18),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text16PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 16),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text14PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 14),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text12PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 12),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  static TextStyle text10PxSemiBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 10),
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );

  // ---------------- Bold ----------------
  static TextStyle text32PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 32),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text30PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 30),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text28PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 28),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text26PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 26),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text24PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 24),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text20PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 20),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text18PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 18),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text16PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 16),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text14PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 14),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text12PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 12),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );

  static TextStyle text10PxBold(BuildContext context) => TextStyle(
    fontSize: responsiveFontSize(context, 10),
    fontWeight: FontWeight.w700,
    fontFamily: fontFamily,
  );
}

/// spacing helper (can also be scaled if needed)
double calculateSpacing(double em) {
  return 16 * em;
}
