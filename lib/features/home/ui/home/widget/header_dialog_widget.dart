import 'package:flutter/material.dart';
import 'package:note_app/core/utils/constants/app_string.dart';
import 'package:note_app/core/utils/extensions/extension.dart';

class HeaderDialogWidget extends StatelessWidget {
  final String title;
  final int colorCode;

  const HeaderDialogWidget({
    super.key,
    required this.title,
    required this.colorCode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: Color(colorCode),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: context.textTheme.titleLarge?.copyWith(
            fontFamily: AppString.sofiaPro,
            fontWeight: FontWeight.bold,
            color: context.onSurface,
          ),
        ),
      ],
    );
  }
}
