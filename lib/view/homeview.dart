import 'package:flutter/material.dart';
import 'package:projects/core/widgets/dialog_widget.dart';
import 'package:projects/core/widgets/filter_row_widget.dart';
import 'package:projects/core/widgets/get_words_widgets/get_words_widget.dart';
import 'package:projects/utils/styles/colors_manager.dart';

import '../core/constants/linear_gradient.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(context: context, builder: (context) => DialogWidget());
        },
        backgroundColor: ColorsManager.white,
        child: Icon(Icons.add, color: ColorsManager.black),
      ),
      appBar: AppBar(title: Text('Home'), scrolledUnderElevation: 0),
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(gradient: buildLinearGradient()),
        child: Column(children: [FilterRowWidget(), GetWordsWidget()]),
      ),
    );
  }
}
