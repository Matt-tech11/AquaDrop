import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/styles/shadow.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/products/cart/Add_to_cart_button.dart';
import 'package:aqua_drop/common/widgets/text/product_price_text.dart';
import 'package:aqua_drop/common/widgets/text/product_title_text.dart';
import 'package:aqua_drop/common/widgets/text/brand_title_text_with_verifiied_icon.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/features/shop/screens/product_details/product_details.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

import 'favourite_icon.dart';

class UniProductCardVertical extends StatelessWidget {
  const UniProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final productController = ProductController.instance;
    final salePercentage = productController.calculateSalePercentage(
      product.price,
      product.salePrice,
    );
    final isDark = HelperFunctions.isDarkMode(context);

    //Container with padding, color, edges , radius and shadwo
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [UniShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(UniSizes.productImageRadius),
          color: isDark ? UniColors.darkerGrey : UniColors.white,
        ),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Thumbnail, Wishlist Button, Discount Tag
            UniRoundedContainer(
              width: double.infinity,
              height: 180,
              padding: const EdgeInsets.symmetric(horizontal: UniSizes.xs),
              backgroundColor: isDark ? UniColors.dark : UniColors.light,
              child: Stack(
                children: [
                  //Image
                  UniRoundedImage(
                    width: double.infinity,
                    isNetworkImage: false,
                    imageUrl: product.thumbnail,
                    applyImageRadius: true,
                  ),

                  //Sale Tag
                  if (salePercentage != null)
                    Positioned(
                      top: 12,
                      child: UniRoundedContainer(
                        radius: UniSizes.sm,
                        backgroundColor: UniColors.secondary.withOpacity(0.8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: UniSizes.sm,
                          vertical: UniSizes.xs,
                        ),
                        child: Text(
                          "$salePercentage%",
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge!.apply(color: UniColors.black),
                        ),
                      ),
                    ),

                  //favourite Icon btn
                  Positioned(
                    top: 0,
                    right: 0,
                    child: UniFavouriteIcon(productId: product.id!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: UniSizes.spaceBtwItems / 2),

            //Details
            Padding(
              padding: const EdgeInsets.all(UniSizes.sm),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //product Title
                    UniProductTitleText(
                      maxLines: 1,
                      title: product.title,
                      isSmallSize: false,
                    ),
                    const SizedBox(height: UniSizes.spaceBtwItems / 2),
                    //Store name
                    BrandTitleWithVerifiedIcon(
                      title: "AquaDrop Ltd",
                      brandTextSize: TextSizes.medium,
                    ),
                  ],
                ),
              ),
            ),

            //Price & AddBtn
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Price
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (product.productType ==
                                ProductType.single.toString() &&
                            product.salePrice > 0)
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.only(left: UniSizes.sm),
                              child: Text(
                                product.price.toString(),
                                style: Theme.of(context).textTheme.labelMedium!
                                    .apply(
                                      decoration: TextDecoration.lineThrough,
                                    ),
                              ),
                            ),
                          ),

                        //Price, show sale and price as main price if sale exist.
                        Padding(
                          padding: const EdgeInsets.only(left: UniSizes.sm),
                          child: UniProductPriceText(
                            price: productController.getProductPrice(product),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //AddBtn
                  AddToCartButton(product: product),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
