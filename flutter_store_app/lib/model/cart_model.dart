import 'package:flutter_store_app/model/product_model.dart';

class CartModel {
  final int id;
  final int userId;
  int quantity;
  final ProductModel product;

  CartModel({
    required this.id,
    required this.userId,
    required this.quantity,
    required this.product,
  });
}
