import 'package:projects/core/model/wordmodel.dart';

abstract class ReadDataCubitStates {}

class ReadDataCubitInitialState extends ReadDataCubitStates {}

class ReadDataCubitLoadingState extends ReadDataCubitStates {}

class ReadDataCubitSuccessState extends ReadDataCubitStates {
  List<WordModel> words;

  ReadDataCubitSuccessState({required this.words});
}

class ReadDataCubitFailedState extends ReadDataCubitStates {
  final String errorMessage;

  ReadDataCubitFailedState({required this.errorMessage});
}
