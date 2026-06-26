import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/features/authentication/controllers/signup/signup_controller.dart';
import 'package:aqua_drop/features/authentication/screens/signup/widegts/terms_and_condition.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/validators/validator.dart';

import '../../../../../utils/constants/text_string.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {
    //controller injection
    final controller = Get.put(SignupController());

    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          //firstname and lastname
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) =>
                      UniValidator.validateEmptyText("Firstname", value),
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: UniTexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              const SizedBox(width: UniSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) =>
                      UniValidator.validateEmptyText("lastname", value),
                  expands: false,
                  decoration: const InputDecoration(
                    labelText: UniTexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UniSizes.spaceBtwInputFields),

          //username
          TextFormField(
            controller: controller.username,
            validator: (value) => UniValidator.validateUsername(value),
            decoration: const InputDecoration(
              labelText: UniTexts.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),
          const SizedBox(height: UniSizes.spaceBtwInputFields),

          //email
          TextFormField(
            validator: (value) => UniValidator.validateEmail(value),
            controller: controller.email,
            decoration: const InputDecoration(
              labelText: UniTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),

          const SizedBox(height: UniSizes.spaceBtwInputFields),

          //phone numebr
          TextFormField(
            validator: (value) => UniValidator.validatePhoneNumner(value),
            controller: controller.phoneNumber,
            decoration: const InputDecoration(
              labelText: UniTexts.phoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),

          const SizedBox(height: UniSizes.spaceBtwInputFields),

          //password
          Obx(
            () => TextFormField(
              obscureText: controller.hidePassword.value,
              validator: (value) => UniValidator.validatePAssword(value),
              controller: controller.password,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  icon: controller.hidePassword.value
                      ? const Icon(Iconsax.eye_slash)
                      : const Icon(Iconsax.eye),
                  onPressed: () => controller.hidePassword.value =
                      !controller.hidePassword.value,
                ),
                labelText: UniTexts.password,
                prefixIcon: const Icon(Iconsax.password_check),
              ),
            ),
          ),

          const SizedBox(height: UniSizes.spaceBtwSection),

          //Terms&Conditons
          const TermsAndConditions(),
          const SizedBox(height: UniSizes.spaceBtwSection),

          //Sign up btn
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.signup(),
              child: const Text("Create Account"),
            ),
          ),
        ],
      ),
    );
  }
}
