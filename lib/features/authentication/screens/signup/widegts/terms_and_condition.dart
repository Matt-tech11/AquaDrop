import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class TermsAndConditions extends StatelessWidget {
  const TermsAndConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance;
    final dark = HelperFunctions.isDarkMode(context);

    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Obx(
            () => Checkbox(
              value: controller.privacyPolicy.value,
              onChanged: (value) => controller.privacyPolicy.value =
                  !controller.privacyPolicy.value,
            ),
          ),
        ),
        const SizedBox(width: UniSizes.spaceBtwItems),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "${UniTexts.iAgreeTo} ",
                style: Theme.of(context).textTheme.labelMedium,
              ),
              TextSpan(
                text: "${UniTexts.privacyPolicy} ",
                style: Theme.of(context).textTheme.labelMedium!.apply(
                  color: dark ? UniColors.white : UniColors.primary,
                  decorationColor: dark ? UniColors.white : UniColors.primary,
                  decoration: TextDecoration.underline,
                ),
              ),
              TextSpan(
                text: "${UniTexts.and} ",
                style: Theme.of(context).textTheme.labelMedium,
              ),
              TextSpan(
                text: "${UniTexts.tremsOfUSe}.",
                style: Theme.of(context).textTheme.labelMedium!.apply(
                  color: dark ? UniColors.white : UniColors.primary,
                  decorationColor: dark ? UniColors.white : UniColors.primary,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
