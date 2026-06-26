import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/features/authentication/controllers/login/login_controller.dart';
import 'package:aqua_drop/features/authentication/screens/password_config/forget_password.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';
import 'package:aqua_drop/utils/validators/validator.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: UniSizes.spaceBtwSection),
        child: Column(
          children: [
            //Email
            TextFormField(
              controller: controller.email,
              validator: (value) => UniValidator.validateEmail(value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: UniTexts.email,
              ),
            ),
            const SizedBox(height: UniSizes.sm),

            //Password
            Obx(
              () => TextFormField(
                obscureText: controller.hidePaswword.value,
                validator: (value) =>
                    UniValidator.validateEmptyText("Password", value),
                controller: controller.password,
                decoration: InputDecoration(
                  suffixIcon: IconButton(
                    icon: controller.hidePaswword.value
                        ? const Icon(Iconsax.eye_slash)
                        : const Icon(Iconsax.eye),
                    onPressed: () => controller.hidePaswword.value =
                        !controller.hidePaswword.value,
                  ),
                  labelText: UniTexts.password,
                  prefixIcon: const Icon(Iconsax.password_check),
                ),
              ),
            ),

            //Remember Me and Forget Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Remember Me
                Obx(
                  () => Row(
                    children: [
                      Checkbox(
                        value: controller.rememberMe.value,
                        onChanged: (value) {
                          controller.rememberMe.value =
                              !controller.rememberMe.value;
                        },
                      ),
                      const Text(UniTexts.rememberMe),
                    ],
                  ),
                ),

                //Forget Password
                TextButton(
                  onPressed: () => Get.to(() => const ForgetPassword()),
                  child: const Text(UniTexts.forgetPassword),
                ),
              ],
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),

            //Sigin Btn
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.emailAndPasswordlogin(),
                child: const Text(UniTexts.signin),
              ),
            ),

            const SizedBox(height: UniSizes.spaceBtwItems),
          ],
        ),
      ),
    );
  }
}
