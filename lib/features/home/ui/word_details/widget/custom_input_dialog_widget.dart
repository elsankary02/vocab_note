import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../../home/widget/dialog_actions_row_widget.dart';
import '../../home/widget/header_dialog_widget.dart';
import '../../home/widget/text_form_field_widget.dart';

class CustomInputDialogWidget extends StatefulWidget {
  final String title;
  final String labelText;
  final ValueChanged<String>? onSubmit;
  const CustomInputDialogWidget({
    super.key,
    required this.title,
    required this.labelText,
    this.onSubmit,
  });

  @override
  State<CustomInputDialogWidget> createState() =>
      _CustomInputDialogWidgetState();
}

class _CustomInputDialogWidgetState extends State<CustomInputDialogWidget> {
  final _formKey = GlobalKey<FormState>();
  final textController = TextEditingController();
  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    widget.onSubmit?.call(textController.text.trim());
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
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

      title: HeaderDialogWidget(title: widget.title),
      content: Form(
        key: _formKey,
        child: SizedBox(
          width: context.w,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormFieldWidget(
                textController: textController,
                labelText: widget.labelText,
                validatorIsEmpty: 'field_required'.tr(),
                validatorLength: 'min_length_error'.tr(),
              ),
            ],
          ),
        ),
      ),
      actions: [DialogActionsRowWidget(onSubmit: _submitForm)],
    );
  }
}
