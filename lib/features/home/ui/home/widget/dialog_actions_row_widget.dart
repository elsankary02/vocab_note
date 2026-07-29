import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_app/core/theme/app_colors.dart';

import '../../../../../core/components/default_primary_btn.dart';
import '../../../../../core/utils/extensions/extension.dart';

class DialogActionsRowWidget extends StatelessWidget {
  final VoidCallback? onSubmit;
  final String? titleDone, titleCancel;
  final Color? disabledBackgroundColor, backgroundColor;
  final bool isLoading;

  const DialogActionsRowWidget({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
    this.titleDone,
    this.titleCancel,
    this.disabledBackgroundColor = AppColors.primary,
    this.backgroundColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: DefaultPrimaryBtn(
            height: 48,
            title: titleCancel ?? "cancel".tr(),
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(
              color: context.onSurface.withValues(alpha: 0.15),
              width: 1,
            ),
            backgroundColor: context.surface,

            borderRadius: BorderRadius.circular(14),
            isLoading: isLoading,

            onTap: isLoading ? null : () => context.pop(),
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          flex: 2,
          child: DefaultPrimaryBtn(
            height: 48,
            borderRadius: BorderRadius.circular(14),
            isLoading: isLoading,
            backgroundColor: backgroundColor,
            disabledBackgroundColor: disabledBackgroundColor,
            title: titleDone ?? "done".tr(),
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            onTap: onSubmit,
          ),
        ),
      ],
    );
  }
}
