import 'package:flutter/material.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/utils/styles/colors_manager.dart';

import '../core/constants/linear_gradient.dart';
import '../core/model/wordmodel.dart';
import '../core/widgets/word_details_widget.dart';

class WordDetailsView extends StatelessWidget {
  const WordDetailsView({super.key, required this.word});

  final WordModel word;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text('Word details'),
        actions: [
          IconButton(
            onPressed: () {
              WriteDataCubit.get(context).deleteWord(word.indexAtDatabase);
              Navigator.pop(context);
            },
            icon: Icon(Icons.delete, color: ColorsManager.black),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(gradient: buildLinearGradient()),
        child: WordDetailsWidget(word: word,),
      ),
    );
  }
}
