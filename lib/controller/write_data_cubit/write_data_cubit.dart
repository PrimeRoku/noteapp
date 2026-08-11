import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:projects/controller/write_data_cubit/write_data_cubit_states.dart';
import 'package:projects/core/constants/hive_constants.dart';
import 'package:projects/core/model/wordmodel.dart';
import 'package:projects/utils/styles/colors_manager.dart';


class WriteDataCubit extends Cubit<WriteDataCubitStates> {
  WriteDataCubit() : super(WriteDataInitialState());

  static WriteDataCubit get(BuildContext context) => BlocProvider.of(context);

  String text = '';
  bool isArabic = true;
  int colorCode = ColorsManager.colors[0];
  final Box _box = Hive.box(HiveConstants.wordsBox);

  void updateText(String text) {
    this.text = text;
  }



  void updateIsArabic(bool isArabic) {
    this.isArabic = isArabic;
    emit(WriteDataInitialState());
  }

  void updateColor(int colorCode) {
    this.colorCode = colorCode;
    emit(WriteDataInitialState());
  }

  void addWord() {
    _tryCatch('there is a Problem with add data', () {
      List<WordModel> words = _getListOfWords();
      words.add(
        WordModel(
          indexAtDatabase: words.length,
          text: text,
          isArabic: isArabic,
          colorCode: colorCode,
        ),
      );
      _box.put(HiveConstants.wordsList, words);
    });
  }

  void deleteWord(int index) {
    _tryCatch('there was an error while delete word', () {
      List<WordModel> words = _getListOfWords();
      words.removeAt(index);
      for (int i = index; i < words.length; i++) {
        words[i] = words[i].decrementIndexAtDataBase();
      }
      _box.put(HiveConstants.wordsList, words);
    });
  }

  void addSimilarWord(int indexAtDataBase) {
    _tryCatch('there was an error while add similar word', () {
      List<WordModel> words = _getListOfWords();
      words[indexAtDataBase] = words[indexAtDataBase].addSimilarWord(
        isArabic,
        text,
      );
      _box.put(HiveConstants.wordsList, words);
    });
  }

  void addExample(int indexAtDataBase) {
    _tryCatch('there was an error while add example', () {
      List<WordModel> words = _getListOfWords();
      words[indexAtDataBase] = words[indexAtDataBase].addExampleWord(
        isArabic,
        text,
      );
      _box.put(HiveConstants.wordsList, words);
    });
  }

  void deleteSimilarWord(
      int indexAtDataBase,
      int indexAtSimilarWord,
      bool isArabicSimilarWord,
      ) {
    _tryCatch('there was an error while delete similar word', () {
      List<WordModel> words = _getListOfWords();
      words[indexAtDataBase] = words[indexAtDataBase].deleteSimilarWord(
        isArabicSimilarWord,
        indexAtSimilarWord,
      );
      _box.put(HiveConstants.wordsList, words);
    });
  }

  void deleteExample(
      int indexAtDataBase,
      int indexAtExample,
      bool isArabicExample,
      ) {
    _tryCatch('there was an error while delete Example', () {
      List<WordModel> words = _getListOfWords();
      words[indexAtDataBase] = words[indexAtDataBase].deleteExampleWord(
        isArabicExample,
        indexAtExample,
      );
      _box.put(HiveConstants.wordsList, words);
    });
  }

  List<WordModel> _getListOfWords() =>
      List.from(_box.get(HiveConstants.wordsList,defaultValue: [])).cast<WordModel>();

  void _tryCatch(String errorMessage, VoidCallback tryMethod) {
    emit(WriteDataLoadingState());
    try {
      tryMethod.call();
      emit(WriteDataSuccessState());
    } catch (error) {
      emit(WriteDataFailedState(errorMessage: '$errorMessage:$error'));
    }
  }
}
