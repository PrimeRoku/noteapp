import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubits_states.dart';
import 'package:projects/core/widgets/get_words_widgets/failed_widget.dart';
import 'package:projects/core/widgets/get_words_widgets/loading_widget.dart';
import 'package:projects/core/widgets/get_words_widgets/success_widget.dart';

import 'empty_widget.dart';

class GetWordsWidget extends StatelessWidget {
  const GetWordsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadDataCubit, ReadDataCubitStates>(
      builder: (context, state) {
        if (state is ReadDataCubitSuccessState) {
          if (state.words.isEmpty) {
            return EmptyWordsWidget();
          }
          return SuccessGetWordsWidget(words: state.words);
        } else if (state is ReadDataCubitLoadingState) {
          return LoadingWordsWidget();
        } else {
          return FailedWordsWidget();
        }
      },
    );
  }
}
