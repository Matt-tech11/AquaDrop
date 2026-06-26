import 'package:flutter/material.dart';
import 'package:aqua_drop/features/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/device/device_utility.dart';

class OnBoaringSkip extends StatelessWidget {
  const OnBoaringSkip({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: UniDeviceUtility.getAppBarHeight(),
      right: UniSizes.defaultSpace,
      child: TextButton(
        onPressed: () => OnBoardingController.instance.skipPage(),
        child: const Text("Skip"),
      ),
    );
  }
}
