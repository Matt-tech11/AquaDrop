import 'package:cloud_firestore/cloud_firestore.dart';
import 'cart_item_model.dart';

class CartModel {
  final String cartId;
  final List<CartItemModel> items;

  CartModel({
    required this.cartId,
    required this.items,
  });

  static CartModel empty() => CartModel(cartId: "", items: []);

  Map<String, dynamic> toJson() {
    return {
      "CartId": cartId,
      "Items": items.map((item) => item.toJson()).toList(),
    };
  }

  factory CartModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data();
    if (data != null) {
      return CartModel(
        cartId: data["CartId"] ?? "",
        items: (data["Items"] as List)
            .map((item) => CartItemModel.fromSnapshot(item))
            .toList(),
      );
    }
    return CartModel.empty();
  }
}
