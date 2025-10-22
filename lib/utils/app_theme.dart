
import 'package:flutter/material.dart';
import 'package:walletscreen/utils/app_color.dart';
import 'package:walletscreen/utils/app_fonts.dart';
import 'package:walletscreen/utils/app_styles.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    primaryColor: AppColor.praimaryColor,
    scaffoldBackgroundColor: AppColor.whiteColor,
    fontFamily: AppFonts.mainFont,
    textTheme: TextTheme(
      titleLarge: AppStyles.praimaryHeadLineStyle,
      titleMedium: AppStyles.subTitleStyles,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: AppColor.praimaryColor,
      disabledColor: AppColor.secondaryColor,
    ),
  );
}
