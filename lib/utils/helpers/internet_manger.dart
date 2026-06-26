import 'dart:async';

import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class InternetManager extends GetxController {
  static InternetManager get instance => Get.find();
  RxBool isConnectedToInternet = true.obs;
  RxBool isRetrying = false.obs;
  StreamSubscription? _internetStreamSubscription;
  Timer? _delayTimer;

  @override
  void onInit() {
    super.onInit();
    subscribeToInternet();
  }

  subscribeToInternet() {
    _internetStreamSubscription =
        InternetConnection().onStatusChange.listen((InternetStatus status) {
      switch (status) {
        case InternetStatus.connected:
          _delayTimer?.cancel();
          isConnectedToInternet.value = true;
          break;
        case InternetStatus.disconnected:
          _delayTimer?.cancel();
          _delayTimer = Timer(const Duration(seconds: 6), () {
            isConnectedToInternet.value = false;
          });
          break;
      }
    });
  }

  Future<void> checkConnectionManually() async {
    isRetrying.value = true;
    final status = await InternetConnection().hasInternetAccess;
    isConnectedToInternet.value = status;
    isRetrying.value = false;
  }

  @override
  void onClose() {
    _internetStreamSubscription?.cancel();
    _delayTimer?.cancel();
    super.onClose();
  }
}
