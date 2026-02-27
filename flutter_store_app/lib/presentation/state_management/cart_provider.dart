import 'package:flutter/material.dart';
import 'package:flutter_store_app/data/repo/repo.dart';
import 'package:flutter_store_app/model/cart_model.dart';
import 'package:flutter_store_app/model/product_model.dart';

class CartProvider extends ChangeNotifier {
  final _repo = Repo();

  int get cartCount => _repo.getCartList.length;
  List<CartModel> get getCartList => _repo.getCartList;

  void addToCart(ProductModel product) {
    _repo.addItemToCart = product;
    notifyListeners();
  }

  double getTotalPrice() => _repo.getCartList.fold(
    0,
    (previousValue, element) =>
        previousValue + (element.product.price * element.quantity),
  );

  int getTotalItems() => _repo.getCartList.fold(
    0,
    (previousValue, element) => previousValue + element.quantity,
  );

  void incrementQuantity(int index) {
    _repo.getCartList[index].quantity++;
    notifyListeners();
  }

  void decrementQuantity(int index) {
    _repo.getCartList[index].quantity == 1
        ? removeItem(index)
        : _repo.getCartList[index].quantity--;
    notifyListeners();
  }

  void removeItem(int index) => _repo.removeCart(index);
}
