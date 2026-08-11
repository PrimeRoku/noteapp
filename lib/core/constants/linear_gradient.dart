import 'package:flutter/material.dart';

import '../../utils/styles/colors_manager.dart';

LinearGradient buildLinearGradient() {
  return LinearGradient(
    begin: AlignmentGeometry.topCenter,
    end: AlignmentGeometry.bottomCenter,
    colors: ColorsManager.gradientColor,
  );
}