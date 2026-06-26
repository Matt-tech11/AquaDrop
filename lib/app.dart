import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/bindings/general_bindings.dart';
// ignore: unused_import
import 'package:aqua_drop/features/authentication/screens/onboarding/onboarding.dart';
import 'package:aqua_drop/route/app_routes.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      //Defining themes for app
      themeMode: ThemeMode.light,
      theme: UniAppTheme.lightTheme,

      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,

      debugShowCheckedModeBanner: false,

      //Simple loader while Authentication Repo is deciding what to show
      home: const Scaffold(
        backgroundColor: UniColors.primary,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      ),
    );
  }
}
