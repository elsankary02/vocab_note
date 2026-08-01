import 'package:flutter/material.dart';

import '../../features/home/data/model/word_model.dart';
import '../utils/extensions/extension.dart';
import 'default_delete_dialog.dart';

class DefaultListTileDetails extends StatelessWidget {
  final String title, contentMsg, titleMsg;
  final VoidCallback onSubmit;
  final WordModel word;
  final int index;
  const DefaultListTileDetails({
    super.key,
    required this.word,
    required this.title,
    required this.index,
    required this.onSubmit,
    required this.contentMsg,
    required this.titleMsg,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: context.h * 0.015,
        right: context.w * 0.03,
        left: context.w * 0.03,
      ),
      child: ListTile(
        contentPadding: EdgeInsets.only(left: 10),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(9),
          side: BorderSide(
            color: context.onSurface.withValues(alpha: 0.15),
            width: 1.5,
          ),
        ),
        tileColor: context.surface,
        leading: Icon(Icons.drag_indicator, color: context.primary),

        title: Text(
          title,
          maxLines: 5,
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: context.onSurface,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          onPressed: () => showDialog(
            context: context,
            barrierDismissible: false,

            builder: (context) => DeleteDialogWidget(
              word: word,
              onSubmit: onSubmit,
              contentMsg: contentMsg,
              titleMsg: titleMsg,
            ),
          ),
          icon: Icon(
            Icons.delete_outline_rounded,
            color: context.theme.colorScheme.error,
          ),
        ),
      ),
    );
  }
}
