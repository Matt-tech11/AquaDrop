import 'package:aqua_drop/features/personalization/controllers/user_controller.dart';
import 'package:aqua_drop/features/shop/controllers/payment_controller.dart';
import 'package:aqua_drop/utils/helpers/internet_manger.dart';
import 'package:aqua_drop/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/success_screen/success_screen.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/data/repositories/order/order_repository.dart';
import 'package:aqua_drop/features/personalization/controllers/address_controller.dart';
import 'package:aqua_drop/features/shop/controllers/cart_controller.dart';
import 'package:aqua_drop/features/shop/models/order/order_model.dart';
import 'package:aqua_drop/navigation_menu.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/constants/image_strings.dart';
import 'package:aqua_drop/utils/popups/fullscreen_loader.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';
import 'package:uuid/uuid.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  //
  final orderRepository = OrderRepository.instance;

  final currentUser = UserController.instance.user;

  var isLoading = false.obs;

  final selectedTown = ''.obs;
  final deliveryFee = 0.0.obs;

  final Map<String, double> townsWithFees = {
    "Ho": 5.0,
    "Sokode": 8.0,
    "Hohoe": 12.0,
    "Kpando": 10.0,
    "Kete-Krachi": 25.0,
    "Anloga": 15.0,
    "Aflao": 18.0,
    "Akatsi": 14.0,
    "Dzodze": 16.0,
    "Have": 9.0,
    "Peki": 11.0,
    "Adidome": 20.0,
    "Wli": 13.0,
    "Jasikan": 22.0,
    "Dambai": 28.0,
    // You can still keep Accra if you serve outside Volta
    "Accra": 30.0,
  };


  @override
  onReady() {
    ever(deliveryFee, (_) {
      calculateTotal(subtotal.value);
    });
    super.onReady();
  }

  RxDouble totalAmount = 0.0.obs;
  RxDouble subtotal = 0.0.obs;

  void selectTown(String town) {
    selectedTown.value = town;
    deliveryFee.value = townsWithFees[town] ?? 0.0;
  }

  void calculateTotal(double subtotal) {
    this.subtotal.value = subtotal;
    totalAmount.value =
        subtotal +
        deliveryFee.value +
        PricingCalculator.calculateTax(subtotal, "HO");
  }

  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders;
    } catch (e) {
      UniLoaders.warningSnackBar(message: e.toString());
      return [];
    }
  }

  //
  void processOrder(double totalAmount) async {
    final address = AddressController.instance.selectedAddress.value;
    try {
      if (isLoading.value) {
        UniLoaders.warningSnackBar(
          message: "Please be patient, we are processing your request...",
        );
        return;
      }

      isLoading.value = true;
      UniFullScreenLoader.openLoadingDialog(
        "Processing your order",
        UniImages.waterLoader,
      );

      final userId = AuthenticationRepository.instance.authUser!.uid;
      if (userId.isEmpty) return;

      if (!InternetManager.instance.isConnectedToInternet.value) {
        UniFullScreenLoader.stopLoading();
        UniLoaders.warningSnackBar(
          message: "No internet connection available!",
        );
        return;
      }
      //check address
      if (address.id!.isEmpty ||
          address.city.isEmpty ||
          address.region.isEmpty ||
          address.street.isEmpty) {
        UniFullScreenLoader.stopLoading();
        UniLoaders.warningSnackBar(message: "Please select your address!");
        return;
      }

      if (selectedTown.isEmpty) {
        UniFullScreenLoader.stopLoading();
        UniLoaders.warningSnackBar(
          message: "Please select your delivery location!",
        );
        return;
      }

      //  process payment
      final paymentSuccess = await PaymentController.instance.makePayment(
        customerEmail: currentUser.value.email.trim(),
        customerFullname: currentUser.value.fullName.trim(),
        itemId: Uuid().v4(),
        amount: totalAmount,
        category: "Water",
      );

      if (!paymentSuccess) {
        UniFullScreenLoader.stopLoading();
        return;
      }

      //add details
      final order = OrderModel(
        id: UniqueKey().toString(),
        userId: userId,
        status: OrderStatus.pending,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        address: AddressController.instance.selectedAddress.value,
        deliveryDate: DateTime.now().add(const Duration(days: 3)),
        items: CartController.instance.cartItems.toList(),
      );

      await orderRepository.saveOrder(order, userId);
      CartController.instance.clearCart();

      UniFullScreenLoader.stopLoading();

      Get.offAll(
        () => SuccessScreen(
          image: UniImages.successfulCheckout,
          title: "Payment Successful",
          subtitle: "Your item will be sent soon!",
          onPressed: () => Get.offAll(() => const NavigationMenu()),
        ),
      );
    } catch (e) {
      UniFullScreenLoader.stopLoading();
      UniLoaders.errorSnackBar(title: "Failed", message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
