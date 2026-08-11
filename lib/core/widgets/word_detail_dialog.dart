import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit_states.dart';
import 'package:projects/core/widgets/arabic_and_english_widget.dart';
import 'package:projects/core/widgets/custom_form.dart';
import 'package:projects/core/widgets/done_button.dart';

import '../constants/form_constants.dart';

class WordDetailDialog extends StatelessWidget {
  const WordDetailDialog({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocConsumer<WriteDataCubit, WriteDataCubitStates>(
          listener: (context, state) {
            if (state is WriteDataSuccessState) {
              FormConstants.textEditingController.clear();
              Navigator.pop(context);
            } else if (state is WriteDataFailedState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ArabicAndEnglishWidget(),
                SizedBox(height: 15),
                CustomForm(label: label),
                SizedBox(height: 5),
                DoneButton(onPressed: onPressed),
              ],
            );
          },
        ),
      ),
    );
  }
}
