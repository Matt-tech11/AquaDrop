import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/authentication/controllers/login/login_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: UniColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: OutlinedButton(
            onPressed: () => controller.googleSignIn(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: UniSizes.spaceBtwSection,
                vertical: UniSizes.spaceBtwInputFields,
              ),
            ),
            child: Text(
              "Continue with Google",
              style: TextStyle(color: UniColors.dark),
            ),
          ),
        ),
      ],
    );
  }
}
