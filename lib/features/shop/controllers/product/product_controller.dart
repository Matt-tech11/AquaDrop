import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/product/product_repository.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();
  final productRepository = Get.put(ProductRepository());

  //vars
  final isLoading = false.obs;

  RxString searchText = "".obs;

  RxList<ProductModel> filteredProducts = <ProductModel>[].obs;
  var selectedImages = <String>[].obs;
  RxList<ProductModel> featuredProducts = [
    ProductModel(
      id: "water_bag",
      title: "AquaDrop water bags",
      stock: 200,
      price: 8.0,
      salePrice: 7.0,
      thumbnail: "assets/images/products/water_bag.png",
      productType: ProductType.single.toString(),
      description: 
          "AquaDrop water bags is perfect for students daily water needs.",
      images: [
        "assets/images/products/water_bag1.png",
        "assets/images/products/water_bag2.png",
      ],
    ),
    ProductModel(
      id: "bottle",
      title: "AquaDrop bottle water",
      stock: 200,
      price: 25.0,
      salePrice: 22.0,
      thumbnail: "assets/images/products/bottle2.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop bottle water is perfect for your daily water needs. Made with high-quality materials, perfect to carry around.",
      images: [
        "assets/images/products/bottle.png",
        "assets/images/products/bottle1.png",
      ],
    ),
    ProductModel(
      id: "10L",
      title: "AquaDrop 10L",
      stock: 200,
      price: 35.0,
      salePrice: 33.0,
      thumbnail: "assets/images/products/10L.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop 10L container is perfect for your daily water needs. Made with high-quality materials, it ensures durability and safety.",
      images: [
        "assets/images/products/10L_1.png",
        "assets/images/products/10L_2.png",
      ],
    ),
    ProductModel(
      id: "20L",
      title: "AquaDrop 20L",
      stock: 200,
      price: 69.0,
      salePrice: 65.0,
      thumbnail: "assets/images/products/20L.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop 20L container is ideal for larger households. Its robust design guarantees long-lasting use and easy handling.",
      images: [
        "assets/images/products/20L_1.png",
        "assets/images/products/20L_2.png",
      ],
    ),
    ProductModel(
      id: "30L",
      title: "AquaDrop 30L",
      stock: 200,
      price: 89.0,
      salePrice: 85.0,
      thumbnail: "assets/images/products/30L.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop 30L container is designed for those who need more water storage. Its ergonomic design makes it easy to carry and pour.",
      images: [
        "assets/images/products/30L_1.png",
        "assets/images/products/30L_2.png",
      ],
    ),
    ProductModel(
      id: "50L",
      title: "AquaDrop 50L",
      stock: 200,
      price: 249.0,
      salePrice: 200.0,
      thumbnail: "assets/images/products/50L.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop 50L container is perfect for families. Its large capacity ensures you have enough water for all your needs.",
      images: [
        "assets/images/products/50L_1.png",
        "assets/images/products/50L_2.png",
      ],
    ),
    ProductModel(
      id: "100L",
      title: "AquaDrop 100L",
      stock: 200,
      price: 699.0,
      salePrice: 630.0,
      thumbnail: "assets/images/products/100L.png",
      productType: ProductType.single.toString(),
      description:
          "AquaDrop 100L container is the ultimate solution for water storage. Its sturdy build and large capacity make it perfect for any household.",
      images: ["assets/images/products/100L_1.png"],
    ),
  ].obs;

  @override
  void onInit() async {
    await fetchProducts();
    filteredProducts.assignAll(featuredProducts);
    ever(searchText, (_) => filterProducts());
    super.onInit();
  }

  void filterProducts() {
    if (searchText.isEmpty) {
      filteredProducts.assignAll(featuredProducts);
    } else {
      filteredProducts.assignAll(
        featuredProducts.where(
          (p) => p.title.toLowerCase().contains(searchText.value.toLowerCase()),
        ),
      );
    }

    super.onInit();
  }

  //fetch featured products
  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getProducts();
      featuredProducts.addAll(products);
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    } finally {
      //Remove
      isLoading.value = false;
    }
  }

  Future<List<ProductModel>> fetchAllFeaturedProducts() async {
    try {
      // return await productRepository.getFeaturedProducts();
      return featuredProducts;
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
      return [];
    }
  }

  //get product price
  String getProductPrice(ProductModel product) {
    double smallestPrice = double.infinity;
    double largestPrice = 0.0;

    //if no vavriations in price, return simple price
    if (product.productType == ProductType.single.toString()) {
      return (product.salePrice > 0.0 ? product.salePrice : product.price)
          .toStringAsFixed(2);
    } else {
      //Calculate the smallest and largest prices among variations

      for (var variation in product.productVariations!) {
        //Determine the price to consider(sale Price if available, otherwise regular price)
        double priceToConsider = variation.salePrice > 0.0
            ? variation.salePrice
            : variation.price;

        //update smallest and largest prices
        if (priceToConsider < smallestPrice) {
          smallestPrice = priceToConsider;
        }

        if (priceToConsider > largestPrice) {
          largestPrice = priceToConsider;
        }
      }

      //if smallest and largest prices are the same, return single price
      if (smallestPrice.isEqual(largestPrice)) {
        return largestPrice.toStringAsFixed(2);
      } else {
        return "${smallestPrice.toStringAsFixed(2)} - GHC ${largestPrice.toStringAsFixed(2)}";
      }
    }
  }

  //calculate Discount
  String? calculateSalePercentage(double orignalPrice, double? salePrice) {
    if (salePrice == null || salePrice <= 0.0) return null;
    if (orignalPrice <= 0.0) return null;

    double percentage = ((orignalPrice - salePrice) / orignalPrice) * 100;
    return percentage.toStringAsFixed(0);
  }

  //Check Product Stock Status
  String getProductStockStatus(int stock) {
    return stock > 0 ? "In Stock" : "Out of Stock";
  }
}
