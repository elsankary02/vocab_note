import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:note_app/core/router/router.dart';
import 'package:note_app/core/router/routes.dart';
import 'package:note_app/core/utils/constants/app_lotties.dart';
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage(AppImages.vocabNoteNativeSplash), context);
  }

  void _navigateDelayed() async {
    await Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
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

                Lottie.asset(AppLotties.writePaper),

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
