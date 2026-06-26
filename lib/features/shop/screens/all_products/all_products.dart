import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/common/widgets/products/sortable/sortable_products.dart';
import 'package:aqua_drop/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:aqua_drop/features/shop/controllers/all_producs_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/cloud_helper.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({
    super.key,
    required this.title,
    this.query,
    this.futureMethod,
  });

  final String title;

  //Optional provide query or method to sort the product list
  final Query? query;
  final Future<List<ProductModel>>? futureMethod;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());

    return Scaffold(
      //AppBar
      appBar: UniAppBar(
        title: Text(title, style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UniSizes.defaultSpace),

          //Display products
          child: FutureBuilder(
            future: futureMethod ?? controller.fetchProducts(),
            builder: (context, snapshot) {
              //Check the state of the future builder
              const loader = UniVerticalProductShimmer();

              //Cloud loader
              final widget = UnicloudHelperFuctions.checkingMultipleRecordState(
                snapshot: snapshot,
                loader: loader,
              );

              //Return appropriate widget based on snapshot state
              if (widget != null) return widget;

              //recieve products
              final products = snapshot.data!;

              return UniSortableProducts(products: products);
            },
          ),
        ),
      ),
    );
  }
}
