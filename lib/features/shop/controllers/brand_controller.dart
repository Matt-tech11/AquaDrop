import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/authentication/brand/brand_repository.dart';
import 'package:aqua_drop/data/repositories/product/product_repository.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class BrandController extends GetxController {
  static BrandController get instance => Get.find();

  RxBool isLoading = true.obs;
  final RxList<BrandModel> featuredBrands = <BrandModel>[].obs;
  final RxList<BrandModel> allBrands = <BrandModel>[].obs;
  final brandRepository = Get.put(BrandRepository());

  @override
  void onInit() {
    getFeaturedBrands();
    super.onInit();
  }

  //Load brands
  Future<void> getFeaturedBrands() async {
    try {
      isLoading.value = true;

      final brands = await brandRepository.getAllBrands();

      //assign
      allBrands.assignAll(brands);
      featuredBrands.assignAll(
        allBrands.where((brand) => brand.isFeatured ?? false).take(4),
      );
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh snap!", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  //Get Brands for Category
  Future<List<BrandModel>> getBrandsForCategory(String categotyId) async {
    try {
      final brands = await brandRepository.getBrandsForCategory(categotyId);
      return brands;
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh snap!", message: e.toString());
      return [];
    }
  }

  //get Brand Specific product from data src
  Future<List<ProductModel>> getBrandProducts({
    required String brandId,
    int limit = -1,
  }) async {
    try {
      final products = await ProductRepository.instance.getProductsForBrand(
        brandId: brandId,
        limit: limit,
      );
      return products;
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh snap!", message: e.toString());
      return [];
    }
  }
}
