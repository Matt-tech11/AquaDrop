import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/image_text/vertical_image_text.dart';
import 'package:aqua_drop/common/widgets/shimmers/category_shimmer.dart';
import 'package:aqua_drop/features/shop/controllers/category_controller.dart';
import 'package:aqua_drop/features/shop/screens/sub_category/sub_category.dart';

class UniHomeCategories extends StatelessWidget {
  const UniHomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.put(CategoryController());

    return Obx(() {
      if (categoryController.isLoading.value) return const UniCategoryShimmer();

      if (categoryController.featuredCategories.isEmpty) {
        return Center(
          child: Text(
            "No Data Found!",
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.apply(color: Colors.white),
          ),
        );
      }

      return SizedBox(
        height: 80,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: categoryController.featuredCategories.length,
          itemBuilder: (_, index) {
            //get a single category
            final category = categoryController.featuredCategories[index];

            return UniVerticalImageText(
              image: category.image,
              title: category.name,
              onTap: () => Get.to(() => SubCategoryScreen(category: category)),
            );
          },
        ),
      );
    });
  }
}
