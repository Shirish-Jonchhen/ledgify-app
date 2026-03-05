import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';

class AppTextField extends StatelessWidget {
  final FocusNode? focusNode;
  final bool isFocused;
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final bool enabled;
  final Widget? iconData;
  final IconData? suffixIconData;
  final VoidCallback? onObscureText;
  final Function(String value)? onChanged;
  final TextInputType keyboardType;
  final double borderRadius;
  final Function()? onTap;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final bool isRequired; // New optional parameter
  final bool enableInteractiveSelection;

  const AppTextField({
    super.key,
    required this.focusNode,
    required this.isFocused,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
    this.enabled = true,
    this.onObscureText,
    this.onChanged,
    this.borderRadius = 12.0,
    this.keyboardType = TextInputType.text,
    this.iconData,
    this.suffixIconData,
    this.onTap,
    this.maxLines,
    this.inputFormatters,
    this.isRequired = false,
    this.enableInteractiveSelection = true, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: isFocused
            ? null
            : (isDark ? AppColors.darkBorder : AppColors.borderLight),
        gradient: isFocused ? AppColors.primaryGradient : null,
        borderRadius: BorderRadius.circular(borderRadius + 2),
      ),
      child: TextFormField(
        readOnly: !enabled,
        enableInteractiveSelection: enableInteractiveSelection,
        onChanged: onChanged,
        onTap: onTap,
        obscureText: obscureText,
        controller: controller,
        focusNode: focusNode,
        maxLines: obscureText ? 1 : maxLines,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        style: AppStyles.text14PxSemiBold(
          context,
        ).copyWith(color: isDark ? Colors.white : AppColors.textPrimary),
        decoration: InputDecoration(
          prefixIcon: iconData != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 12, right: 8),
                  child: iconData,
                )
              : null,
          prefixIconConstraints: const BoxConstraints(
            minWidth: 40,
            minHeight: 24,
          ),
          suffixIcon: onObscureText != null
              ? IconButton(
                  onPressed: onObscureText,
                  icon: Icon(
                    obscureText ? Icons.visibility : Icons.visibility_off,
                    color: isFocused
                        ? (isDark ? Colors.white : AppColors.blackColor)
                        : (isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.borderLight),
                  ),
                )
              : suffixIconData != null
              ? Icon(
                  suffixIconData,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                )
              : null,
          hintText: isRequired ? '$hintText *' : hintText,
          // Add asterisk to hint
          hintStyle: AppStyles.text14PxMedium(context).copyWith(
            color: isDark
                ? AppColors.darkTextSecondary
                : const Color(0xFFD2D2D2),
          ),
          filled: true,
          fillColor: isDark ? AppColors.darkSurface : AppColors.whiteColor,
          // fillColor: AppColors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide.none,
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
