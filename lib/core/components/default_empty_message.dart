import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:note_app/core/utils/constants/app_lotties.dart';
import 'package:note_app/core/utils/extensions/extension.dart';

class DefaultEmptyMessage extends StatelessWidget {
  const DefaultEmptyMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(AppLotties.emptyState, height: 120, width: 120),
            SizedBox(height: 20),
            Text(
              "noWordsFound".tr(),
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            Text(
              "addFirstWordHint".tr(),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.onSurface.withValues(alpha: 0.5),
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
