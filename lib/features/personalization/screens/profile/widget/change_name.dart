import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/features/personalization/controllers/update_name_controller.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/constants/text_string.dart';
import 'package:aqua_drop/utils/validators/validator.dart';

class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdateNameController());
    return Scaffold(
      //heading
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Change Name",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          //SubTitle
          children: [
            Text(
              "Use real name for easy verification. This name will appear on relevant pages.",
              style: Theme.of(context).textTheme.labelLarge,
            ),

            const SizedBox(height: UniSizes.spaceBtwSection),

            //TextField
            Form(
              key: controller.updateUserNameFormKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.firstName,
                    validator: (value) =>
                        UniValidator.validateEmptyText("First name", value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: UniTexts.firstName,
                      prefixIcon: Icon(Iconsax.user),
                    ),
                  ),
                  const SizedBox(height: UniSizes.spaceBtwInputFields),
                  TextFormField(
                    controller: controller.lastName,
                    validator: (value) =>
                        UniValidator.validateEmptyText("Last name", value),
                    expands: false,
                    decoration: const InputDecoration(
                      labelText: UniTexts.firstName,
                      prefixIcon: Icon(Iconsax.user),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),

            //Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.updateUserName(),
                child: const Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
