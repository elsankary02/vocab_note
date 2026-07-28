import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_app/features/home/data/model/word_model.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/language_category_list_tile.dart';
import '../widget/localized_input_dialog.dart';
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
      appBar: _buildAppBarFunc(context: context),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: context.h * 0.02,
          vertical: context.h * 0.02,
        ),
        children: [
          // 1. Word Main Section
          buildCardWrapper(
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
                LanguageCategoryListTile(wordModel: wordModel),
              ],
            ),
          ),

          SizedBox(height: context.h * 0.02),

          //! 2. Similar Words Section
          buildCardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeaderAddButton(
                  title: "similarWords".tr(),
                  style: titleStyle,
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) {
                      return LocalizedInputDialog(
                        title: "add_similar".tr(),
                        labelText: "new_similar_word".tr(),
                        colorCode: wordModel.colorCode,
                        onSubmit: () {},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: context.h * 0.02),

          //! 3. Examples Section
          buildCardWrapper(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeaderAddButton(
                  title: "examples".tr(),
                  style: titleStyle,
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => LocalizedInputDialog(
                      title: "add_example".tr(),
                      labelText: "new_example".tr(),
                      onSubmit: () {},
                      colorCode: wordModel.colorCode,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBarFunc({required BuildContext context}) {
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
          onPressed: () {},
          icon: Icon(
            Icons.delete_outline_rounded,
            color: context.theme.colorScheme.error,
          ),
        ),
      ],
    );
  }
}

class buildCardWrapper extends StatelessWidget {
  final Widget child;
  const buildCardWrapper({super.key, required this.child});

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
