import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/features/shop/screens/product_details/product_details.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;

    return InkWell(
      onTap: () {
        //if the product have variations then show the product Details for variation selection
        //Else add to cart
        if (product.productType == ProductType.single.toString()) {
          final cartItem = cartController.convertToCartItem(product, 1);
          cartController.addOneToCart(cartItem);
        } else {
          Get.to(() => ProductDetailsScreen(product: product));
        }
      },
      child: Obx(() {
        final productQuantityInCart = cartController.getProductQuantityInCart(
          product.id!,
        );
        return Container(
          decoration: BoxDecoration(
            color: productQuantityInCart > 0
                ? UniColors.primary
                : UniColors.dark,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(UniSizes.cardRadiusMd),
              bottomRight: Radius.circular(UniSizes.productImageRadius),
            ),
          ),
          child: SizedBox(
            height: UniSizes.iconLg * 1.2,
            width: UniSizes.iconLg * 1.2,
            child: Center(
              child: productQuantityInCart > 0
                  ? Text(
                      productQuantityInCart.toString(),
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge!.apply(color: UniColors.white),
                    )
                  : const Icon(Iconsax.add, color: UniColors.white),
            ),
          ),
        );
      }),
    );
  }
}
