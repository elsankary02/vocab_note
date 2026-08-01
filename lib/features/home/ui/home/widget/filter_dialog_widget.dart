import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/core/enums/enums.dart';
import 'package:note_app/core/utils/extensions/extension.dart';
import 'package:note_app/features/home/logic/read_cubit/read_data_cubit.dart';
import 'package:note_app/features/home/ui/home/widget/header_dialog_widget.dart';

class FilterDialogWidget extends StatefulWidget {
  const FilterDialogWidget({super.key});

  @override
  State<FilterDialogWidget> createState() => _FilterDialogWidgetState();
}

class _FilterDialogWidgetState extends State<FilterDialogWidget> {
  @override
  Widget build(BuildContext context) {
    final h20 = context.h * 0.02;
    return BlocBuilder<ReadDataCubit, ReadDataState>(
      builder: (context, state) {
        return AlertDialog(
          contentPadding: EdgeInsets.symmetric(horizontal: h20, vertical: h20),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(
              color: context.onSurface.withValues(alpha: 0.15),
              width: 1.5,
            ),
          ),
          backgroundColor: context.theme.scaffoldBackgroundColor,
          title: HeaderDialogWidget(title: "filter".tr()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GetLabelText(text: "sortedBy".tr()),
              GetFilterField(
                titles: ["time".tr(), "wordLength".tr()],
                callbacks: [
                  () => context.read<ReadDataCubit>().updateSortedBy(
                    SortedBy.time,
                  ),
                  () => context.read<ReadDataCubit>().updateSortedBy(
                    SortedBy.wordLength,
                  ),
                ],
                isActive: [
                  context.read<ReadDataCubit>().sortedBy == SortedBy.time,
                  context.read<ReadDataCubit>().sortedBy == SortedBy.wordLength,
                ],
              ),
              SizedBox(height: h20),
              GetLabelText(text: "sortingType".tr()),
              GetFilterField(
                titles: ["ascending".tr(), "descending".tr()],
                callbacks: [
                  () => context.read<ReadDataCubit>().updateSortingType(
                    SortingType.ascending,
                  ),
                  () => context.read<ReadDataCubit>().updateSortingType(
                    SortingType.descending,
                  ),
                ],
                isActive: [
                  context.read<ReadDataCubit>().sortingType ==
                      SortingType.ascending,
                  context.read<ReadDataCubit>().sortingType ==
                      SortingType.descending,
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class GetLabelText extends StatelessWidget {
  final String text;
  const GetLabelText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: context.onSurface,
      ),
    );
  }
}

class GetFilterField extends StatelessWidget {
  final List<String> titles;
  final List<VoidCallback>? callbacks;
  final List<bool> isActive;

  const GetFilterField({
    super.key,
    required this.titles,
    required this.callbacks,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        for (var i = 0; i < titles.length; i++)
          GestureDetector(
            onTap: callbacks?[i],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: isActive[i]
                    ? context.primary.withValues(alpha: 0.12)
                    : Colors.transparent,
                border: Border.all(
                  color: isActive[i]
                      ? context.primary
                      : context.onSurface.withValues(alpha: 0.6),
                  width: 1.5,
                ),
              ),
              child: Text(
                titles[i],
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isActive[i]
                      ? context.primary
                      : context.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
