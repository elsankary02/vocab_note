import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/components/default_list_tile_details.dart';
import '../../../data/model/word_model.dart';
import '../../../logic/read_cubit/read_data_cubit.dart';
import '../../../logic/write_cubit/write_data_cubit.dart';

class SimilarListBuilder extends StatelessWidget {
  final WordModel wordModel;
  const SimilarListBuilder({super.key, required this.wordModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadDataCubit, ReadDataState>(
      builder: (context, state) {
        if (state is ReadDataSuccess) {
          final index = state.words.indexWhere(
            (e) => e.indexAtDatabase == wordModel.indexAtDatabase,
          );

          if (index == -1) {
            return const SliverToBoxAdapter(child: SizedBox.shrink());
          }

          final word = state.words[index];

          return SliverList.builder(
            itemCount: word.similarWords.length,
            itemBuilder: (context, index) {
              return DefaultListTileDetails(
                word: word,
                title: word.similarWords[index],
                index: index,
                titleMsg: "delete_translation_title".tr(),
                contentMsg: "delete_translation_confirmation".tr(),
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

        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
