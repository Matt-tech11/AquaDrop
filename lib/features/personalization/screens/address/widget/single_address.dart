import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/features/personalization/controllers/address_controller.dart';
import 'package:aqua_drop/features/personalization/models/address_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/formatters/formatters.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniSingleAddress extends StatelessWidget {
  const UniSingleAddress({
    super.key,
    required this.address,
    required this.onTap,
  });

  final AddressModel address;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;

    final isDark = HelperFunctions.isDarkMode(context);

    return Obx(() {
      final selectedAddressId = controller.selectedAddress.value.id;
      //check if address is selected... runin g through a loop
      final selectedAddress = selectedAddressId == address.id;

      return InkWell(
        onTap: onTap,
        child: UniRoundedContainer(
          width: double.infinity,
          padding: const EdgeInsets.all(UniSizes.md),
          showBorder: true,
          backgroundColor: selectedAddress
              ? UniColors.primary.withOpacity(0.5)
              : Colors.transparent,
          borderColor: selectedAddress
              ? Colors.transparent
              : isDark
              ? UniColors.darkerGrey
              : UniColors.grey,
          margin: const EdgeInsets.only(bottom: UniSizes.spaceBtwItems),
          child: Stack(
            children: [
              Positioned(
                right: 5,
                top: 0,
                child: Icon(
                  selectedAddress ? Iconsax.tick_circle5 : null,
                  color: selectedAddress
                      ? isDark
                            ? UniColors.light
                            : UniColors.dark.withOpacity(0.8)
                      : null,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: UniSizes.sm / 2),
                  Text(
                    Formatters.formatPhoneNumber(address.phoneNumber),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: UniSizes.sm / 2),
                  Text(address.toString(), softWrap: true),
                  const SizedBox(height: UniSizes.sm / 2),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
