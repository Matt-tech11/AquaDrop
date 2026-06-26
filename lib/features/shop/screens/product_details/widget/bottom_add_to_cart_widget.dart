import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/icons/circular_icons.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniBottomAddToCart extends StatelessWidget {
  const UniBottomAddToCart({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    controller.updateAlreadyAddedProductCount(product);
    final isDark = HelperFunctions.isDarkMode(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: UniSizes.defaultSpace,
        vertical: UniSizes.defaultSpace / 2,
      ),
      decoration: BoxDecoration(
        color: isDark ? UniColors.darkerGrey : UniColors.light,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(UniSizes.cardRadiusLg),
          topRight: Radius.circular(UniSizes.cardRadiusLg),
        ),
      ),
      child: Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                UniCircularIcon(
                  icon: Iconsax.minus,
                  width: 40,
                  height: 40,
                  color: UniColors.white,
                  backgroundColor: UniColors.darkGrey,
                  onPressed: () => controller.productQuantityInCart.value < 1
                      ? null
                      : controller.productQuantityInCart.value -= 1,
                ),
                const SizedBox(width: UniSizes.spaceBtwItems),
                Text(
                  (controller.productQuantityInCart.value).toString(),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(width: UniSizes.spaceBtwItems),
                UniCircularIcon(
                  icon: Iconsax.add,
                  width: 40,
                  height: 40,
                  color: UniColors.white,
                  backgroundColor: UniColors.black,
                  onPressed: () => controller.productQuantityInCart.value += 1,
                ),
              ],
            ),
            ElevatedButton(
              onPressed: controller.productQuantityInCart.value < 1
                  ? null
                  : () => controller.addToCart(product),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(UniSizes.md),
                backgroundColor: UniColors.black,
                side: const BorderSide(color: UniColors.black),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Iconsax.bag_24, size: 18),
                  SizedBox(width: UniSizes.spaceBtwItems / 2),
                  Text("Add to Cart"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
