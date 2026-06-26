import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/product_card_horizontal.dart';
import 'package:aqua_drop/common/widgets/shimmers/horizontal_product_shimmer.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/shop/controllers/category_controller.dart';
import 'package:aqua_drop/features/shop/models/category/category_model.dart';
import 'package:aqua_drop/features/shop/screens/all_products/all_products.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class SubCategoryScreen extends StatelessWidget {
  const SubCategoryScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;

    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          category.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //Banner
              const UniRoundedImage(
                fit: BoxFit.cover,
                imageUrl: UniImages.promoBanner1,
                applyImageRadius: true,
              ),
              const SizedBox(height: UniSizes.spaceBtwSection),

              //Load all Sub-Categories
              FutureBuilder(
                future: controller.getSubCategory(category.id),
                builder: (context, snapshot) {
                  //
                  const loader = UniHorizontalProductShimmer();
                  final cloudController =
                      UnicloudHelperFuctions.checkingMultipleRecordState(
                        snapshot: snapshot,
                        loader: loader,
                      );
                  if (cloudController != null) return cloudController;

                  //List of sub categories
                  final subCategories = snapshot.data!;

                  return ListView.separated(
                    shrinkWrap: true,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: UniSizes.spaceBtwSection),
                    itemCount: subCategories.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, index) {
                      final subCategory = subCategories[index];

                      //Load products for each subCategory
                      return FutureBuilder(
                        future: controller.getCategoryProducts(
                          categoryId: subCategory.id,
                        ),
                        builder: (context, snapshot) {
                          final cloudController =
                              UnicloudHelperFuctions.checkingMultipleRecordState(
                                snapshot: snapshot,
                                loader: loader,
                              );
                          if (cloudController != null) {
                            return cloudController;
                          }

                          //List of products in each category
                          final products = snapshot.data!;

                          return Column(
                            children: [
                              //heading
                              UniSectionHeading(
                                title: subCategory.name,
                                onPressed: () =>
                                    //Redirects to subCategory products
                                    Get.to(
                                      () => AllProductsScreen(
                                        title: subCategory.name,
                                        futureMethod: controller
                                            .getCategoryProducts(
                                              categoryId: subCategory.id,
                                              limit: -1,
                                            ),
                                      ),
                                    ),
                                showActionButton: true,
                              ),

                              const SizedBox(
                                height: UniSizes.spaceBtwItems / 2,
                              ),

                              //finally display products here :)~
                              SizedBox(
                                height: 120,
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  separatorBuilder: (_, __) => const SizedBox(
                                    width: UniSizes.spaceBtwItems,
                                  ),
                                  itemCount: products.length,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (_, index) =>
                                      UniProductCardHorizontal(
                                        product: products[index],
                                      ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
