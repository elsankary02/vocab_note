import 'package:flutter/material.dart';

import '../../../../../core/utils/constants/app_string.dart';
import '../../../../../core/utils/extensions/extension.dart';

class HeaderDialogWidget extends StatelessWidget {
  final String title;
  final Color? color;
  const HeaderDialogWidget({super.key, required this.title, this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: color ?? context.secondary,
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
