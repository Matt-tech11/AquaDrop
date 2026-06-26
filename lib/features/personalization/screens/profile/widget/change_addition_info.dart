import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/features/personalization/controllers/update_user_info_controller.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/validators/validator.dart';

class ChangeAdditionInfo extends StatelessWidget {
  final String title;
  final String fieldName; // Field name to determine which field to update
  final TextEditingController textController;
  final String labelText; // Field-specific label

  const ChangeAdditionInfo({
    super.key,
    required this.title,
    required this.fieldName,
    required this.textController,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SubTitle
            Text(
              "Update your information. This is your personal information and will be needed for relevant pages.",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),

            // Form
            Form(
              key: UpdateUserInfoController.instance.updateUserInfoFormKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: textController,
                    validator: (value) =>
                        UniValidator.validateEmptyText(labelText, value),
                    decoration: InputDecoration(
                      labelText: labelText,
                      prefixIcon: const Icon(Iconsax.edit),
                    ),
                  ),
                  const SizedBox(height: UniSizes.spaceBtwInputFields),
                ],
              ),
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => UpdateUserInfoController.instance
                    .updateUserInfo(fieldName, textController),
                child: const Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
