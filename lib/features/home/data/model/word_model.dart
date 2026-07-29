class WordModel {
  final int indexAtDatabase;
  final String text;
  final bool isArabic;
  final List<String> similarWords;
  final List<String> examples;

  const WordModel({
    required this.indexAtDatabase,
    required this.text,
    required this.isArabic,
    this.similarWords = const [],
    this.examples = const [],
  });

  WordModel copyWith({
    int? indexAtDatabase,
    String? text,
    int? colorCode,
    bool? isArabic,
    List<String>? similarWords,
    List<String>? examples,
  }) => WordModel(
    indexAtDatabase: indexAtDatabase ?? this.indexAtDatabase,
    text: text ?? this.text,
    isArabic: isArabic ?? this.isArabic,
    similarWords: similarWords ?? this.similarWords,
    examples: examples ?? this.examples,
  );

  //! Index At Database
  WordModel decrementIndexAtDatabase() =>
      copyWith(indexAtDatabase: indexAtDatabase - 1);

  //! Similar Words
  WordModel addSimilarWord(String similarWord) =>
      copyWith(similarWords: _copyAndAdd(similarWords, similarWord));

  WordModel removeSimilarWord(int index) =>
      copyWith(similarWords: _copyAndRemove(similarWords, index));

  //! Examples
  WordModel addExample(String example) =>
      copyWith(examples: _copyAndAdd(examples, example));

  WordModel removeExample(int index) =>
      copyWith(examples: _copyAndRemove(examples, index));

  //! List Helpers
  List<String> _copyAndAdd(List<String> list, String value) =>
      List<String>.from(list)..add(value);

  List<String> _copyAndRemove(List<String> list, int index) =>
      List<String>.from(list)..removeAt(index);
}
