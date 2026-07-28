import 'package:flutter/material.dart';
import 'package:note_app/core/theme/app_colors.dart';
import 'package:note_app/features/home/ui/home/widget/add_word_dialog.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/grid_view_widget.dart';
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
              Expanded(child: GridViewWidget()),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => AddWordDialog(),
        ),
        shape: const CircleBorder(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.white, size: 24),
      ),
    );
  }
}
