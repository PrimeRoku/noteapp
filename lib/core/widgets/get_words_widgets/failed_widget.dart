import 'package:flutter/material.dart';
import 'package:projects/core/widgets/get_words_widgets/information_widget.dart';

class FailedWordsWidget extends StatelessWidget {
  const FailedWordsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const InformationWidget(title: 'Error', icon: Icons.error);
  }
}
