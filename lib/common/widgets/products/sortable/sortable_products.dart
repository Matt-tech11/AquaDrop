import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:aqua_drop/common/widgets/layout/grid_layout.dart';
import 'package:aqua_drop/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:aqua_drop/features/shop/controllers/all_producs_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';

class UniSortableProducts extends StatelessWidget {
  const UniSortableProducts({super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    controller.assignProducts(products);

    return Column(
      children: [
        //Dropdown
        DropdownButtonFormField(
          hint: const Text("Sort"),
          value: controller.selectedSortOption.value,
          decoration: const InputDecoration(prefixIcon: Icon(Iconsax.sort)),
          onChanged: (value) {
            controller.sortProducts(value!);
          },
          items:
              [
                    "Name",
                    "Higeher Price",
                    "Lower Price",
                    "Sale",
                    "Newest",
                    "Popularity",
                  ]
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
        ),
        const SizedBox(height: UniSizes.spaceBtwSection),

        //display products
        Obx(
          () => UniGridLayout(
            itemCount: controller.products.length,
            itemBuilder: (_, index) =>
                UniProductCardVertical(product: controller.products[index]),
          ),
        ),
      ],
    );
  }
}
