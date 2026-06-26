import 'package:aqua_drop/data/repositories/order/order_repository.dart';
import 'package:aqua_drop/data/repositories/payment/payment_repository.dart';
import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/features/shop/controllers/order_controller.dart';
import 'package:aqua_drop/features/shop/controllers/payment_controller.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/personalization/controllers/address_controller.dart';
import 'package:aqua_drop/features/shop/controllers/product/variation_controller.dart';
import 'package:aqua_drop/utils/helpers/network_manager.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(NetworkManager());
    Get.put(VariationController());

    Get.put(UserController());
    Get.put(ProductController());

    Get.put(OrderRepository());
    Get.put(PaymentRepository());

    Get.put(PaymentController());
    Get.put(OrderController());
    Get.put(AddressController());
  }
}
