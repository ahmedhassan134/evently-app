import 'package:evenly/core/utiles/app_colors.dart';
import 'package:evenly/core/utiles/text_style.dart';
import 'package:flutter/material.dart';

class AppTheme {

  static final ThemeData lightTheme=ThemeData(

    scaffoldBackgroundColor:Color(0xffF4F7FF),
    appBarTheme:AppBarTheme(
      backgroundColor: AppColors.redColor,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      selectedItemColor: AppColors.blueThreeColor,
      unselectedItemColor: AppColors.blackColor,
    ),
    textTheme: TextTheme(
      headlineSmall: AppTextStyle.semiBold24Blue3,
      headlineLarge: AppTextStyle.regular14DarkGrey,
      headlineMedium: AppTextStyle.semi16Black,
      bodySmall: AppTextStyle.semi20Black,
      bodyMedium: AppTextStyle.semi14Black,
        bodyLarge: AppTextStyle.semi14Black,
      titleSmall: AppTextStyle.semi18Black,

    ),
    cardColor: Color(0xff0E3A99),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(50),
      ),
      backgroundColor: Color(0xff0E3A99)
    ),


  );

  static final ThemeData darkTheme=ThemeData(

      scaffoldBackgroundColor: AppColors.blueFourColor,
      appBarTheme:AppBarTheme(
        backgroundColor: AppColors.greenColor,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.blueFourColor,
        selectedItemColor: AppColors.blueThreeColor,
        unselectedItemColor: AppColors.darkGreyColor,
      ),
      textTheme: TextTheme(
          headlineSmall: AppTextStyle.semiBold24White,
          headlineLarge: AppTextStyle.regular14LightGrey,
          headlineMedium: AppTextStyle.semi16White,
          bodySmall: AppTextStyle.semi20Weight,
          bodyMedium: AppTextStyle.semi14White,
        bodyLarge: AppTextStyle.semi14White,
        titleSmall: AppTextStyle.semi18White,

      ),
      cardColor: Color(0xff457AED),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(50)
      ),
        backgroundColor: Color(0xff457AED),

    ),

  );
}