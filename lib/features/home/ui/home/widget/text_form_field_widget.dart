import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/default_text_form_feild.dart';
import '../../../logic/write_cubit/write_data_cubit.dart';

class TextFormFieldWidget extends StatelessWidget {
  final TextEditingController textController;
  final String labelText, validatorIsEmpty, validatorLength;
  const TextFormFieldWidget({
    super.key,
    required this.textController,
    required this.labelText,
    required this.validatorIsEmpty,
    required this.validatorLength,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTextFormField(
      labelText: labelText,
      controller: textController,
      onChanged: (value) =>
          context.read<WriteDataCubit>().updateText(text: value),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return validatorIsEmpty;
        }

        if (value.trim().length < 2) {
          return validatorLength;
        }

        return null;
      },
    );
  }
}
