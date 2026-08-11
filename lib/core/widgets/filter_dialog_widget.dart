import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubit.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubits_states.dart';
import 'package:projects/core/widgets/dialog_custom_widget.dart';

import 'filter_elevated_button_widget.dart';

class FilterDialogWidget extends StatelessWidget {
  const FilterDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadDataCubit, ReadDataCubitStates>(
      builder: (context, state) => Dialog(
        child: AnimatedContainer(
          padding: EdgeInsets.all(15),
          duration: Duration(milliseconds: 500),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DialogCustomWidget(
                title: 'Language',
                children: [
                  FilterElevatedButton(
                    text: 'Arabic',
                    isSelected:
                        ReadDataCubit.get(context).languageFilter ==
                        LanguageFilter.arabicOnly,
                    onPressed: () {
                      updateLanguage(LanguageFilter.arabicOnly, context);
                    },
                  ),
                  SizedBox(width: 10),
                  FilterElevatedButton(
                    onPressed: () {
                      updateLanguage(LanguageFilter.englishOnly, context);
                    },
                    text: 'English',
                    isSelected:
                        ReadDataCubit.get(context).languageFilter ==
                        LanguageFilter.englishOnly,
                  ),
                  SizedBox(width: 10),
                  FilterElevatedButton(
                    onPressed: () {
                      updateLanguage(LanguageFilter.allWords, context);
                    },
                    text: 'All',
                    isSelected:
                        ReadDataCubit.get(context).languageFilter ==
                        LanguageFilter.allWords,
                  ),
                ],
              ),
              SizedBox(height: 10),
              DialogCustomWidget(
                title: 'SortedBy',
                children: [
                  FilterElevatedButton(
                    text: 'Time',
                    isSelected:
                        ReadDataCubit.get(context).sortedBy == SortedBy.time,
                    onPressed: () {
                      updateSortedBy(SortedBy.time, context);
                    },
                  ),
                  SizedBox(width: 10),
                  FilterElevatedButton(
                    text: 'Word Length',
                    isSelected:
                        ReadDataCubit.get(context).sortedBy ==
                        SortedBy.wordLength,
                    onPressed: () {
                      updateSortedBy(SortedBy.wordLength, context);
                    },
                  ),
                ],
              ),
              SizedBox(height: 10),
              DialogCustomWidget(
                title: 'Sorting Type',
                children: [
                  FilterElevatedButton(
                    text: 'Ascending',
                    isSelected:
                        ReadDataCubit.get(context).sortingType ==
                        SortingType.ascending,
                    onPressed: () {
                      updateSortingType(SortingType.ascending, context);
                    },
                  ),
                  SizedBox(width: 10),
                  FilterElevatedButton(
                    text: 'Descending',
                    isSelected:
                        ReadDataCubit.get(context).sortingType ==
                        SortingType.descending,
                    onPressed: () {
                      updateSortingType(SortingType.descending, context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void updateLanguage(LanguageFilter languageFilter, BuildContext context) {
  ReadDataCubit.get(context).updateLanguageFilter(languageFilter);
}

void updateSortedBy(SortedBy sortedBy, BuildContext context) {
  ReadDataCubit.get(context).updateSortedBy(sortedBy);
}

void updateSortingType(SortingType sortingType, BuildContext context) {
  ReadDataCubit.get(context).updateSortingType(sortingType);
}
