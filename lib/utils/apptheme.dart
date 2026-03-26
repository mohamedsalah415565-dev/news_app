import 'package:flutter/material.dart';
import 'package:news_app/utils/app_style.dart';

class Apptheme {
  static const Color black = Color(0xff171717);
  static const Color white = Color(0xffffffff);
  static const Color grey = Color(0xffA0A0A0);
  static const Color transparent = Colors.transparent;

  static ThemeData lightTheme = ThemeData(
    primaryColor: white,
    splashColor: black,
    scaffoldBackgroundColor: white,
    appBarTheme: AppBarTheme(
      backgroundColor: white,
      iconTheme: IconThemeData(color: black),
      centerTitle: true,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyle.bold16Black,
      labelSmall: AppStyle.meduim12Gray,
      labelMedium: AppStyle.medium14Black,
      headlineMedium: AppStyle.medium20Black,
      headlineLarge: AppStyle.medium24Black,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primaryColor: black,
    splashColor: white,
    scaffoldBackgroundColor: black,
    appBarTheme: AppBarTheme(
      backgroundColor: black,
      iconTheme: IconThemeData(color: white),
      centerTitle: true,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyle.bold16White,
      labelSmall: AppStyle.meduim12Gray,
      labelMedium: AppStyle.medium14White,
      headlineMedium: AppStyle.medium20White,
      headlineLarge: AppStyle.medium24White,
    ),
  );
}
