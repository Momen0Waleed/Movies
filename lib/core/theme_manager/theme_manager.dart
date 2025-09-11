import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';

abstract class ThemeManager {
  static ThemeData mainDarkTheme = ThemeData(
    primaryColor: ColorPallete.whiteColor,
    scaffoldBackgroundColor: ColorPallete.backgroundBlackColor,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      iconTheme: IconThemeData(color: ColorPallete.yellowColor),
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: ColorPallete.yellowColor,
      ),
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: ColorPallete.whiteColor,
        fontWeight: FontWeight.w500,
        fontSize: 36,
        fontFamily: "Inter",
      ),
      headlineSmall: TextStyle(
        color: ColorPallete.whiteColor,
        fontWeight: FontWeight.w700,
        fontSize: 24,
        fontFamily: "Roboto",
      ),
      titleLarge: TextStyle(
        color: ColorPallete.whiteColor,
        fontWeight: FontWeight.w400,
        fontSize: 20,
        fontFamily: "Inter",
      ),
      bodyLarge: TextStyle(
        color: ColorPallete.whiteColor,
        fontWeight: FontWeight.w400,
        fontSize: 16,
        fontFamily: "Roboto",
      ),
     bodySmall: TextStyle(
        color: ColorPallete.yellowColor,
        fontWeight: FontWeight.w400,
        fontSize: 14,
        fontFamily: "Roboto",
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: ColorPallete.darkGreyColor,
      type: BottomNavigationBarType.fixed,
      selectedIconTheme:IconThemeData(
          size: 30,
      ),
      unselectedIconTheme: IconThemeData(
        size: 30,

      )
    )
  );
}
