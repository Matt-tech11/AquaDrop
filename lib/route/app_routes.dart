import 'package:get/get.dart';
import 'package:aqua_drop/features/authentication/screens/login/login.dart';
import 'package:aqua_drop/features/authentication/screens/onboarding/onboarding.dart';
import 'package:aqua_drop/features/authentication/screens/password_config/forget_password.dart';
import 'package:aqua_drop/features/authentication/screens/signup/signup.dart';
import 'package:aqua_drop/features/authentication/screens/signup/verify_email.dart';
import 'package:aqua_drop/features/personalization/screens/address/address.dart';
import 'package:aqua_drop/features/personalization/screens/profile/profile.dart';
import 'package:aqua_drop/features/personalization/screens/settings/settings.dart';
import 'package:aqua_drop/features/shop/screens/brand/all_brands.dart';
import 'package:aqua_drop/features/shop/screens/cart/cart.dart';
import 'package:aqua_drop/features/shop/screens/checkout/checkout.dart';
import 'package:aqua_drop/features/shop/screens/order/order.dart';
import 'package:aqua_drop/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:aqua_drop/features/shop/screens/wishlist/wishlist.dart';
import 'package:aqua_drop/navigation_menu.dart';

import 'package:aqua_drop/route/routes.dart';

class AppRoutes {
  static final pages = [
    GetPage(name: UniRoutes.home, page: () => const NavigationMenu()),
    GetPage(name: UniRoutes.favourites, page: () => const FavoriteScreen()),
    GetPage(name: UniRoutes.settings, page: () => const SettingsScreen()),
    GetPage(
      name: UniRoutes.productReviews,
      page: () => const ProductReviewsScreen(),
    ),
    // GetPage(name: UniRoutes.productDetail, page: () => const ProductDetailsScreen()),
    GetPage(name: UniRoutes.order, page: () => const OrderScreen()),
    GetPage(name: UniRoutes.checkout, page: () => const CheckoutScreen()),
    GetPage(name: UniRoutes.cart, page: () => const CartScreen()),
    GetPage(name: UniRoutes.allBrand, page: () => const AllBrandsScreen()),
    // GetPage(name: UniRoutes.allProducts, page: () => const AllProductsScreen()),
    GetPage(name: UniRoutes.userProfile, page: () => const ProfileScreen()),
    GetPage(name: UniRoutes.userAddress, page: () => const UserAddressScreen()),
    GetPage(name: UniRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: UniRoutes.signin, page: () => const LoginScreen()),
    GetPage(name: UniRoutes.forgetPassword, page: () => const ForgetPassword()),
    GetPage(name: UniRoutes.onBoarding, page: () => const OnBoardingScreen()),
    GetPage(name: UniRoutes.verifyEmail, page: () => const VerifyEmailScreen()),

    //Can add more
  ];
}
