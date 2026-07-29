import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:note_app/core/components/default_list_tile_details.dart';
import 'package:note_app/features/home/data/model/word_model.dart';
import 'package:note_app/features/home/logic/read_cubit/read_data_cubit.dart';
import 'package:note_app/features/home/logic/write_cubit/write_data_cubit.dart';

class SimilarListBuilder extends StatelessWidget {
  final WordModel wordModel;
  const SimilarListBuilder({super.key, required this.wordModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadDataCubit, ReadDataState>(
      builder: (context, state) {
        if (state is ReadDataSuccess) {
          final word = state.words.firstWhere(
            (e) => e.indexAtDatabase == wordModel.indexAtDatabase,
          );

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: word.similarWords.length,
            itemBuilder: (context, index) {
              return DefaultListTileDetails(
                word: word,
                title: word.similarWords[index],
                index: index,
                titleMsg: "delete_similar_word_title".tr(),
                contentMsg: "delete_similar_word_confirmation".tr(),
                onSubmit: () async {
                  final writeCubit = context.read<WriteDataCubit>();
                  final readCubit = context.read<ReadDataCubit>();
                  await writeCubit.deleteSimilarWord(
                    wordModel.indexAtDatabase,
                    index,
                  );

                  readCubit.getWords();

                  context.pop();
                },
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
