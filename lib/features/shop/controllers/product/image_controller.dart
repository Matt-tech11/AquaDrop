import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class ImageController extends GetxController {
  static ImageController get instance => Get.find();

  //url changes dynamically because of obs
  RxString selectedProductImage = "".obs;

  // get images
  List<String> getAllProductImages(ProductModel product) {
    //unique url
    Set<String> images = {};

    images.add(product.thumbnail);

    selectedProductImage.value = product.thumbnail;

    //getting all images
    if (product.images != null) {
      images.addAll(product.images!);
    }

    //get all images from the product Variation if not null
    if (product.productVariations != null) {
      images.addAll(
        product.productVariations!.map((variation) => variation.image),
      );
    }

    return images.toList();
  }

  //pop up
  void showEnlargedImage(String image) {
    Get.to(
      fullscreenDialog: true,
      () => Dialog.fullscreen(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: UniSizes.defaultSpace * 2,
                horizontal: UniSizes.defaultSpace,
              ),
              child: Image.asset(image),
            ),
            const SizedBox(height: UniSizes.spaceBtwSection),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: 150,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: const Text("Close"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
