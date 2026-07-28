import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/language_category_list_tile.dart';
import '../widget/localized_input_dialog.dart';
import '../widget/section_header_add_button.dart';

class WordDetailsPage extends StatefulWidget {
  const WordDetailsPage({super.key});

  @override
  State<WordDetailsPage> createState() => _WordDetailsPageState();
}

class _WordDetailsPageState extends State<WordDetailsPage> {
  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.headlineSmall?.copyWith(
      fontWeight: FontWeight.w900,
    );
    return Scaffold(
      appBar: _buildAppBarFunc(context: context),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: context.h * 0.02,
          vertical: context.h * 0.02,
        ),
        children: [
          Text("word".tr(), style: style),
          SizedBox(height: context.h * .015),

          LanguageCategoryListTile(),
          SizedBox(height: context.h * .05),

          SectionHeaderAddButton(
            title: "similarWords".tr(),
            style: style,

            onTap: () => showDialog(
              context: context,
              builder: (context) => LocalizedInputDialog(
                title: "add_similar".tr(),
                lable: "new_similar_word".tr(),
                doneOnTap: () {},
              ),
            ),
          ),
          SizedBox(height: context.h * .015),
          SizedBox(height: context.h * .05),

          SectionHeaderAddButton(
            title: "examples".tr(),
            style: style,

            onTap: () => showDialog(
              context: context,
              builder: (context) => LocalizedInputDialog(
                title: "add_example".tr(),
                lable: "new_example".tr(),
                doneOnTap: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBarFunc({required BuildContext context}) {
    return AppBar(
      title: Text("wordDetails".tr()),
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: Icon(Icons.arrow_back_ios_new_outlined),
      ),

      actions: [IconButton(onPressed: () {}, icon: Icon(Icons.delete))],
    );
  }
}
