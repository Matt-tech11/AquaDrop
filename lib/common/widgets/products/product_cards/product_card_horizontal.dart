import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/products/cart/Add_to_cart_button.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/favourite_icon.dart';
import 'package:aqua_drop/common/widgets/text/brand_title_text_with_verifiied_icon.dart';
import 'package:aqua_drop/common/widgets/text/product_price_text.dart';
import 'package:aqua_drop/common/widgets/text/product_title_text.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/features/shop/screens/product_details/product_details.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniProductCardHorizontal extends StatelessWidget {
  const UniProductCardHorizontal({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final productController = ProductController.instance;
    final salePercentage = productController.calculateSalePercentage(
      product.price,
      product.salePrice,
    );
    final isDark = HelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
      child: Container(
        width: 310,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(UniSizes.productImageRadius),
          color: isDark ? UniColors.darkerGrey : UniColors.softGrey,
        ),
        child: Row(
          children: [
            //Thumbnail
            UniRoundedContainer(
              height: 120,
              padding: const EdgeInsets.all(UniSizes.sm),
              backgroundColor: isDark ? UniColors.dark : UniColors.light,
              child: Stack(
                children: [
                  //Image
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: UniRoundedImage(
                      isNetworkImage: true,
                      imageUrl: product.thumbnail,
                      applyImageRadius: true,
                    ),
                  ),

                  //Sale Tag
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

            //Details
            SizedBox(
              width: 172,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: UniSizes.sm,
                  left: UniSizes.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //title and brand
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        UniProductTitleText(
                          title: product.title,
                          isSmallSize: false,
                        ),
                        const SizedBox(height: UniSizes.spaceBtwItems / 2),
                        BrandTitleWithVerifiedIcon(
                          title: product.brand!.name,
                          brandTextSize: TextSizes.medium,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),

                    const Spacer(),

                    //Pirce and Add btn
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //Price
                        Flexible(
                          child: Column(
                            children: [
                              if (product.productType ==
                                      ProductType.single.toString() &&
                                  product.salePrice > 0)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: UniSizes.sm,
                                  ),
                                  child: Text(
                                    product.price.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium!
                                        .apply(
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                  ),
                                ),

                              //Price, show sale and price as main price if sale exist.
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: UniSizes.sm,
                                ),
                                child: UniProductPriceText(
                                  isLarge: false,
                                  price: productController.getProductPrice(
                                    product,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        //AddBtn
                        AddToCartButton(product: product),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
