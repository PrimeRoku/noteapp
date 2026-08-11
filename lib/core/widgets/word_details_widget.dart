import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubits_states.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit.dart';
import 'package:projects/core/constants/form_constants.dart';

import 'package:projects/core/model/wordmodel.dart';
import 'package:projects/core/widgets/get_words_widgets/information_widget.dart';
import 'package:projects/core/widgets/get_words_widgets/loading_widget.dart';
import 'package:projects/core/widgets/top_word_detail.dart';
import 'package:projects/core/widgets/word_detail_card.dart';
import 'package:projects/core/widgets/word_detail_dialog.dart';

class WordDetailsWidget extends StatelessWidget {
  const WordDetailsWidget({super.key, required this.word});

  final WordModel word;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadDataCubit, ReadDataCubitStates>(
      builder: (context, state) {
        if (state is ReadDataCubitSuccessState) {
          final currentWord = state.words.firstWhere(
                (element) => element.indexAtDatabase == word.indexAtDatabase,
            orElse: () => word,
          );

          return successWordDetailListView(context, currentWord);
        }

        if (state is ReadDataCubitFailedState) {
          return InformationWidget(
            title: state.errorMessage,
            icon: Icons.error,
          );
        }

        return const LoadingWordsWidget();
      },
    );
  }

  Widget successWordDetailListView(BuildContext context, WordModel currentWord) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        const TopWordDetail(title: 'Word'),

        // تم استخدام word.isArabic القادمة من الـ Constructor لتثبيت القيمة
        WordDetailCard(
          isArabic: word.isArabic,
          word: currentWord,
          title: currentWord.text,
        ),

        const SizedBox(height: 20),

        TopWordDetail(
          title: 'Similar Word',
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogContext) => WordDetailDialog(
                label: 'Add Similar Word',
                onPressed: () {
                  if (FormConstants.formKey.currentState!.validate()) {
                    WriteDataCubit.get(
                      context,
                    ).addSimilarWord(currentWord.indexAtDatabase);
                    ReadDataCubit.get(context).getWords();
                  }
                },
              ),
            );
          },
        ),

        // الكلمات الشبيهة باللغة العربية
        ...currentWord.arabicSimilarWords.asMap().entries.map((entry) {
          final index = entry.key;
          final title = entry.value;
          return WordDetailCard(
            word: currentWord,
            title: title,
            isArabic: true,
            onPressed: () {
              WriteDataCubit.get(
                context,
              ).deleteSimilarWord(currentWord.indexAtDatabase, index, true);
              ReadDataCubit.get(context).getWords();
            },
          );
        }),

        // الكلمات الشبيهة باللغة الإنجليزية
        ...currentWord.englishSimilarWords.asMap().entries.map((entry) {
          final index = entry.key;
          final title = entry.value;
          return WordDetailCard(
            word: currentWord,
            title: title,
            isArabic: false,
            onPressed: () {
              WriteDataCubit.get(
                context,
              ).deleteSimilarWord(currentWord.indexAtDatabase, index, false);
              ReadDataCubit.get(context).getWords();
            },
          );
        }),

        const SizedBox(height: 20),

        TopWordDetail(
          title: 'Examples',
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogContext) => WordDetailDialog(
                label: 'Add Example',
                onPressed: () {
                  if (FormConstants.formKey.currentState!.validate()) {
                    WriteDataCubit.get(
                      context,
                    ).addExample(currentWord.indexAtDatabase);
                    ReadDataCubit.get(context).getWords();
                  }
                },
              ),
            );
          },
        ),

        // الأمثلة بالعربية
        ...currentWord.arabicExamples.asMap().entries.map((entry) {
          final index = entry.key;
          final title = entry.value;
          return WordDetailCard(
            isArabic: true,
            word: currentWord,
            title: title,
            onPressed: () {
              WriteDataCubit.get(
                context,
              ).deleteExample(currentWord.indexAtDatabase, index, true);
              ReadDataCubit.get(context).getWords();
            },
          );
        }),

        // الأمثلة بالإنجليزية
        ...currentWord.englishExamples.asMap().entries.map((entry) {
          final index = entry.key;
          final title = entry.value;
          return WordDetailCard(
            isArabic: false,
            word: currentWord,
            title: title,
            onPressed: () {
              WriteDataCubit.get(
                context,
              ).deleteExample(currentWord.indexAtDatabase, index, false);
              ReadDataCubit.get(context).getWords();
            },
          );
        }),
      ],
    );
  }
}