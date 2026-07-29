import 'package:flutter/material.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../../../data/model/word_model.dart';

class LanguageListTile extends StatelessWidget {
  final WordModel wordModel;
  final String? languageCode;
  final Widget? trailing;
  final VoidCallback? onPressed;
  const LanguageListTile({
    super.key,
    this.trailing,
    this.onPressed,
    this.languageCode,
    required this.wordModel,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        alignment: .center,
        height: context.h * 0.050,
        width: context.h * 0.050,
        decoration: BoxDecoration(
          color: context.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.drive_file_rename_outline_rounded,
          color: context.primary,
        ),
      ),
      title: Text(
        wordModel.text,
        style: context.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: context.onSurface,
        ),
      ),
      trailing:
          trailing ??
          (onPressed != null
              ? IconButton(
                  icon: Icon(Icons.delete, color: context.onSurface),
                  onPressed: onPressed,
                )
              : null),
      shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
