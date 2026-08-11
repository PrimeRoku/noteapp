import 'package:flutter/material.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/utils/styles/colors_manager.dart';

import '../../utils/styles/button_style.dart';

class DoneButton extends StatelessWidget {
  const DoneButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerRight,
      child: ElevatedButton(
        style: buttonStyle(),
        onPressed: onPressed,
        child: Text(
          'Done',
          style: TextStyle(color: ColorsManager.white),
        ),
      ),
    );
  }
}
