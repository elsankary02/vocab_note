import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/components/default_primary_btn.dart';
import '../../../../../core/utils/extensions/extension.dart';

/// صف الأزرار الخاص بالـ Dialog (يحتوي على زر الإلغاء وزر التأكيد)
class DialogActionsRowWidget extends StatelessWidget {
  final VoidCallback? onSubmit;
  final Color colorCode;
  final bool isLoading;

  const DialogActionsRowWidget({
    super.key,
    required this.colorCode,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: DefaultPrimaryBtn(
            height: 48,
            title: "cancel".tr(),
            style: context.textTheme.titleSmall?.copyWith(
              color: colorCode,
              fontWeight: FontWeight.w600,
            ),
            side: BorderSide(color: colorCode, width: 2),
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
            backgroundColor: colorCode,
            borderRadius: BorderRadius.circular(14),
            isLoading: isLoading,
            title: "done".tr(),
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
