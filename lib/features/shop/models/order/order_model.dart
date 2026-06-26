import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:aqua_drop/features/personalization/models/address_model.dart';
import 'package:aqua_drop/features/shop/models/cart/cart_item_model.dart';
import 'package:aqua_drop/utils/constants/enums.dart';
import 'package:aqua_drop/utils/helpers/helper_functions.dart';

class OrderModel {
  final String id;
  final String userId;
  final OrderStatus status;
  final double totalAmount;
  final DateTime orderDate;
  final AddressModel? address;
  final DateTime? deliveryDate;
  final List<CartItemModel> items;

  OrderModel({
    required this.id,
    this.userId = "",
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    this.address,
    this.deliveryDate,
  });

  String get formattedOrderDate => HelperFunctions.getFormattedDate(orderDate);
  String get formattedDelievryDate => deliveryDate != null
      ? HelperFunctions.getFormattedDate(deliveryDate!)
      : "";
  String get orderStatusText => status == OrderStatus.delivered
      ? "Delivered"
      : status == OrderStatus.shipped
      ? "Order on the way"
      : "Processing";

  // Convert OrderModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'status': status.toString(),
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'deliveryDate': deliveryDate,
      'address': address?.toJson(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  // Create OrderModel from Firestore snapshot
  factory OrderModel.fromSnapshot(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return OrderModel(
      id: data["id"],
      userId: data['userId'],
      status: OrderStatus.values.firstWhere(
        (status) => status.toString() == data['status'],
      ),
      totalAmount: (data['totalAmount']).toDouble(),
      orderDate: (data['orderDate'] as Timestamp).toDate(),
      deliveryDate: data['deliveryDate'] != null
          ? (data['deliveryDate'] as Timestamp).toDate()
          : null,
      address: AddressModel.fromMap(data['address'] as Map<String, dynamic>),
      items: (data['items'] as List<dynamic>)
          .map((item) => CartItemModel.fromJson(item))
          .toList(),
    );
  }
}
