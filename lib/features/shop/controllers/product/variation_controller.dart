import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/controllers/product/image_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/features/shop/models/product/product_variation_model.dart';

class VariationController extends GetxController {
  static VariationController get instance => Get.find();

  RxMap selectedAttributes = {}.obs;
  RxString variationStockStatus = "".obs;
  Rx<ProductVariationModel> selectedVariation =
      ProductVariationModel.empty().obs;

  //select attribute, and variation
  void onAttributeSelected(ProductModel product, attributName, attributeValue) {
    final selectedAttributes = Map<String, dynamic>.from(
      this.selectedAttributes,
    );

    // Saving values for both local and global use
    selectedAttributes[attributName] = attributeValue;
    this.selectedAttributes[attributName] = attributeValue;

    final selectedVariation = product.productVariations!.firstWhere(
      (variation) =>
          _isSameAttributeValues(variation.attributeValues, selectedAttributes),
      orElse: () => ProductVariationModel.empty(),
    );

    //show the selected Variation image as a Main Image
    if (selectedVariation.image.isNotEmpty) {
      ImageController.instance.selectedProductImage.value =
          selectedVariation.image;
    }

    //show selected variation quauntity
    if (selectedVariation.id.isNotEmpty) {
      final cartController = CartController.instance;

      int quantity = cartController.getVariationQuantityInCart(
        product.id!,
        selectedVariation.id,
      );
      cartController.productQuantityInCart.value = quantity;

      cartController.productQuantityInCart.refresh();
    }

    //Assign Selected Variation
    this.selectedVariation.value = selectedVariation;

    //Update selected product variation status
    getProductVariationStockStatus();
  }

  bool _isSameAttributeValues(
    Map<String, dynamic> variationAttributes,
    Map<dynamic, dynamic> selectedAttributes,
  ) {
    //if the selected attributes contains 3 attributes and current variation contains 2 then return.
    if (variationAttributes.length != selectedAttributes.length) return false;

    //if any of the attribute is different then return. e.g [Green, Large] x [Green, Small]
    for (final key in variationAttributes.keys) {
      if (variationAttributes[key] != selectedAttributes[key]) return false;
    }

    return true;
  }

  //check variation stock
  Set<String?> getAttributesAvailabilityVariation(
    List<ProductVariationModel> variations,
    String attributeName,
  ) {
    final availableVariationAttributeValues = variations
        .where(
          (variation) =>
              variation.attributeValues[attributeName] != null &&
              variation.attributeValues[attributeName]!.isNotEmpty &&
              variation.stock > 0,
        )
        .map((variation) => variation.attributeValues[attributeName])
        .toSet();

    return availableVariationAttributeValues;
  }

  String getVariationPrice() {
    return (selectedVariation.value.salePrice > 0
            ? selectedVariation.value.salePrice
            : selectedVariation.value.price)
        .toStringAsFixed(2);
  }

  //check Variation stock Status
  void getProductVariationStockStatus() {
    variationStockStatus.value = selectedVariation.value.stock > 0
        ? "In Stock"
        : "Out of Stock";
  }

  //reset selected attributes when switching products
  void resetSelectedAttributes() {
    selectedAttributes.clear();
    variationStockStatus.value = "";
    selectedVariation.value = ProductVariationModel.empty();
  }
}
