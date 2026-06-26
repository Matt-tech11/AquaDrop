import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aqua_drop/features/shop/models/brand/brand_model.dart';
import 'package:aqua_drop/features/shop/models/product/product_attribute_model.dart';
import 'package:aqua_drop/features/shop/models/product/product_variation_model.dart';
import 'package:aqua_drop/utils/formatters/formatters.dart';

class ProductModel {
  String? id;
  String title;
  int stock;
  double price;
  double salePrice;
  String thumbnail;
  bool? isFeatured;
  BrandModel? brand;
  String? description;
  String? categoryId;
  List<String>? images;
  String productType;
  List<ProductAttributeModel>? productAttributes;
  List<ProductVariationModel>? productVariations;
  String? sku;
  DateTime? date;

  ProductModel({
    this.id,
    required this.title,
    required this.stock,
    required this.price,
    required this.thumbnail,
    required this.productType,
    this.description,
    this.brand,
    this.salePrice = 0.0,
    this.isFeatured,
    this.sku,
    this.categoryId,
    this.productAttributes,
    this.date,
    this.images,
    this.productVariations,
  });

  static ProductModel empty() => ProductModel(
    title: "",
    stock: 0,
    price: 0,
    thumbnail: "",
    productType: "",
  );

  /// ✅ copyWith method
  ProductModel copyWith({
    String? id,
    String? title,
    int? stock,
    double? price,
    double? salePrice,
    String? thumbnail,
    bool? isFeatured,
    BrandModel? brand,
    String? description,
    String? categoryId,
    List<String>? images,
    String? productType,
    List<ProductAttributeModel>? productAttributes,
    List<ProductVariationModel>? productVariations,
    String? sku,
    DateTime? date,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      stock: stock ?? this.stock,
      price: price ?? this.price,
      salePrice: salePrice ?? this.salePrice,
      thumbnail: thumbnail ?? this.thumbnail,
      isFeatured: isFeatured ?? this.isFeatured,
      brand: brand ?? this.brand,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      images: images ?? this.images,
      productType: productType ?? this.productType,
      productAttributes: productAttributes ?? this.productAttributes,
      productVariations: productVariations ?? this.productVariations,
      sku: sku ?? this.sku,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "Id": id,
      "Title": title,
      "Stock": stock,
      "Price": price,
      "SalePrice": salePrice,
      "IsFeatured": isFeatured,
      "Thumbnail": thumbnail,
      "Description": description,
      "Brand": brand?.toJson(),
      "SKU": sku,
      "CategoryId": categoryId,
      "Images": images ?? [],
      "ProductAttributes": productAttributes
          ?.map((attr) => attr.toJson())
          .toList(),
      "ProductVariations": productVariations
          ?.map((variation) => variation.toJson())
          .toList(),
      "ProductType": productType,
      "Date": Formatters.formateDate(date),
    };
  }

  // from document
  factory ProductModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();
    if (data != null) {
      return ProductModel(
        id: document.id,
        title: data["Title"],
        stock: data["Stock"] ?? 0,
        price: (data["Price"] as num).toDouble(),
        salePrice: (data["SalePrice"] as num?)?.toDouble() ?? 0.0,
        isFeatured: data["IsFeatured"] ?? false,
        thumbnail: data["Thumbnail"] ?? "",
        description: data["Description"] ?? "",
        brand: BrandModel.fromJson((data["Brand"])),
        sku: data["SKU"] ?? "",
        categoryId: data["CategoryId"] ?? "",
        images: List<String>.from(data["Images"]),
        productAttributes: (data["ProductAttributes"] as List<dynamic>?)
            ?.map((attr) => ProductAttributeModel.fromJson(attr))
            .toList(),
        productVariations: (data["ProductVariations"] as List<dynamic>?)
            ?.map((variation) => ProductVariationModel.fromJson(variation))
            .toList(),
        productType: data["ProductType"] ?? "",
        date: (data["Date"] as Timestamp?)?.toDate(),
      );
    }
    return ProductModel.empty();
  }

  // from query
  factory ProductModel.fromQuerySnapshot(
    QueryDocumentSnapshot<Object?> document,
  ) {
    final data = document.data() as Map<String, dynamic>;
    return ProductModel(
      id: document.id,
      title: data["Title"],
      stock: data["Stock"] ?? 0,
      price: (data["Price"] as num).toDouble(),
      salePrice: (data["SalePrice"] as num?)?.toDouble() ?? 0.0,
      isFeatured: data["IsFeatured"] ?? false,
      thumbnail: data["Thumbnail"] ?? "",
      description: data["Description"] ?? "",
      brand: BrandModel.fromJson((data["Brand"])),
      sku: data["SKU"] ?? "",
      categoryId: data["CategoryId"] ?? "",
      images: List<String>.from(data["Images"]),
      productAttributes: (data["ProductAttributes"] as List<dynamic>?)
          ?.map((attr) => ProductAttributeModel.fromJson(attr))
          .toList(),
      productVariations: (data["ProductVariations"] as List<dynamic>?)
          ?.map((variation) => ProductVariationModel.fromJson(variation))
          .toList(),
      productType: data["ProductType"] ?? "",
      date: (data["Date"] as Timestamp?)?.toDate(),
    );
  }
}
