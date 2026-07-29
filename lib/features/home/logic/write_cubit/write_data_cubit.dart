import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/utils/constants/app_string.dart';
import '../../data/model/word_model.dart';

part 'write_data_state.dart';

class WriteDataCubit extends Cubit<WriteDataState> {
  WriteDataCubit() : super(WriteDataInitial());

  Box get box => Hive.box(AppString.wordsBox);
  String text = "";
  bool isArabic = true;

  void updateText({required String text}) {
    this.text = text;
    emit(WriteDataSuccess());
  }

  void updateIsArabic({required bool isArabic}) {
    this.isArabic = isArabic;
    emit(WriteDataSuccess());
  }

  Future<void> addSimilarWord(int indexAtDatabase) async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words[indexAtDatabase] = words[indexAtDatabase].addSimilarWord(text);
        await _boxputData(words);
      },
      errMesssage: "We have problem when we Add Similar Word, please try again",
    );
  }

  Future<void> deleteSimilarWord(
    int indexAtDatabase,
    int indexAtSimilarWord,
    bool isArabicSimilarWord,
  ) async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words[indexAtDatabase] = words[indexAtDatabase].removeSimilarWord(
          indexAtSimilarWord,
        );
        await _boxputData(words);
      },
      errMesssage:
          "We have problem when we Delete Similar Word, please try again",
    );
  }

  Future<void> addExample(int indexAtDatabase) async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words[indexAtDatabase] = words[indexAtDatabase].addExample(text);
        await _boxputData(words);
      },
      errMesssage: "We have problem when we Add Example, please try again",
    );
  }

  Future<void> deleteExample(
    int indexAtDatabase,
    int indexAtExample,
    bool isArExample,
  ) async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words[indexAtDatabase] = words[indexAtDatabase].removeExample(
          indexAtExample,
        );
        await _boxputData(words);
      },
      errMesssage: "We have problem when we Delete Example, please try again",
    );
  }

  Future<void> addWord() async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words.add(
          WordModel(
            indexAtDatabase: words.length,
            text: text,
            isArabic: isArabic,
          ),
        );
        await _boxputData(words);
      },
      errMesssage: "We have problem when we Add word, please try again",
    );
  }

  Future<void> deleteWord(int indexAtDatabase) async {
    await _tryCatch(
      callMethod: () async {
        List<WordModel> words = _getWordsFromDataBase();
        words.removeAt(indexAtDatabase);
        for (var i = indexAtDatabase; i < words.length; i++) {
          words[i] = words[i].decrementIndexAtDatabase();
        }
        await _boxputData(words);
      },
      errMesssage: "We have problem when we Delete word, please try again",
    );
  }

  Future<void> _tryCatch({
    required Future<void> Function() callMethod,
    required String errMesssage,
  }) async {
    emit(WriteDataLoading());
    try {
      await callMethod();
      emit(WriteDataSuccess());
    } catch (e) {
      emit(WriteDataFailuer(errMesssage: errMesssage));
    }
  }

  Future<void> _boxputData(List<WordModel> words) async =>
      await box.put(AppString.wordsList, words);

  List<WordModel> _getWordsFromDataBase() => List.from(
    box.get(AppString.wordsList, defaultValue: []),
  ).cast<WordModel>();
}
