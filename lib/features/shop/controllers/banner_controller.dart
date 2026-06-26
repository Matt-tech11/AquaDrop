import 'package:get/get.dart';
import 'package:aqua_drop/data/repositories/banner/banner_repository.dart';
import 'package:aqua_drop/features/shop/models/banner/banner_model.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';

class BannerController extends GetxController {
  static BannerController get instance => Get.find();
  final _bannerRepository = Get.put(BannerRepository());

  final isLoading = false.obs;
  final carousalCurrentIndex = 0.obs;
  final RxList<BannerModel> banners = <BannerModel>[].obs;

  @override
  void onInit() {
    fetchBanners();
    super.onInit();
  }

  void updatePageIndicator(index) {
    carousalCurrentIndex.value = index;
  }

  //Fetch banners
  Future<void> fetchBanners() async {
    try {
      //show loader while loading categories
      isLoading.value = true;

      //fetch banners
      final banners = await _bannerRepository.fetchBanner();

      //Assign banners to obs
      this.banners.assignAll(banners);
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Oh Snap!", message: e.toString());
    } finally {
      //Remove
      isLoading.value = false;
    }
  }
}
