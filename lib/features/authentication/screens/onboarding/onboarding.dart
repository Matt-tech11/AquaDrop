import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aqua_drop/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 30),
        child: FloatingActionButton(
          backgroundColor: UniColors.primary,
          onPressed: controller.skipPage,
          child: const Icon(Icons.skip_next, color: Colors.white),
        ),
      ),
      body: OnBoardingPage(
        title: UniTexts.onBoardingTitle1,
        subTitle: UniTexts.onBoardingSubTitle1,
      ),
    );
  }
}
