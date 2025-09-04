import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/resource/ColorsManager.dart';

class AppStyle {
  static ThemeData lightTheme = ThemeData(
    tabBarTheme: TabBarThemeData(
      tabAlignment: TabAlignment.center,
      labelColor: ColorsManager.lightprimarycolor,
      unselectedLabelColor: ColorsManager.lightprimarycolor,
      indicatorColor: ColorsManager.lightprimarycolor,
      dividerHeight: 0,
      unselectedLabelStyle: TextStyle(
        fontSize: 14.sp,
        color: ColorsManager.lightprimarycolor,
        fontWeight: FontWeight.w600,
      ),
      labelStyle: TextStyle(
        fontSize: 16.sp,
        color: ColorsManager.lightprimarycolor,
        fontWeight: FontWeight.w600,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: ColorsManager.lightprimarycolor,
        fontSize: 20.sp, //sp=>fontsize,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorsManager.lightprimarycolor,
      primary: ColorsManager.lightprimarycolor,
      secondary: ColorsManager.lightsecoundarycolor,
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 20.sp,
        color: ColorsManager.lightprimarycolor,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: TextStyle(
        color: ColorsManager.lightprimarycolor,
        fontWeight: FontWeight.w500,
        fontSize: 24.sp,
      ),
      titleSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorsManager.gray,
      ),
    ),
  );
}
