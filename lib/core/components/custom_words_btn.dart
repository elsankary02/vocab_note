import 'package:flutter/material.dart';
import 'package:note_app/core/theme/app_colors.dart';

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
        decoration: BoxDecoration(color: AppColors.black),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20.0),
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
