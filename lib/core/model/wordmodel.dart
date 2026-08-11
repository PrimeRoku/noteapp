class WordModel {
  final int indexAtDatabase;
  final String text;
  final bool isArabic;
  final int colorCode;
  final List<String> arabicSimilarWords;
  final List<String> englishSimilarWords;
  final List<String> arabicExamples;
  final List<String> englishExamples;

  WordModel({
    required this.indexAtDatabase,
    required this.text,
    required this.isArabic,
    required this.colorCode,
    this.arabicSimilarWords = const [],
    this.englishSimilarWords = const [],
    this.arabicExamples = const [],
    this.englishExamples = const [],
  });

  WordModel addSimilarWord(bool isArabic, String newWord) {
    List<String> newSimilarWords = _initializeNewSimilarWords(isArabic);
    newSimilarWords.add(newWord);
    return _newSimilarWordModel(isArabic, newSimilarWords);
  }

  WordModel deleteSimilarWord(bool isArabic, int index) {
    List<String> newSimilarWords = _initializeNewSimilarWords(isArabic);
    newSimilarWords.removeAt(index);
    return _newSimilarWordModel(isArabic, newSimilarWords);
  }

  WordModel addExampleWord(bool isArabic, String newWord) {
    List<String> newExampleWords = _initializeNewExampleWords(isArabic);
    newExampleWords.add(newWord);
    return _newExampleWordModel(isArabic, newExampleWords);
  }

  WordModel deleteExampleWord(bool isArabic, int index) {
    List<String> newExampleWords = _initializeNewExampleWords(isArabic);
    newExampleWords.removeAt(index);
    return _newExampleWordModel(isArabic, newExampleWords);
  }

  WordModel decrementIndexAtDataBase() {
    return WordModel(
      indexAtDatabase: indexAtDatabase - 1,
      text: text,
      isArabic: isArabic,
      colorCode: colorCode,
      englishExamples: englishExamples,
      arabicExamples: arabicExamples,
      englishSimilarWords: englishSimilarWords,
      arabicSimilarWords: arabicSimilarWords,
    );
  }

  List<String> _initializeNewSimilarWords(bool isArabic) {
    return isArabic
        ? List.from(arabicSimilarWords)
        : List.from(englishSimilarWords);
  }

  WordModel _newSimilarWordModel(bool isArabic, List<String> newSimilarWords) {
    return WordModel(
      indexAtDatabase: indexAtDatabase,
      text: text,
      isArabic: isArabic,
      colorCode: colorCode,
      arabicSimilarWords: isArabic ? newSimilarWords : arabicSimilarWords,
      englishSimilarWords: !isArabic ? newSimilarWords : englishSimilarWords,
      arabicExamples: arabicExamples,
      englishExamples: englishExamples,
    );
  }

  WordModel _newExampleWordModel(bool isArabic, List<String> newExampleWords) {
    return WordModel(
      indexAtDatabase: indexAtDatabase,
      text: text,
      isArabic: isArabic,
      colorCode: colorCode,
      arabicSimilarWords: arabicSimilarWords,
      englishSimilarWords: englishSimilarWords,
      arabicExamples: isArabic ? newExampleWords : arabicExamples,
      englishExamples: !isArabic ? newExampleWords : englishExamples,
    );
  }

  List<String> _initializeNewExampleWords(bool isArabic) {
    return isArabic ? List.from(arabicExamples) : List.from(englishExamples);
  }
}
