import 'dart:async';
import 'package:aqua_drop/data/repositories/payment/payment_repository.dart';
import 'package:aqua_drop/features/shop/models/payment/payment_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/utils/constants/api_constants.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/logging/logger.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';
import 'package:paystack_payment/paystack_payment.dart';

class PaymentController extends GetxController {
  static PaymentController get instance => Get.find();

  var secretKey = ApiConstants.PAYSTACK_SECERT_KEY;
  var publicKey = ApiConstants.PAYSTACK_PUBLIC_KEY;
  final _paymentRepo = PaymentRepository.instance;

  RxList<PaymentModel> paymentReceipts = <PaymentModel>[].obs;
  var isLoading = false.obs;

  Future<bool> makePayment({
    required String customerEmail,
    required String customerFullname,
    required String itemId,
    required double amount,
    required String category,
  }) async {
    var completer = Completer<bool>();
    bool isCompleted = false;

    final paystack = PaystackPayment(secretKey: secretKey);

    try {
      paystack.pay(
        email: customerEmail,
        context: Get.context!,
        amount: amount,
        currency: "GHS",
        onSuccess: (response) {
          if (isCompleted) return;
          isCompleted = true;
          final paymentInfo = PaymentModel(
            referenceId: response.reference,
            name: customerFullname.trim(),
            email: customerEmail,
            itemId: itemId,
            category: category,
            amount: amount,
            paidAt: Timestamp.now(),
            status: PaymentStatus.success.name,
          );
          _paymentRepo.savePaymentData(paymentInfo);
          UniLoaders.successSnackBar(message: response.message);
          UniLogger.info(response.message);
          completer.complete(true);
        },
        onError: (response) {
          if (isCompleted) return;
          isCompleted = true;
          Get.back();
          final paymentInfo = PaymentModel(
            referenceId: response.reference ?? "",
            name: customerFullname.trim(),
            email: customerEmail,
            itemId: itemId,
            category: category,
            amount: amount,
            paidAt: Timestamp.now(),
            status: PaymentStatus.failed.name,
          );
          _paymentRepo.savePaymentData(paymentInfo);
          UniLoaders.warningSnackBar(message: response.message);
          UniLoaders.errorSnackBar(
            title: "Payment Error",
            message: response.message,
          );
          UniLogger.error(response.message);
        },
        onCancel: (response) {
          if (isCompleted) return;
          isCompleted = true;
          Get.back();
          final paymentInfo = PaymentModel(
            referenceId: response.reference ?? "",
            name: customerFullname.trim(),
            email: customerEmail,
            itemId: itemId,
            category: category,
            amount: amount,
            paidAt: Timestamp.now(),
            status: PaymentStatus.cancelled.name,
          );
          _paymentRepo.savePaymentData(paymentInfo);
          UniLoaders.warningSnackBar(message: response.message);
          UniLogger.warning(response.message);
          completer.complete(false);
        },
      );
    } catch (e) {
      UniLoaders.errorSnackBar(title: "Payment Failed");
      UniLogger.error("Payment Error", e);
      completer.complete(false);
    }
    return completer.future;
  }

  fetchUserPaymentHistory() async {
    try {
      isLoading.value = true;
      paymentReceipts.value = await _paymentRepo.fetchUserPaymentData();
    } finally {
      isLoading.value = false;
    }
  }
}
