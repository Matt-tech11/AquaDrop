import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/features/authentication/screens/signup/signup.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/common/styles/spacing_styles.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import 'widgets/login_form.dart';
import 'widgets/login_header.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: UniSpacingStyle.paddingWithAppBarHeight,
          child: UniRoundedContainer(
            padding: EdgeInsets.all(UniSizes.defaultSpace),
            showBorder: true,
            child: Column(
              children: [
                // logo, title and sub Title
                LoginHeader(dark: dark),

                //form
                const LoginForm(),

                //Diverder
                const FormDivder(dividerText: UniTexts.orSignInWith),
                const SizedBox(height: UniSizes.spaceBtwSection),

                //Footer
                const SocialButtons(),
                const SizedBox(height: UniSizes.spaceBtwItems),
                //Create Account Btn
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: UniSizes.spaceBtwInputFields,
                          horizontal: UniSizes.spaceBtwSection,
                        ),
                      ),
                      onPressed: () => Get.to(() => const SignupScreen()),
                      child: const Text(UniTexts.createAccount),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
