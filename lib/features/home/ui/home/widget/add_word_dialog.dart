import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/functions/show_snakbar_message.dart';
import '../../../../../core/utils/extensions/extension.dart';
import '../../../logic/read_cubit/read_data_cubit.dart';
import '../../../logic/write_cubit/write_data_cubit.dart';
import 'dialog_actions_row_widget.dart';
import 'header_dialog_widget.dart';
import 'text_form_field_widget.dart';

class AddWordDialog extends StatefulWidget {
  const AddWordDialog({super.key});

  @override
  State<AddWordDialog> createState() => _AddWordDialogState();
}

class _AddWordDialogState extends State<AddWordDialog> {
  final _formKey = GlobalKey<FormState>();
  final textController = TextEditingController();

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  Future<void> _submitData() async {
    if (!_formKey.currentState!.validate()) return;

    await context.read<WriteDataCubit>().addWord();
    if (!context.mounted) return;

    context.read<ReadDataCubit>().getWords();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WriteDataCubit, WriteDataState>(
      listener: (context, state) {
        if (state is WriteDataFailuer) {
          showSnakBarMessage(
            isError: true,
            message: state.errMesssage,
            context,
          );
        }
      },
      builder: (context, state) {
        final h20 = context.h * 0.02;

        return AlertDialog(
          contentPadding: EdgeInsets.symmetric(horizontal: h20, vertical: h20),
          insetPadding: EdgeInsets.symmetric(horizontal: h20),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            // side: BorderSide(
            //   color: Color().withValues(alpha: 0.8),
            //   width: 1.5,
            // ),
          ),
          backgroundColor: context.theme.scaffoldBackgroundColor,
          actions: [
            Form(
              key: _formKey,
              child: SizedBox(
                width: context.w,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: h20),
                    HeaderDialogWidget(title: "addNewWord".tr()),

                    SizedBox(height: h20),

                    SizedBox(height: h20),
                    TextFormFieldWidget(
                      textController: textController,
                      labelText: "enterWord".tr(),
                      validatorIsEmpty: "wordRequired".tr(),
                      validatorLength: "wordTooShort".tr(),
                    ),

                    const SizedBox(height: 24),
                    DialogActionsRowWidget(onSubmit: _submitData),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
