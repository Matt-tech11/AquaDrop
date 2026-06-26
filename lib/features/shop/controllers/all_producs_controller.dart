import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/product/product_repository.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class AllProductsController extends GetxController {
  static AllProductsController get instance => Get.find();
  final repository = ProductRepository.instance;

  final RxString selectedSortOption = "Name".obs;
  RxList<ProductModel> products = <ProductModel>[].obs;

  Future<List<ProductModel>> fetchProducts() async {
    try {
      final products = ProductController.instance.featuredProducts;

      return products;
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
      return [];
    }
  }

  void sortProducts(String sortOption) {
    selectedSortOption.value = sortOption;

    switch (sortOption) {
      case "Name":
        products.sort((a, b) => a.title.compareTo(b.title));
        break;
      case "Higeher Price":
        products.sort((a, b) => b.price.compareTo(a.price));
        break;
      case "Lower Price":
        products.sort((a, b) => a.title.compareTo(b.title));
        break;
      case "Sale":
        products.sort((a, b) {
          if (b.salePrice > 0) {
            return b.salePrice.compareTo(a.salePrice);
          } else if (a.salePrice > 0) {
            return -1;
          } else {
            return 1;
          }
        });
        break;
      default:
        products.sort((a, b) => a.title.compareTo(b.title));
        break;
    }
  }

  void assignProducts(List<ProductModel> products) {
    //Assign products to 'products' List
    this.products.assignAll(products);
    sortProducts("Name");
  }
}
