import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';

enum SnackBarType { success, error, warning, info }

class SnackBarUtils {
  static void show(
    BuildContext context,
    String message, {
    SnackBarType type = SnackBarType.success,
    bool? isError, // For backward compatibility
  }) {
    final resolvedType = isError == true
        ? SnackBarType.error
        : (isError == false ? SnackBarType.success : type);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Premium Design Configuration
    final backgroundColor = isDark ? AppColors.darkSurfaceLight : Colors.white;
    final foregroundColor = isDark ? Colors.white : AppColors.textPrimary;

    final accentColor = _getAccentColor(resolvedType, isDark);
    final icon = _getIcon(resolvedType);

    toastification.show(
      context: context,
      type: _mapType(resolvedType),
      style: ToastificationStyle.minimal,
      autoCloseDuration: const Duration(seconds: 4),
      alignment: Alignment.topCenter,
      animationDuration: const Duration(milliseconds: 400),
      borderRadius: BorderRadius.circular(16),
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      showProgressBar: true,
      progressBarTheme: ProgressIndicatorThemeData(
        color: accentColor,
        linearMinHeight: 2,
      ),
      applyBlurEffect: true,
      title: Text(
        message,
        style: AppStyles.text14PxSemiBold(
          context,
        ).copyWith(color: foregroundColor),
      ),
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: accentColor, size: 18),
      ),
    );
  }

  static Color _getAccentColor(SnackBarType type, bool isDark) {
    switch (type) {
      case SnackBarType.success:
        return isDark ? AppColors.neonGreen : AppColors.positiveColor;
      case SnackBarType.error:
        return isDark ? AppColors.neonRed : AppColors.negativeColor;
      case SnackBarType.warning:
        return AppColors.warningColor;
      case SnackBarType.info:
        return AppColors.infoColor;
    }
  }

  static IconData _getIcon(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return Icons.check_circle_rounded;
      case SnackBarType.error:
        return Icons.error_rounded;
      case SnackBarType.warning:
        return Icons.warning_rounded;
      case SnackBarType.info:
        return Icons.info_rounded;
    }
  }

  static void success(BuildContext context, String message) {
    show(context, message, type: SnackBarType.success);
  }

  static void error(BuildContext context, String message) {
    show(context, message, type: SnackBarType.error);
  }

  static void warning(BuildContext context, String message) {
    show(context, message, type: SnackBarType.warning);
  }

  static ToastificationType _mapType(SnackBarType type) {
    switch (type) {
      case SnackBarType.success:
        return ToastificationType.success;
      case SnackBarType.error:
        return ToastificationType.error;
      case SnackBarType.warning:
        return ToastificationType.warning;
      case SnackBarType.info:
        return ToastificationType.info;
    }
  }
}
