import 'package:flutter/material.dart';
import 'package:note_app/features/home/data/model/word_model.dart';

import '../../../../../core/utils/extensions/extension.dart';

class LanguageCategoryListTile extends StatelessWidget {
  final WordModel wordModel;
  final String? languageCode;
  final Widget? trailing;
  final VoidCallback? onPressed;
  const LanguageCategoryListTile({
    super.key,
    this.trailing,
    this.onPressed,
    this.languageCode,
    required this.wordModel,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsetsDirectional.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      leading: Container(
        alignment: .center,
        height: context.h * 0.050,
        width: context.h * 0.050,
        decoration: BoxDecoration(
          color: context.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.drive_file_rename_outline_rounded),
      ),
      title: Text(
        wordModel.text,
        style: context.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          color: context.onSurface,
        ),
      ),
      trailing:
          trailing ??
          (onPressed == null
              ? null
              : IconButton(
                  icon: Icon(Icons.delete, color: context.onSurface),
                  onPressed: onPressed,
                )),
      shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
