import 'package:flutter/material.dart';

class DialogCustomWidget extends StatelessWidget {
  const DialogCustomWidget({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
        ),
        Row(children: children),
      ],
    );
  }
}
