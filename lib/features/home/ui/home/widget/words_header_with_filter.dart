import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:note_app/features/home/ui/home/widget/filter_dialog_widget.dart';

import '../../../../../core/utils/constants/app_string.dart';
import '../../../../../core/utils/constants/app_svg.dart';
import '../../../../../core/utils/extensions/extension.dart';

class WordsHeaderWithFilter extends StatelessWidget {
  const WordsHeaderWithFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: context.h * 0.02),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(
            "All Words",
            style: context.textTheme.titleLarge?.copyWith(
              fontFamily: AppString.sofiaPro,
              fontWeight: FontWeight.bold,
              color: context.onSurface,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: context.onSurface.withValues(alpha: 0.06),
              border: Border.all(
                color: context.onSurface.withValues(alpha: 0.15),
                width: 1.2,
              ),
              shape: BoxShape.circle,
            ),
            height: context.h * 0.050,
            width: context.h * 0.050,
            child: IconButton(
              onPressed: () => showDialog(
                context: context,
                builder: (context) => FilterDialogWidget(),
              ),
              icon: SvgPicture.asset(
                AppSvg.filter,
                colorFilter: ColorFilter.mode(
                  context.onSurface,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
