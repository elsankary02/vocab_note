import 'package:flutter/material.dart';

import '../utils/extensions/extension.dart';

class CustomWordsBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  final int colorCode;

  const CustomWordsBtn({
    super.key,
    this.onTap,
    required this.title,
    required this.colorCode,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Color(colorCode),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.onSurface,
            ),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
