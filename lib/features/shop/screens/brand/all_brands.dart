import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/brand/brand_card.dart';
import 'package:aqua_drop/common/widgets/layout/grid_layout.dart';
import 'package:aqua_drop/common/widgets/shimmers/brands_shimmer.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/shop/controllers/brand_controller.dart';
import 'package:aqua_drop/features/shop/screens/brand/widget/brand_products.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brandController = BrandController.instance;
    return Scaffold(
      appBar: UniAppBar(
        title: Text(
          "All Brands",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),
          child: Column(
            children: [
              //heading
              const UniSectionHeading(title: "Brands", showActionButton: false),
              const SizedBox(height: UniSizes.spaceBtwItems),

              //Brands
              Obx(() {
                if (brandController.isLoading.value) {
                  return UniBrandsShimmer(
                    itemCount: brandController.featuredBrands.length,
                  );
                }

                if (brandController.allBrands.isEmpty) {
                  return Center(
                    child: Text(
                      "No Data Found",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.apply(color: Colors.white),
                    ),
                  );
                }

                return UniGridLayout(
                  mainAxisExtent: 80,
                  itemCount: brandController.allBrands.length,
                  itemBuilder: (_, index) {
                    final brand = brandController.allBrands[index];
                    return UniBrandCard(
                      onTap: () => Get.to(() => BrandProducts(brand: brand)),
                      brand: brand,
                      showBorder: true,
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
