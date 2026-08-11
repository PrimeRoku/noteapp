import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubits_states.dart';
import 'package:projects/utils/styles/colors_manager.dart';

import 'filter_dialog_widget.dart';

class FilterRowWidget extends StatelessWidget {
  const FilterRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BlocBuilder<ReadDataCubit, ReadDataCubitStates>(
          builder: (context, state) {
            return Text(
              _getFilterWord(context),
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21),
            );
          },
        ),
        IconButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => FilterDialogWidget(),
            );
          },
          icon: Icon(Icons.filter_list, size: 32, color: ColorsManager.black),
        ),
      ],
    );
  }
}

String _getFilterWord(BuildContext context) {
  switch ((ReadDataCubit.get(context).languageFilter)) {
    case LanguageFilter.arabicOnly:
      return 'Arabic Only';
    case LanguageFilter.englishOnly:
      return 'English Only';
    case LanguageFilter.allWords:
      return 'All Words';
  }
}
