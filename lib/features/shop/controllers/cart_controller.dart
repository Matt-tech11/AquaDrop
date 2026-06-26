import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/controllers/product/variation_controller.dart';
import 'package:aqua_drop/features/shop/models/cart/cart_item_model.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/local_storage/storage_utility.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  //vars
  RxInt noOfCartItems = 0.obs;
  RxInt productQuantityInCart = 0.obs;
  RxDouble totalCartPrice = 0.0.obs;
  RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final variationController = VariationController.instance;

  @override
  onReady() {
    loadCartItems();
    super.onReady();
  }

  //add to cart
  void addToCart(ProductModel product) {
    //Quantity check
    if (productQuantityInCart.value < 1) {
      UniLoaders.customToast(message: "Select Quantity");
      return;
    }
    //Variation Selected?
    if (product.productType == ProductType.variable.toString() &&
        variationController.selectedVariation.value.id.isEmpty) {
      UniLoaders.customToast(message: "Select Variation");
      return;
    }

    //check out of stock status
    if (product.productType == ProductType.variable.toString()) {
      if (variationController.selectedVariation.value.stock < 1) {
        UniLoaders.warningSnackBar(
          message: "Selected Variation is out of stock",
        );
        return;
      }
    } else {
      if (product.stock < 1) {
        UniLoaders.warningSnackBar(message: "Selected Product is out of stock");
        return;
      }
    }

    final selectedCartItem = convertToCartItem(
      product,
      productQuantityInCart.value,
    );

    //check if already added in the Cart
    int index = cartItems.indexWhere(
      (cartItem) =>
          cartItem.productId == selectedCartItem.productId &&
          cartItem.variationId == selectedCartItem.variationId,
    );

    if (index >= 0) {
      //This quantity is already added or Updated/Removed from the Cart
      cartItems[index].quantity = selectedCartItem.quantity;
    } else {
      //add new cart item
      cartItems.add(selectedCartItem);
    }

    updateCart();
    UniLoaders.customToast(message: "Your Product has been added to the Cart.");
  }

  void addOneToCart(CartItemModel item) {
    int index = cartItems.indexWhere(
      (cartItem) =>
          cartItem.productId == item.productId &&
          cartItem.variationId == item.variationId,
    );

    if (index >= 0) {
      cartItems[index].quantity += 1;
    } else {
      //add new cart item
      cartItems.add(item);
    }

    updateCart();
  }

  void removeOneToCart(CartItemModel item) {
    int index = cartItems.indexWhere(
      (cartItem) =>
          cartItem.productId == item.productId &&
          cartItem.variationId == item.variationId,
    );

    if (index >= 0) {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity -= 1;
      } else {
        //remove new cart item
        cartItems[index].quantity == 1
            ? removeFromCartDialog(index)
            : cartItems.removeAt(index);
      }
      updateCart();
    }
  }

  removeFromCartDialog(index) {
    Get.defaultDialog(
      title: "Remove Product",
      middleText: "Are you sure you want to remove this product?",
      onConfirm: () {
        cartItems.removeAt(index);
        updateCart();
        UniLoaders.customToast(message: "Product removed from the Cart.");
        Get.back();
      },
      onCancel: () => Get.back(),
    );
  }

  //converts from product to cartItem
  CartItemModel convertToCartItem(ProductModel product, int quantity) {
    if (product.productType == ProductType.single.toString()) {
      //Reset variation in case of single product type
      variationController.resetSelectedAttributes();
    }

    final variation = variationController.selectedVariation.value;
    final isVariation = variation.id.isNotEmpty;

    final price = isVariation
        ? variation.salePrice > 0.0
              ? variation.salePrice
              : variation.price
        : product.salePrice > 0.0
        ? product.salePrice
        : product.price;

    return CartItemModel(
      productId: product.id!,
      title: product.title,
      quantity: quantity,
      price: price,
      variationId: variation.id,
      image: product.thumbnail,
      brandName: product.brand != null ? product.brand!.name : "",
      selectedVariation: isVariation ? variation.attributeValues : null,
    );
  }

  void updateCart() {
    updateCartTotals();
    saveCartItems();
    cartItems.refresh();
  }

  void updateCartTotals() {
    double calculatedTotalPrice = 0.0;
    int calculatedNoOfItems = 0;

    for (var item in cartItems) {
      calculatedTotalPrice += (item.price) * item.quantity.toDouble();
      calculatedNoOfItems += item.quantity;
    }

    totalCartPrice.value = calculatedTotalPrice;
    noOfCartItems.value = calculatedNoOfItems;
  }

  void saveCartItems() {
    final cartItemStrings = cartItems.map((item) => item.toJson()).toList();
    UniLocalStorage.instance().saveData("cartItems", cartItemStrings);
  }

  void loadCartItems() {
    final cartItemStrings = UniLocalStorage.instance().readData<List<dynamic>>(
      "cartItems",
    );
    if (cartItemStrings != null) {
      cartItems.assignAll(
        cartItemStrings.map(
          (item) => CartItemModel.fromJson(item as Map<String, dynamic>),
        ),
      );
      updateCartTotals();
    }
  }

  int getProductQuantityInCart(String productId) {
    final foundItem = cartItems
        .where((item) => item.productId == productId)
        .fold(0, (previousValue, element) => previousValue + element.quantity);
    return foundItem;
  }

  int getVariationQuantityInCart(String productId, String variationId) {
    final foundItem = cartItems.firstWhere(
      (item) => item.productId == productId && item.variationId == variationId,
      orElse: () => CartItemModel.empty(),
    );

    return foundItem.quantity;
  }

  void clearCart() {
    productQuantityInCart.value = 0;
    cartItems.clear();
    updateCart();
  }

  void updateAlreadyAddedProductCount(ProductModel product) {
    if (product.productType == ProductType.single.toString()) {
      productQuantityInCart.value = getProductQuantityInCart(product.id!);
    } else {
      final variationId = variationController.selectedVariation.value.id;
      if (variationId.isNotEmpty) {
        productQuantityInCart.value = getVariationQuantityInCart(
          product.id!,
          variationId,
        );
      } else {
        productQuantityInCart.value = 0;
      }
    }
  }
}
