import 'package:aqua_drop/utils/helpers/internet_manger.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:aqua_drop/app.dart';
import 'package:aqua_drop/data/repositories/authentication/authentication_repository.dart';
import 'package:aqua_drop/firebase_options.dart';
// import 'package:aqua_drop/utils/local_storage/storage_utility.dart';

Future<void> main() async {
  //Added Widgets Binding
  final WidgetsBinding widgetsBinding =
      WidgetsFlutterBinding.ensureInitialized();

  // Init Local Storage
  await GetStorage.init();
  Get.put(InternetManager());

  // Await Splash until other items load
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  //-- Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((FirebaseApp value) => Get.put(AuthenticationRepository()));

  //Todo: Initialize Authentication

  runApp(const App());
}
