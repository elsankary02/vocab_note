import 'package:flutter/material.dart';

import '../../../../../core/utils/extensions/extension.dart';

class SectionHeaderAddButton extends StatelessWidget {
  final TextStyle? style;
  final String title;
  final VoidCallback? onTap;

  const SectionHeaderAddButton({
    super.key,
    required this.onTap,
    this.style,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(title, style: style),
        GestureDetector(
          onTap: onTap,
          child: Icon(Icons.add, color: context.onSurface),
        ),
      ],
    );
  }
}
