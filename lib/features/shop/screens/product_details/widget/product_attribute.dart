import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:aqua_drop/common/widgets/chips/choice_chip.dart';
import 'package:aqua_drop/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:aqua_drop/common/widgets/text/product_price_text.dart';
import 'package:aqua_drop/common/widgets/text/product_title_text.dart';
import 'package:aqua_drop/common/widgets/text/section_heading.dart';
import 'package:aqua_drop/features/shop/controllers/product/variation_controller.dart';
import 'package:aqua_drop/features/shop/models/product/product_model.dart';
import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:aqua_drop/utils/constants/sizes.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class ProductAttribute extends StatelessWidget {
  const ProductAttribute({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VariationController());
    final isDark = HelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Selected Attribute Pricing & Description
        Obx(
          () => controller.selectedVariation.value.id.isNotEmpty
              ? UniRoundedContainer(
                  padding: const EdgeInsets.all(UniSizes.md),
                  backgroundColor: isDark
                      ? UniColors.darkerGrey
                      : UniColors.grey,
                  child: Column(
                    children: [
                      //Title, Price and Stock Status
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const UniSectionHeading(
                            isSmall: false,
                            title: "Variation",
                            showActionButton: false,
                          ),
                          const SizedBox(height: UniSizes.spaceBtwItems / 2),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  const UniProductTitleText(
                                    title: "Price:",
                                    isSmallSize: true,
                                  ),
                                  const SizedBox(
                                    width: UniSizes.spaceBtwItems / 2,
                                  ),

                                  //actual price
                                  if (controller
                                          .selectedVariation
                                          .value
                                          .salePrice >
                                      0)
                                    UniProductPriceText(
                                      isLarge: false,
                                      price: controller
                                          .selectedVariation
                                          .value
                                          .price
                                          .toStringAsFixed(2),
                                      lineThrough: true,
                                    ),

                                  //sale price
                                  const SizedBox(
                                    width: UniSizes.spaceBtwItems / 1.1,
                                  ),
                                  UniProductPriceText(
                                    isLarge: false,
                                    price: controller.getVariationPrice(),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  const UniProductTitleText(
                                    title: "Stock:",
                                    isSmallSize: true,
                                  ),
                                  const SizedBox(
                                    width: UniSizes.spaceBtwItems / 2,
                                  ),
                                  Text(
                                    controller.variationStockStatus.value,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelLarge,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: UniSizes.spaceBtwItems / 2),
                      //Variation Description can go here if needed
                      UniProductTitleText(
                        title:
                            controller.selectedVariation.value.description ??
                            "No description...",
                        maxLines: 4,
                        isSmallSize: true,
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(height: UniSizes.spaceBtwItems),

        //Attribute
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: product.productAttributes!
              .map(
                (attribute) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UniSectionHeading(
                      title: attribute.name ?? "",
                      showActionButton: false,
                    ),
                    const SizedBox(height: UniSizes.spaceBtwItems / 2),
                    Obx(
                      () => Wrap(
                        spacing: 8,
                        children: attribute.values!.map((attributeValue) {
                          //get
                          final isSelected =
                              controller.selectedAttributes[attribute.name] ==
                              attributeValue;

                          final available = controller
                              .getAttributesAvailabilityVariation(
                                product.productVariations!,
                                attribute.name!,
                              )
                              .contains(attributeValue);

                          return UniChoiceChip(
                            text: attributeValue,
                            selected: isSelected,
                            onSelected: available
                                ? (selected) {
                                    if (selected && available) {
                                      controller.onAttributeSelected(
                                        product,
                                        attribute.name ?? "",
                                        attributeValue,
                                      );
                                    }
                                  }
                                : null,
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
