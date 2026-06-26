import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/validators/validator.dart';

import '../../../../../utils/constants/text_string.dart';

class ReAuthLoginForm extends StatelessWidget {
  const ReAuthLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Re-Authenticate User",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Form(
            key: controller.reAuthFormKey,
            child: Column(
              children: [
                //Email
                TextFormField(
                  controller: controller.verifyEmail,
                  validator: (value) => UniValidator.validateEmail(value),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.direct_right),
                    labelText: UniTexts.email,
                  ),
                ),
                const SizedBox(height: UniSizes.spaceBtwInputFields),

                //Password
                Obx(
                  () => TextFormField(
                    obscureText: controller.hidePassword.value,
                    validator: (value) =>
                        UniValidator.validateEmptyText("Password", value),
                    controller: controller.verifyPassword,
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
                const SizedBox(height: UniSizes.spaceBtwInputFields),

                //Verify Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        controller.reAuthenticateEmailAndPasswordUser(),
                    child: const Text("Verify"),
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
