import 'package:aqua_drop/common/widgets/custom_shapes/containers/wavy_header.dart';
import 'package:aqua_drop/common/widgets/loaders/animation_loader.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:aqua_drop/common/widgets/layout/grid_layout.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:aqua_drop/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:aqua_drop/features/shop/screens/all_products/all_products.dart';
import 'package:aqua_drop/features/shop/screens/home/widget/home_appbar.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = ProductController.instance;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //header
            const UniWaveHeader(
              child: Column(
                children: [
                  //Appbar
                  UniHomeAppBar(),
                  SizedBox(height: UniSizes.spaceBtwItems),

                  //Searchbar
                  UniSearchContainer(),
                  SizedBox(height: UniSizes.spaceBtwSection),
                ],
              ),
            ),

            //body
            Padding(
              padding: const EdgeInsets.all(UniSizes.defaultSpace),
              child: Column(
                children: [
                  UniSectionHeading(
                    title: 'Our Products',
                    showActionButton: true,
                    textColor: UniColors.dark,
                    onPressed: () => Get.to(() {
                      var query = FirebaseFirestore.instance
                          .collection("Products")
                          .where("IsFeatured", isEqualTo: true)
                          .limit(6);

                      return AllProductsScreen(
                        title: "Popular Products",
                        query: query,
                        futureMethod: productController
                            .fetchAllFeaturedProducts(),
                      );
                    }),
                  ),
                  const SizedBox(height: UniSizes.spaceBtwItems),

                  //Popular Products
                  Obx(() {
                    if (productController.isLoading.value) {
                      return UniVerticalProductShimmer(
                        itemCount: productController.filteredProducts.length,
                      );
                    }
                    if (productController.filteredProducts.isEmpty) {
                      return UniAnimationLoaderWidget(
                        text: "Whoops! No data foun...",
                        animation: UniImages.emptyWishlist,
                      );
                    } else {
                      return UniGridLayout(
                        itemBuilder: (_, index) => UniProductCardVertical(
                          product: productController.filteredProducts[index],
                        ),
                        itemCount: productController.filteredProducts.length,
                      );
                    }
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
