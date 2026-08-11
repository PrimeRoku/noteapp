import 'package:flutter/material.dart';

class LoadingWordsWidget extends StatelessWidget {
  const LoadingWordsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const  Center(child: CircularProgressIndicator());
  }
}
