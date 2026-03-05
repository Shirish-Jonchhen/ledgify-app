import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ledgify/src/app/presentation/widgets/app_bordered_text.dart';
import 'package:ledgify/src/core/extensions/padding_extension.dart';
import 'package:ledgify/src/core/extensions/space_extension.dart';
import 'package:ledgify/src/core/extensions/text_style_extension.dart';
import 'package:ledgify/src/core/theme/app_colors.dart';
import 'package:ledgify/src/core/theme/app_styles.dart';
import 'package:ledgify/src/core/utils/currency_formatter.dart';

class DashboardCard extends StatelessWidget {
  final Color cardColor;
  final String title;
  final int amount;
  final EdgeInsets? padding;
  final TextStyle? amountTextStyle;
  final TextStyle? titleTextStyle;
  final double borderRadius;

  const DashboardCard({
    super.key,
    required this.cardColor,
    required this.title,
    required this.amount,
    this.padding,
    this.amountTextStyle,
    this.titleTextStyle,
    this.borderRadius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? 0.padSymmetric(vertical: 13, horizontal: 15),
      decoration: BoxDecoration(
        border: Border.all(color: cardColor),
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        color: cardColor.withAlpha(100),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:
                      titleTextStyle ??
                      AppStyles.text14PxRegular(
                        context,
                      ).copyWith(color: cardColor),
                ),
                7.height,

                AppBorderedText(
                  text: "Rs. ${CurrencyFormatter.format(amount, abbreviateLargeNumbers: true)}",
                  style:
                      amountTextStyle ?? AppStyles.text24PxBold(context).white,
                  borderColor: cardColor,
                  borderWidth: 1,
                ),
              ],
            ),
          ),

          Icon(
            Icons.keyboard_arrow_right,
            color: AppColors.textPrimary,
            size: 18.sp,
          ),
        ],
      ),
    );
  }
}
