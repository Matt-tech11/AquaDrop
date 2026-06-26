import 'package:aqua_drop/common/widgets/appbar/appbar.dart';
import 'package:aqua_drop/data/repositories/product/product_repository.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ModifyProductController extends GetxController {
  final ProductModel product;

  TextEditingController nameController = TextEditingController();
  TextEditingController stockController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController salePriceController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  // Editable list of images
  RxList<String> images = <String>[].obs;

  ModifyProductController(this.product);

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController(text: product.title);
    stockController = TextEditingController(text: product.stock.toString());
    priceController = TextEditingController(text: product.price.toString());
    salePriceController = TextEditingController(
      text: product.salePrice.toString(),
    );
    descriptionController = TextEditingController(text: product.description);
    images.assignAll(product.images!.toList());
  }

  @override
  void onClose() {
    nameController.dispose();
    stockController.dispose();
    priceController.dispose();
    salePriceController.dispose();
    descriptionController.dispose();
    super.onClose();
  }

  void saveChanges() {
    final updatedProduct = product.copyWith(
      title: nameController.text,
      stock: int.tryParse(stockController.text) ?? product.stock,
      price: double.tryParse(priceController.text) ?? product.price,
      salePrice: double.tryParse(salePriceController.text) ?? product.salePrice,
      description: descriptionController.text,
      images: images.toList(),
    );
    // Example: update via product controller
    ProductRepository.instance.updateProduct(updatedProduct);

    Get.back(result: updatedProduct);
    Get.snackbar(
      "Success",
      "Product updated successfully!",
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void addImage(String path) {
    images.add(path);
  }

  void removeImage(int index) {
    images.removeAt(index);
  }
}

class ModifyProduct extends StatelessWidget {
  final ProductModel product;
  const ModifyProduct({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ModifyProductController(product));

    return Scaffold(
      appBar: UniAppBar(
        showBackArrow: true,
        title: Text(
          "Modify Product",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTextField(controller.nameController, "Product Name"),
            const SizedBox(height: UniSizes.spaceBtwItems),

            _buildTextField(
              controller.stockController,
              "Stock",
              inputType: TextInputType.number,
            ),
            const SizedBox(height: UniSizes.spaceBtwItems),

            _buildTextField(
              controller.priceController,
              "Price",
              inputType: TextInputType.number,
            ),
            const SizedBox(height: UniSizes.spaceBtwItems),

            _buildTextField(
              controller.salePriceController,
              "Sale Price",
              inputType: TextInputType.number,
            ),
            const SizedBox(height: UniSizes.spaceBtwItems),

            _buildTextField(
              controller.descriptionController,
              "Description",
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            // ✅ Editable images list
            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Images"),
                  const SizedBox(height: 8),
                  ...List.generate(
                    controller.images.length,
                    (index) => ListTile(
                      leading: Image.asset(
                        controller.images[index],
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                      title: Text(controller.images[index]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => controller.removeImage(index),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                      label: const Text("Add Image"),
                    ),
                  ),
                ],
              ),
            ),

            // ✅ Save button
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(UniSizes.defaultSpace),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(UniSizes.md),
              ),
            ),
            onPressed: controller.saveChanges,
            child: const Text(
              "Save Changes",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    TextInputType inputType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: inputType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
