import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/extensions/extension.dart';
import '../widget/add_word_dialog.dart';
import '../widget/word_list_builder.dart';
import '../widget/words_header_with_filter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size20 = context.h * 0.02;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: size20, right: size20, top: size20),
          child: Column(
            children: [
              WordsHeaderWithFilter(),
              Expanded(child: WordListBuilder()),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AddWordDialog(),
        ),
        shape: const CircleBorder(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.white, size: 24),
      ),
    );
  }
}
