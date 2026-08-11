import 'package:flutter/material.dart';

import 'colors_manager.dart';

ButtonStyle buttonStyle({Color color=ColorsManager.black}) {
  return ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(10),
    ),

    backgroundColor: color,
  );
}
