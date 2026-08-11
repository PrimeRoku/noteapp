import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:projects/controller/read_data_cubit/read_data_cubits_states.dart';
import 'package:projects/core/constants/hive_constants.dart';

import '../../core/model/wordmodel.dart';

class ReadDataCubit extends Cubit<ReadDataCubitStates> {
  static ReadDataCubit get(BuildContext context) => BlocProvider.of(context);

  ReadDataCubit() : super(ReadDataCubitInitialState());
  final Box _box = Hive.box(HiveConstants.wordsBox);
  LanguageFilter languageFilter = LanguageFilter.allWords;
  SortedBy sortedBy = SortedBy.time;
  SortingType sortingType = SortingType.descending;

  void updateLanguageFilter(LanguageFilter languageFilter) {
    this.languageFilter = languageFilter;
    getWords();
  }

  void updateSortedBy(SortedBy sortedBy) {
    this.sortedBy = sortedBy;
    getWords();
  }

  void updateSortingType(SortingType sortingType) {
    this.sortingType = sortingType;
    getWords();
  }

  void getWords() {
    try {
      emit(ReadDataCubitLoadingState());
      List<WordModel> wordsToReturn = List.from(
        _box.get(HiveConstants.wordsList, defaultValue: []),
      ).cast<WordModel>();
      _removeUnWantedWords(wordsToReturn);
      _applySorting(wordsToReturn);

      emit(ReadDataCubitSuccessState(words: wordsToReturn));
    } catch (e) {
      emit(ReadDataCubitFailedState(errorMessage: 'get has error: $e'));
    }
  }

  void _removeUnWantedWords(List<WordModel> wordsToReturn) {
    if (languageFilter == LanguageFilter.allWords) {
      return;
    }
    for (int i = 0; i < wordsToReturn.length; i++) {
      if (languageFilter == LanguageFilter.arabicOnly &&
              wordsToReturn[i].isArabic == false ||
          languageFilter == LanguageFilter.englishOnly &&
              wordsToReturn[i].isArabic) {
        wordsToReturn.removeAt(i);
        i--;
      }
    }
  }

  void _applySorting(List<WordModel> wordsToReturn) {
    if (sortedBy == SortedBy.time) {
      if (sortingType == SortingType.ascending) {
        // لعكس القائمة الأصلية مباشرة في الذاكرة
        _reverseListInPlace(wordsToReturn);
      }
    } else {
      // الترتيب حسب الطول
      wordsToReturn.sort(
        (WordModel a, WordModel b) => a.text.length.compareTo(b.text.length),
      );

      if (sortingType == SortingType.descending) {
        _reverseListInPlace(wordsToReturn);
      }
    }
  }

  // دالة مساعدة لعكس القائمة في مكانها
  void _reverseListInPlace<T>(List<T> list) {
    int i = 0;
    int j = list.length - 1;
    while (i < j) {
      var temp = list[i];
      list[i] = list[j];
      list[j] = temp;
      i++;
      j--;
    }
  }
}

enum LanguageFilter { arabicOnly, englishOnly, allWords }

enum SortedBy { time, wordLength }

enum SortingType { ascending, descending }
