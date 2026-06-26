import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:aqua_drop/common/widgets/images/rounded_image.dart';
import 'package:aqua_drop/common/widgets/shimmers/shimmer.dart';
import 'package:aqua_drop/features/shop/controllers/banner_controller.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class UniPromoSlider extends StatelessWidget {
  const UniPromoSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerController());

    return Obx(() {
      //loader
      if (controller.isLoading.value) {
        return const UniShimmerEffect(width: double.infinity, height: 190);
      }
      if (controller.banners.isEmpty) {
        return const Center(child: Text("No Data Found!"));
      } else {
        return Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                viewportFraction: 1,
                onPageChanged: (index, _) =>
                    controller.updatePageIndicator(index),
              ),
              items: controller.banners
                  .map(
                    (banner) => UniRoundedImage(
                      fit: BoxFit.cover,
                      imageUrl: banner.imageUrl,
                      isNetworkImage: true,
                      applyImageRadius: true,
                      onPressed: () => Get.toNamed(banner.targetScreen),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: UniSizes.spaceBtwItems),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < controller.banners.length; i++)
                    UniCircularContainer(
                      width: 20,
                      height: 4,
                      margin: const EdgeInsets.only(right: 10),
                      backgroundColor:
                          controller.carousalCurrentIndex.value == i
                          ? UniColors.primary
                          : UniColors.grey,
                    ),
                ],
              ),
            ),
          ],
        );
      }
    });
  }
}
