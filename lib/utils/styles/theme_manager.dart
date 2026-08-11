import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:projects/utils/styles/colors_manager.dart';

abstract class ThemeManager {
  static ThemeData appTheme() {
    return ThemeData(
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.dark,
          statusBarColor: Colors.transparent,
        ),

        elevation: 0,
        backgroundColor: Color(ColorsManager.color1),
        titleTextStyle: TextStyle(
          color: ColorsManager.black,
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
    );
  }
}
