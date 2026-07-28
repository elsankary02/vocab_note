import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:note_app/features/home/ui/home/widget/filter_dialog_widget.dart';

import '../../../../../core/utils/constants/app_string.dart';
import '../../../../../core/utils/constants/app_svg.dart';
import '../../../../../core/utils/extensions/extension.dart';

class WordsHeaderWithFilter extends StatelessWidget {
  final String title;
  final VoidCallback? onFilterTap;

  const WordsHeaderWithFilter({
    super.key,
    this.title = "All Words",
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: context.h * 0.02),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // تم تصحيح الخطأ هنا
        children: [
          Text(
            title,
            style: context.textTheme.headlineMedium?.copyWith(
              fontFamily: AppString.sofiaPro,
              fontWeight: FontWeight.w800,
              color: context.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          InkWell(
            onTap:
                onFilterTap ??
                () => showDialog(
                  context: context,
                  builder: (context) => const FilterDialogWidget(),
                ),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: context.h * 0.050,
              width: context.h * 0.050,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.12)
                      : Colors.black.withValues(alpha: 0.08),
                  width: 1.2,
                ),
              ),
              child: Center(
                child: SvgPicture.asset(
                  AppSvg.filter,
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    context.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
