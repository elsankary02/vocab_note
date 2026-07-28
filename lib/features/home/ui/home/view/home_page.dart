import 'package:flutter/material.dart';
import 'package:note_app/core/theme/app_colors.dart';
import 'package:note_app/features/home/ui/home/widget/alert_dialog_widget.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/build_title_and_filter_widget.dart';
import '../widget/grid_view_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (context) => AlertDialogWidget(),
        ),
        shape: const CircleBorder(),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.white, size: 24),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.h * 0.02),
          child: Column(
            children: [
              BuildTitleAndFilterWidget(),
              Expanded(child: GridViewWidget()),
            ],
          ),
        ),
      ),
    );
  }
}
