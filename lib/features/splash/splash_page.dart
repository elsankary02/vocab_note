import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:note_app/core/router/router.dart';
import 'package:note_app/core/router/routes.dart';
import 'package:note_app/core/utils/constants/app_string.dart';

import '../../core/utils/constants/app_images.dart';
import '../../core/utils/extensions/extension.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    _navigateDelayed();
    super.initState();
  }

  void _navigateDelayed() async {
    await Future.delayed(const Duration(seconds: 2), () {
      router.replaceNamed(Routes.homePage);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "emptyWordsMessage".tr(),
                  style: context.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.onSurface,
                  ),
                ),

                Image.asset(
                  AppImages.vocabNoteNativeSplash,
                  height: 300,
                  width: 300,
                  fit: BoxFit.cover,
                ),

                Text(
                  "VocabNote",
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: AppString.pacifico,
                    color: context.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
