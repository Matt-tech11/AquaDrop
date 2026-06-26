import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/device/device_utility.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniSearchContainer extends StatelessWidget {
  const UniSearchContainer({
    super.key,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.padding = const EdgeInsets.symmetric(
      horizontal: UniSizes.defaultSpace,
    ),
  });

  final IconData? icon;
  final bool showBackground, showBorder;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    final controller = ProductController.instance;

    return Padding(
      padding: padding,
      child: Container(
        width: UniDeviceUtility.getScreenWidth(context),
        padding: const EdgeInsets.only(left: UniSizes.md),
        decoration: BoxDecoration(
          color: showBackground
              ? (dark ? UniColors.dark : UniColors.light)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(UniSizes.cardRadiusLg),
          border: showBorder ? Border.all(color: UniColors.grey) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: dark ? UniColors.darkerGrey : Colors.grey),
            const SizedBox(width: UniSizes.spaceBtwItems),
            Expanded(
              child: TextField(
                onChanged: (value) => controller.searchText.value = value,
                style: Theme.of(context).textTheme.bodySmall,
                decoration: const InputDecoration(
                  hintText: "Search products...",
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
