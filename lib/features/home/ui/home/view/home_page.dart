import 'package:flutter/material.dart';

import '../../../../../core/utils/extensions/extension.dart';
import '../widget/build_title_and_filter_widget.dart';
import '../widget/floating_action_button_widget.dart';
import '../widget/grid_view_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButtonWidget(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.h * 0.02),
          child: Column(
            children: [
              BuildTitleAndFilterWidget(),
              Expanded(child: GridViewWidget()),
            ],
          ),
        ),
      ),
    );
  }
}
