import 'package:flutter/material.dart';
import 'package:note_app/core/utils/extensions/extension.dart';

class BuildCardWrapper extends StatelessWidget {
  final Widget child;
  const BuildCardWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.onSurface.withValues(alpha: 0.15)),
      ),
      child: child,
    );
  }
}
