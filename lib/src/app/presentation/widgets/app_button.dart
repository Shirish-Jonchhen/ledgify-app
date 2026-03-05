import 'package:flutter/material.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_styles.dart';

class AppButton extends StatelessWidget {
  final Function()? onPressed;
  final String title;
  final bool isMarginNeeded;
  final bool isLoading;

  const AppButton({
    super.key,
    required this.onPressed,
    required this.title,
    this.isMarginNeeded = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isMarginNeeded ? 20.padVer : 0.padVer,
      height: 46, // Set your desired height
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(8), // Optional
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(title, style: AppStyles.text16PxSemiBold(context).white),
        ),
      ),
    );
  }
}
