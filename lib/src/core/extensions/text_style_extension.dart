
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

extension TextStyleColors on TextStyle {
  TextStyle get white => copyWith(color: Colors.white);
  TextStyle get textColor => copyWith(color: AppColors.textPrimary);
  TextStyle get secondaryTextColor => copyWith(color: AppColors.textPrimary);
  TextStyle get successGreen => copyWith(color: AppColors.successColor);
  TextStyle get primaryColor => copyWith(color: AppColors.primaryColor);
  TextStyle get secondaryColor => copyWith(color: AppColors.secondaryColor);
  TextStyle get borderColor => copyWith(color: AppColors.borderLight);



  TextStyle get light950 => copyWith(color: Color(0xFFFAFAFA)); // or your AppColors.white200
  TextStyle get neutral => copyWith(color: Color(0xFFA6A6A6)); // or your AppColors.neutral
  TextStyle get neutral100 => copyWith(color: Color(0xFFE9E9E9)); // or your AppColors.neutral400
  TextStyle get neutral200 => copyWith(color: Color(0xFFD2D2D2)); // or your AppColors.neutral400
  TextStyle get neutral300 => copyWith(color: Color(0xFFA6A6A6)); // or your AppColors.neutral400
  TextStyle get yellowSea600 => copyWith(color: Color(0xFFE28400)); // or your AppColors.neutral400
  TextStyle get black => copyWith(color: Colors.black);
  TextStyle get dark700 => copyWith(color: Color(0xFF787878)); // or your AppColors.darkColor
  TextStyle get dark400 => copyWith(color: Color(0xFFC6C6C6)); // or your AppColors.darkColor
  TextStyle get negative => copyWith(color: AppColors.negativeColor);
  TextStyle get green => copyWith(color: Colors.green);
  TextStyle get primary => copyWith(color: Colors.blue); //
  TextStyle get transparent => copyWith(color: AppColors.transparent); //
  TextStyle get offer => copyWith(color: Color(0xfffed135)); //
  TextStyle get primaryGradient => copyWith(
    foreground: Paint()
      ..shader = AppColors.primaryGradient.createShader(Rect.fromLTWH(0, 0, 0, 0)), // width & height can be adjusted
  );

}
