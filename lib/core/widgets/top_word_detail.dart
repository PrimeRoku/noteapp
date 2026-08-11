import 'package:flutter/material.dart';

import '../../utils/styles/button_style.dart';
import '../../utils/styles/colors_manager.dart';

class TopWordDetail extends StatelessWidget {
  const TopWordDetail({super.key, this.onPressed, required this.title});
final String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        ?onPressed != null
            ? ElevatedButton(
                onPressed: onPressed,
                style: buttonStyle(),
                child: Icon(Icons.add, color: ColorsManager.white),
              )
            : null
      ],
    );
  }
}
