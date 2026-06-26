import 'package:flutter/material.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/device/device_utility.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class UniTabBar extends StatelessWidget implements PreferredSizeWidget {
  const UniTabBar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? UniColors.black : UniColors.white,
      child: TabBar(
        labelStyle: const TextStyle(fontSize: UniSizes.fontSizeSm),
        isScrollable: true,
        indicatorColor: UniColors.primary,
        labelColor: dark ? UniColors.white : UniColors.primary,
        unselectedLabelColor: UniColors.darkGrey,
        tabs: tabs,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(UniDeviceUtility.getAppBarHeight());
}
