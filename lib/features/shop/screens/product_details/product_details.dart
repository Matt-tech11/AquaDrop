import 'package:aqua_drop/features/personalization/screens/modify/modify_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/features/shop/screens/cart/cart.dart';
import 'package:aqua_drop/features/shop/screens/product_details/widget/bottom_add_to_cart_widget.dart';
import 'package:aqua_drop/features/shop/screens/product_details/widget/product_attribute.dart';
import 'package:aqua_drop/features/shop/screens/product_details/widget/product_meta_data.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

import 'widget/product_image_slider.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: UniBottomAddToCart(product: product),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Product Image Slider
            ProductImageSlider(product: product),

            //Product Details
            Padding(
              padding: const EdgeInsets.only(
                right: UniSizes.defaultSpace,
                left: UniSizes.defaultSpace,
                bottom: UniSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  //Rating and Share
                  // RatingAndShareSection(product: product),

                  //Price, Title, Stock & Brand
                  ProductMetaData(product: product),

                  //Attributes
                  if (product.productType == ProductType.variable.toString())
                    ProductAttribute(product: product),
                  if (product.productType == ProductType.variable.toString())
                    const SizedBox(height: UniSizes.spaceBtwSection),

                  //Checkout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Get.to(() => const CartScreen()),
                      child: const Text("Checkout"),
                    ),
                  ),
                  const SizedBox(height: UniSizes.spaceBtwItems),

                  //Admin modify Button
                  // Admin modify Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green, // ✅ Green button
                        foregroundColor: Colors.white, // ✅ White text
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            12,
                          ), // optional rounded corners
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () =>
                          Get.to(() => ModifyProduct(product: product)),
                      child: const Text(
                        "Edit product",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: UniSizes.spaceBtwSection),

                  //Description
                  const UniSectionHeading(
                    title: "Description",
                    showActionButton: false,
                  ),
                  const SizedBox(height: UniSizes.spaceBtwItems),
                  ReadMoreText(
                    product.description ?? "No description...",
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: "Show more",
                    trimExpandedText: "Less",
                    style: const TextStyle(fontSize: 12),
                    moreStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                    lessStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  //Reviews
                  const Divider(),
                  const SizedBox(height: UniSizes.spaceBtwItems),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     const UniSectionHeading(
                  //       title: "Reviews (199)",
                  //       showActionButton: false,
                  //     ),
                  //     IconButton(
                  //       onPressed: () =>
                  //           Get.to(() => const ProductReviewsScreen()),
                  //       icon: const Icon(Iconsax.arrow_right_3, size: 18),
                  //     ),
                  //   ],
                  // ),
                  const SizedBox(height: UniSizes.spaceBtwSection),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
