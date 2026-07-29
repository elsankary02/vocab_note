import 'package:flutter/material.dart';
import 'package:note_app/core/utils/extensions/extension.dart';
import 'package:note_app/features/home/data/model/word_model.dart';
import 'package:note_app/features/home/ui/word_details/widget/delete_dialog_widget.dart';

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
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      child: ListTile(
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(9),
          side: BorderSide(
            color: context.onSurface.withValues(alpha: 0.15),
            width: 1.5,
          ),
        ),
        tileColor: context.surface,
        leading: ReorderableDragStartListener(
          index: index,
          child: Icon(Icons.drag_indicator, color: context.primary),
        ),
        title: Text(
          title,
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: context.onSurface,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          onPressed: () => showDialog(
            context: context,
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
