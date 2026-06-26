import 'dart:io';

import 'package:aqua_drop/data/repositories/product/product_repository.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/features/shop/controllers/product/product_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart'; // for basename
import 'package:path_provider/path_provider.dart'; // for getApplicationDocumentsDirectory

class UploadProductController extends GetxController {
  // Form key
  final formKey = GlobalKey<FormState>();

  // Text controllers
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final priceController = TextEditingController();
  final salePriceController = TextEditingController();
  final stockController = TextEditingController();
  var selectedImages = <String>[].obs;

  // Reference to product controller
  final productController = ProductController.instance;

  void uploadProduct() async {
    if (formKey.currentState!.validate()) {
      if (selectedImages.isEmpty) {
        UniLoaders.errorSnackBar(
          title: "No Image",
          message: "Please pick at least one image",
        );
        return;
      }

      final product = ProductModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: titleController.text,
        description: descController.text,
        price: double.tryParse(priceController.text) ?? 0,
        salePrice: double.tryParse(salePriceController.text) ?? 0,
        stock: int.tryParse(stockController.text) ?? 0,
        thumbnail: selectedImages.first, // first becomes thumbnail
        productType: ProductType.single.toString(),
        images: selectedImages,
      );

      productController.featuredProducts.add(product);
      await ProductRepository.instance.saveNewProduct(product);
      UniLoaders.successSnackBar(
        title: "Success",
        message: "Product Uploaded!",
      );

      formKey.currentState!.reset();
      clearFields();
    } else {
      UniLoaders.errorSnackBar(
        title: "Oh snap",
        message: "Please make sure you provided everything needed",
      );
    }
  }

  Future<void> pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();

    if (images.isNotEmpty) {
      selectedImages.clear();

      // Save images to app's documents directory
      final appDir = await getApplicationDocumentsDirectory();
      final saveDir = Directory("${appDir.path}/uploaded_images");
      if (!await saveDir.exists()) {
        await saveDir.create(recursive: true);
      }

      for (var img in images) {
        final fileName = basename(img.path);
        final savedFile = await File(
          img.path,
        ).copy("${saveDir.path}/$fileName");
        selectedImages.add(savedFile.path);
      }
    }
  }

  void clearFields() {
    titleController.clear();
    descController.clear();
    priceController.clear();
    salePriceController.clear();
    stockController.clear();
    selectedImages.clear();
  }

  @override
  void onClose() {
    titleController.dispose();
    descController.dispose();
    priceController.dispose();
    salePriceController.dispose();
    stockController.dispose();
    super.onClose();
  }
}

class UploadProducts extends StatelessWidget {
  UploadProducts({super.key});

  final controller = Get.put(UploadProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: ListView(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller.titleController,
                      decoration: const InputDecoration(
                        labelText: "Product Title",
                      ),
                      validator: (value) =>
                          value!.isEmpty ? "Enter product title" : null,
                    ),
                  ),
                  SizedBox(width: UniSizes.spaceBtwInputFields),
                  Expanded(
                    child: TextFormField(
                      controller: controller.priceController,
                      decoration: const InputDecoration(labelText: "Price"),
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                          value!.isEmpty ? "Enter price" : null,
                    ),
                  ),
                ],
              ),
              SizedBox(height: UniSizes.spaceBtwInputFields),
              TextFormField(
                controller: controller.descController,
                decoration: const InputDecoration(labelText: "Description"),
                maxLines: 3,
                validator: (value) =>
                    value!.isEmpty ? "Enter product description" : null,
              ),
              SizedBox(height: UniSizes.spaceBtwInputFields),
              TextFormField(
                controller: controller.salePriceController,
                decoration: const InputDecoration(labelText: "Sale Price"),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: UniSizes.spaceBtwInputFields),

              TextFormField(
                controller: controller.stockController,
                decoration: const InputDecoration(labelText: "Stock"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Enter stock quantity" : null,
              ),
              SizedBox(height: UniSizes.spaceBtwInputFields),
              // Thumbnail Picker Container
              GestureDetector(
                onTap: () => controller.pickImages(), // Open gallery picker
                child: Obx(() {
                  return Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: controller.selectedImages.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image, size: 40, color: Colors.grey),
                                SizedBox(height: 8),
                                Text("Tap to select images"),
                              ],
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              File(
                                controller.selectedImages.first,
                              ), // Thumbnail
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                  );
                }),
              ),

              SizedBox(height: UniSizes.spaceBtwSection),
              ElevatedButton(
                onPressed: controller.uploadProduct,
                child: const Text("Upload Product"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
