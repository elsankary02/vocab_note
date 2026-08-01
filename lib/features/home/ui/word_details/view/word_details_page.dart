import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/components/default_delete_dialog.dart';
import '../../../../../core/utils/extensions/extension.dart';
import '../../../data/model/word_model.dart';
import '../../../logic/read_cubit/read_data_cubit.dart';
import '../../../logic/write_cubit/write_data_cubit.dart';
import '../widget/build_card_wrapper.dart';
import '../widget/custom_input_dialog_widget.dart';
import '../widget/example_list_builder.dart';
import '../widget/language_list_tile.dart';
import '../widget/section_header_add_button.dart';
import '../widget/similar_list_builder.dart';

class WordDetailsPage extends StatefulWidget {
  final WordModel wordModel;
  const WordDetailsPage({super.key, required this.wordModel});

  @override
  State<WordDetailsPage> createState() => _WordDetailsPageState();
}

class _WordDetailsPageState extends State<WordDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final titleStyle = context.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.bold,
      color: context.onSurface,
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "wordDetails".tr(),
          style: context.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new_outlined, size: 20),
        ),
        actions: [IconBtnAction(wordModel: widget.wordModel)],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.w * 0.02),

        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            //! 1. Word Main Section
            SliverToBoxAdapter(
              child: BuildCardWrapper(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "word".tr(),
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.onSurface.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: context.h * 0.005),
                    LanguageListTile(wordModel: widget.wordModel),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: context.h * 0.02)),

            //! 2. Similar Words Section
            SliverToBoxAdapter(
              child: BuildCardWrapper(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeaderAddButton(
                      title: "translations".tr(),
                      style: titleStyle,
                      onTap: () => showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) {
                          final writeCubit = context.read<WriteDataCubit>();
                          final readCubit = context.read<ReadDataCubit>();
                          return CustomInputDialogWidget(
                            title: "add_translation".tr(),
                            labelText: "new_translation".tr(),

                            onSubmit: (value) {
                              writeCubit.updateText(text: value.trim());
                              writeCubit.addSimilarWord(
                                widget.wordModel.indexAtDatabase,
                              );
                              readCubit.getWords();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: context.h * 0.015)),
            SimilarListBuilder(wordModel: widget.wordModel),

            //! 3. Examples Section
            SliverToBoxAdapter(
              child: BuildCardWrapper(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeaderAddButton(
                      title: "examples".tr(),
                      style: titleStyle,
                      onTap: () => showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) {
                          final writeCubit = context.read<WriteDataCubit>();
                          final readCubit = context.read<ReadDataCubit>();
                          return CustomInputDialogWidget(
                            title: "add_example".tr(),
                            labelText: "new_example".tr(),
                            onSubmit: (value) {
                              writeCubit.updateText(text: value.trim());
                              writeCubit.addExample(
                                widget.wordModel.indexAtDatabase,
                              );
                              readCubit.getWords();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: context.h * 0.015)),
            ExampleListBuilder(wordModel: widget.wordModel),
          ],
        ),
      ),
    );
  }
}

class IconBtnAction extends StatefulWidget {
  final WordModel wordModel;

  const IconBtnAction({super.key, required this.wordModel});

  @override
  State<IconBtnAction> createState() => _IconBtnActionState();
}

class _IconBtnActionState extends State<IconBtnAction> {
  Future<void> _onSubmit() async {
    final writeCubit = context.read<WriteDataCubit>();
    final readCubit = context.read<ReadDataCubit>();

    await writeCubit.deleteWord(widget.wordModel.indexAtDatabase);

    if (!mounted) return;

    context.pop();
    context.pop();

    readCubit.getWords();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) => DeleteDialogWidget(
          titleMsg: "delete_word_title".tr(),
          contentMsg: "delete_word_confirmation".tr(
            namedArgs: {'word': widget.wordModel.text},
          ),
          word: widget.wordModel,
          onSubmit: _onSubmit,
        ),
      ),
      icon: Icon(
        Icons.delete_outline_rounded,
        color: context.theme.colorScheme.error,
      ),
    );
  }
}
