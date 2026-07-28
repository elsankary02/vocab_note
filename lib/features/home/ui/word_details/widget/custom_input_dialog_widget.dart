import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:note_app/features/home/ui/home/widget/dialog_actions_row_widget.dart';
import 'package:note_app/features/home/ui/home/widget/header_dialog_widget.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../../home/widget/text_form_field_widget.dart';

class CustomInputDialogWidget extends StatefulWidget {
  final String title;
  final String labelText;
  final int colorCode;
  final VoidCallback? onSubmit;
  const CustomInputDialogWidget({
    super.key,
    required this.title,
    required this.labelText,
    this.onSubmit,
    required this.colorCode,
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

  @override
  Widget build(BuildContext context) {
    final h20 = context.h * 0.02;

    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: h20, vertical: h20),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),

      title: HeaderDialogWidget(
        title: widget.title,
        colorCode: widget.colorCode,
      ),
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
      actions: [
        DialogActionsRowWidget(
          colorCode: Color(widget.colorCode),
          onSubmit: widget.onSubmit,
        ),
      ],
    );
  }
}
