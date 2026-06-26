import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/favourite_icon.dart';
import 'package:aqua_drop/features/shop/controllers/product/image_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ImageController());
    final images = controller.getAllProductImages(product);

    final isDark = HelperFunctions.isDarkMode(context);

    return UniCurvedEdgeWidget(
      child: Container(
        color: isDark ? UniColors.darkGrey : UniColors.light,
        child: Stack(
          children: [
            //Main Large Image
            SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(UniSizes.productImageRadius * 2),
                child: Center(
                  child: Obx(() {
                    final image = controller.selectedProductImage.value;
                    return GestureDetector(
                      onTap: () => controller.showEnlargedImage(image),
                      child: Image.asset(image),
                    );
                  }),
                ),
              ),
            ),

            //Image Slider
            Positioned(
              right: 0,
              bottom: 30,
              left: UniSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: UniSizes.spaceBtwItems),
                  itemCount: images.length,
                  itemBuilder: (_, index) => Obx(() {
                    final imageSelected =
                        controller.selectedProductImage.value == images[index];
                    return UniRoundedImage(
                      isNetworkImage: false,
                      width: 80,
                      border: Border.all(
                        //Color selection
                        color: imageSelected
                            ? UniColors.primary
                            : Colors.transparent,
                      ),
                      padding: const EdgeInsets.all(UniSizes.sm),
                      imageUrl: images[index],
                      onPressed: () =>
                          controller.selectedProductImage.value = images[index],
                    );
                  }),
                ),
              ),
            ),

            //AppBar Icons
            UniAppBar(
              showBackArrow: true,
              actions: [UniFavouriteIcon(productId: product.id!)],
            ),
          ],
        ),
      ),
    );
  }
}
