import 'dart:convert';

import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/local_storage/storage_utility.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class FavouritesController extends GetxController {
  static FavouritesController get instance => Get.find();

  final favourites = <String, bool>{}.obs;

  @override
  void onInit() {
    initFavourites();
    super.onInit();
  }

  //Method to initialize favourites by reading from the storage
  void initFavourites() {
    final json = UniLocalStorage.instance().readData("favourites");
    if (json != null) {
      final storedFavorites = jsonDecode(json) as Map<String, dynamic>;
      favourites.assignAll(
        storedFavorites.map((key, value) => MapEntry(key, value as bool)),
      );
    }
  }

  //check if it's in the favourites
  bool isFavourite(String productId) {
    return favourites[productId] ?? false;
  }

  void toggleFavouriteProduct(String productId) {
    //checks if the product is in favourites
    if (!favourites.containsKey(productId)) {
      //add to favourites
      favourites[productId] = true;
      //save changes
      saveFavouritiesToStorage();
      UniLoaders.customToast(
        message: "The product has been added to your Wishlist.",
      );
    } else {
      //then remove it
      UniLocalStorage.instance().removeData(productId);
      favourites.remove(productId);
      //save changes
      saveFavouritiesToStorage();
      favourites.refresh();
      UniLoaders.customToast(
        message: "The product was removed from your Wishlist.",
      );
    }
  }

  void saveFavouritiesToStorage() {
    final encodedFavourites = json.encode(favourites);
    UniLocalStorage.instance().saveData("favourites", encodedFavourites);
  }

  Future<List<ProductModel>> favouriteProducts() async {
    // filter featured products where their id exists in favourites.keys
    final favProducts = ProductController.instance.featuredProducts
        .where((product) => favourites.keys.contains(product.id))
        .toList();

    return favProducts;
  }
}
