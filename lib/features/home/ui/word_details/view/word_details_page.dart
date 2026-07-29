import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../data/model/word_model.dart';
import '../../../logic/read_cubit/read_data_cubit.dart';
import '../../../logic/write_cubit/write_data_cubit.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/custom_input_dialog_widget.dart';
import '../widget/language_list_tile.dart';
import '../widget/section_header_add_button.dart';

class WordDetailsPage extends StatelessWidget {
  final WordModel wordModel;
  const WordDetailsPage({super.key, required this.wordModel});

  @override
  Widget build(BuildContext context) {
    final titleStyle = context.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.bold,
      color: context.theme.colorScheme.primary,
    );

    return Scaffold(
      appBar: _buildAppBarFunc(context: context, word: wordModel),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: context.h * 0.02,
          vertical: context.h * 0.02,
        ),
        children: [
          // 1. Word Main Section
          BuildCardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "word".tr(),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.onSurface.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: context.h * 0.01),
                LanguageListTile(wordModel: wordModel),
              ],
            ),
          ),

          SizedBox(height: context.h * 0.02),

          //! 2. Similar Words Section
          BuildCardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeaderAddButton(
                  title: "similarWords".tr(),
                  style: titleStyle,
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) {
                      final writeCubit = context.read<WriteDataCubit>();
                      final readCubit = context.read<ReadDataCubit>();
                      return CustomInputDialogWidget(
                        title: "add_similar".tr(),
                        labelText: "new_similar_word".tr(),

                        onSubmit: (value) {
                          writeCubit.updateText(text: value.trim());
                          writeCubit.addSimilarWord(wordModel.indexAtDatabase);
                          readCubit.getWords();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: context.h * 0.02),

          //! 3. Examples Section
          BuildCardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeaderAddButton(
                  title: "examples".tr(),
                  style: titleStyle,
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) {
                      final writeCubit = context.read<WriteDataCubit>();
                      final readCubit = context.read<ReadDataCubit>();
                      return CustomInputDialogWidget(
                        title: "add_example".tr(),
                        labelText: "new_example".tr(),
                        onSubmit: (value) {
                          writeCubit.updateText(text: value.trim());
                          writeCubit.addExample(wordModel.indexAtDatabase);
                          readCubit.getWords();
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBarFunc({
    required BuildContext context,
    required WordModel word,
  }) {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      title: Text(
        "wordDetails".tr(),
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: const Icon(Icons.arrow_back_ios_new_outlined, size: 20),
      ),
      actions: [
        IconButton(
          onPressed: () async {
            final writeCubit = context.read<WriteDataCubit>();
            final readCubit = context.read<ReadDataCubit>();

            await writeCubit.deleteWord(word.indexAtDatabase);

            readCubit.getWords();

            if (context.mounted) {
              context.pop();
            }
          },
          icon: Icon(
            Icons.delete_outline_rounded,
            color: context.theme.colorScheme.error,
          ),
        ),
      ],
    );
  }
}

class BuildCardWrapper extends StatelessWidget {
  final Widget child;
  const BuildCardWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.onSurface.withValues(alpha: 0.15)),
      ),
      child: child,
    );
  }
}
