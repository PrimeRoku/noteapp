import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit_states.dart';
import 'package:projects/core/widgets/colors_widget.dart';
import 'package:projects/core/widgets/custom_form.dart';
import 'package:projects/core/widgets/done_button.dart';

import '../constants/form_constants.dart';
import 'arabic_and_english_widget.dart';

class DialogWidget extends StatelessWidget {
  const DialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: BlocConsumer<WriteDataCubit, WriteDataCubitStates>(
        listener: (context, state) {
          if (state is WriteDataSuccessState) {
            ReadDataCubit.get(context).getWords();
            FormConstants.textEditingController.clear();
            Navigator.pop(context);
          }
          if (state is WriteDataFailedState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        builder: (context, state) => AnimatedContainer(
          decoration: BoxDecoration(
            color: Color(WriteDataCubit.get(context).colorCode),
            borderRadius: BorderRadius.circular(10),
          ),
          duration: Duration(milliseconds: 500),

          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ArabicAndEnglishWidget(),
                  SizedBox(height: 8),
                  ColorsWidget(
                    activeColor: WriteDataCubit.get(context).colorCode,
                  ),
                  SizedBox(height: 10),
                  CustomForm(label: 'New Word'),
                  SizedBox(height: 10),
                  DoneButton(
                    onPressed: () {
                      if (FormConstants.formKey.currentState!.validate()) {
                        WriteDataCubit.get(context).addWord();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
