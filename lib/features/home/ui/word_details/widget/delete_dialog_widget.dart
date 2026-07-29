import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:note_app/core/theme/app_colors.dart';
import 'package:note_app/core/utils/extensions/extension.dart';
import 'package:note_app/features/home/data/model/word_model.dart';
import 'package:note_app/features/home/ui/home/widget/dialog_actions_row_widget.dart';
import 'package:note_app/features/home/ui/home/widget/header_dialog_widget.dart';

class DeleteDialogWidget extends StatelessWidget {
  final WordModel word;
  final String contentMsg, titleMsg;
  final VoidCallback onSubmit;
  const DeleteDialogWidget({
    super.key,
    required this.word,
    required this.onSubmit,
    required this.contentMsg,
    required this.titleMsg,
  });

  @override
  Widget build(BuildContext context) {
    final redColor = AppColors.btnRed;
    final h20 = context.h * 0.02;
    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: h20, vertical: h20),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: context.onSurface.withValues(alpha: 0.15),
          width: 1.5,
        ),
      ),
      backgroundColor: context.theme.scaffoldBackgroundColor,
      title: HeaderDialogWidget(title: titleMsg, color: redColor),
      content: Text("$contentMsg"),
      actions: [
        DialogActionsRowWidget(
          titleDone: "delete".tr(),
          backgroundColor: redColor,
          onSubmit: onSubmit,
        ),
      ],
    );
  }
}
