import 'package:flutter/material.dart';

import '../utils/extensions/extension.dart';

class CustomWordsBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final String title;
  const CustomWordsBtn({super.key, this.onTap, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.surface,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: context.onSurface.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20.0),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.onSurface,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
