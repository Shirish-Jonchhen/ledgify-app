import 'package:ledgify/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';

class ActiveFilterBar extends StatelessWidget {
  final VoidCallback onClear;

  const ActiveFilterBar({super.key, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurfaceLight
            : AppColors.primaryBlue.withOpacity(0.05),
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.filter_alt_rounded,
            size: 18,
            color: AppColors.primaryBlue,
          ),
          8.width,
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.filtersAreActive,
              style: AppStyles.text12PxMedium(
                context,
              ).copyWith(color: AppColors.primaryBlue),
            ),
          ),
          TextButton(
            onPressed: onClear,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              AppLocalizations.of(context)!.clearAll,
              style: AppStyles.text12PxBold(
                context,
              ).copyWith(color: AppColors.neonRed),
            ),
          ),
        ],
      ),
    );
  }
}
