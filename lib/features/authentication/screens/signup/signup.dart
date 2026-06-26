import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:aqua_drop/common/widgets/login_signup/social_buttons.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../utils/constants/text_string.dart';
import 'widegts/signup_form.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: UniRoundedContainer(
            padding: const EdgeInsets.all(UniSizes.defaultSpace),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Title
                Text(
                  UniTexts.signupTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium!.apply(color: UniColors.primary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: UniSizes.spaceBtwItems),
                Text(
                  "Join AquaDrop for fast water delivery.",
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: UniSizes.spaceBtwSection),
                //Form
                const SignupForm(),
                const SizedBox(height: UniSizes.spaceBtwSection),

                //Divider
                const FormDivder(dividerText: UniTexts.orSignUpWith),

                const SizedBox(height: UniSizes.spaceBtwItems),

                //Social Buttons
                const SocialButtons(),
                const SizedBox(height: UniSizes.spaceBtwSection),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
