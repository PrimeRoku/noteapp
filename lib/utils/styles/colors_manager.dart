import 'package:flutter/material.dart';

abstract class ColorsManager {
  static const int color1 = 0xffFFBE91;
  static const int color2 = 0xffFFDDB0;
  static const int color3 = 0xffFFFCE1;
  static const int color4 = 0xffCFEBFF;
  static const Color black = Colors.black;
  static const Color white = Colors.white;

  static const List<int> colors = [
    0xffcdb4db,
    0xffffc8dd,
    0xffffafcc,
    0xffbde0fe,
    0xffa2d2ff,
  ];
  static const gradientColor = [
    Color(ColorsManager.color1),
    Color(ColorsManager.color2),
    Color(ColorsManager.color3),
    Color(ColorsManager.color4),
  ];
}
