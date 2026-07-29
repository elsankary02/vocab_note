import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:note_app/core/theme/app_colors.dart';
import 'package:note_app/core/utils/extensions/extension.dart';
import 'package:note_app/features/home/data/model/word_model.dart';
import 'package:note_app/features/home/logic/read_cubit/read_data_cubit.dart';
import 'package:note_app/features/home/logic/write_cubit/write_data_cubit.dart';
import 'package:note_app/features/home/ui/home/widget/dialog_actions_row_widget.dart';
import 'package:note_app/features/home/ui/home/widget/header_dialog_widget.dart';

class DeleteDialogWidget extends StatefulWidget {
  final WordModel word;
  const DeleteDialogWidget({super.key, required this.word});

  @override
  State<DeleteDialogWidget> createState() => _DeleteDialogWidgetState();
}

class _DeleteDialogWidgetState extends State<DeleteDialogWidget> {
  Future<void> _onSubmit() async {
    final writeCubit = context.read<WriteDataCubit>();
    final readCubit = context.read<ReadDataCubit>();

    await writeCubit.deleteWord(widget.word.indexAtDatabase);

    readCubit.getWords();

    context.pop();
    context.pop();
  }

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
      title: HeaderDialogWidget(
        title: "delete_word_title".tr(),
        color: redColor,
      ),
      content: Text(
        "delete_word_confirmation".tr(namedArgs: {'word': widget.word.text}),
      ),
      actions: [
        DialogActionsRowWidget(
          titleDone: "delete".tr(),
          backgroundColor: redColor,
          onSubmit: _onSubmit,
        ),
      ],
    );
  }
}
