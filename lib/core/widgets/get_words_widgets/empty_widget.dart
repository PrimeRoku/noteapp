import 'package:flutter/material.dart';
import 'package:projects/core/widgets/get_words_widgets/information_widget.dart';

class EmptyWordsWidget extends StatelessWidget {
  const EmptyWordsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const InformationWidget(title: 'No Words Yet', icon: Icons.list);
  }
}
