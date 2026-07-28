import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:note_app/core/components/default_empty_message.dart';
import 'package:note_app/core/functions/show_snakbar_message.dart';
import 'package:note_app/core/router/routes.dart';
import 'package:note_app/core/theme/app_colors.dart';
import 'package:note_app/features/home/logic/read_cubit/read_data_cubit.dart';

import '../../../../../core/components/custom_words_btn.dart';
import '../../../../../core/utils/extensions/extension.dart';

class GridViewWidget extends StatelessWidget {
  const GridViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReadDataCubit, ReadDataState>(
      listener: (context, state) {
        if (state is ReadDataFailuer) {
          showSnakBarMessage(context, message: state.errMesssage);
        }
      },

      builder: (context, state) {
        if (state is ReadDataSuccess) {
          if (state.words.isEmpty) {
            return DefaultEmptyMessage();
          }
          return GridView.builder(
            padding: EdgeInsetsDirectional.only(bottom: context.h * 0.02),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: context.h * 0.014,
              mainAxisSpacing: context.h * 0.020,
            ),
            itemCount: state.words.length,
            itemBuilder: (context, index) {
              final word = state.words[index];
              return GestureDetector(
                onTap: () =>
                    context.pushNamed(Routes.homeDetailsPage, extra: word),
                child: CustomWordsBtn(
                  title: word.text,
                  colorCode: word.colorCode,
                ),
              );
            },
          );
        }
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      },
    );
  }
}
