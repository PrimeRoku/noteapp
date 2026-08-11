import 'package:flutter/material.dart';

import '../../utils/styles/colors_manager.dart';

class FilterElevatedButton extends StatelessWidget {
  const FilterElevatedButton({
    super.key,
    required this.isSelected,
    required this.text, required this.onPressed,
  });

  final String text;
  final bool isSelected;
final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:onPressed,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: ColorsManager.black),
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        backgroundColor: isSelected ? ColorsManager.black : ColorsManager.white,
        foregroundColor: isSelected ? ColorsManager.white : ColorsManager.black,
      ),
      child: Text(text),
    );
  }
}
