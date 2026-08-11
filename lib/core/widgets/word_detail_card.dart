import 'package:flutter/material.dart';
import 'package:projects/core/model/wordmodel.dart';

import '../../utils/styles/colors_manager.dart';

class WordDetailCard extends StatelessWidget {
  const WordDetailCard({super.key, required this.word, this.onPressed, required this.title, required this.isArabic});

  final WordModel word;
  final String title;
  final VoidCallback? onPressed;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(word.colorCode),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: ColorsManager.white,
          child: Text(
            isArabic ? 'ar' : 'en',
            style: TextStyle(color: ColorsManager.black),
          ),
        ),
        title: Text(title),
        trailing: onPressed != null
            ? InkWell(
                onTap: onPressed,
                child: Icon(Icons.delete, color: ColorsManager.black),
              )
            : null,
      ),
    );
  }
}
