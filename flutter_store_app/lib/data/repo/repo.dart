import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter_store_app/data/network/api_data_source.dart';
import 'package:flutter_store_app/model/cart_model.dart';
import 'package:flutter_store_app/model/product_model.dart';

class Repo {
  Repo._();
  static final Repo _instance = Repo._();

  final List<ProductModel> _productsList = [];
  final List<CartModel> _cart = [];

  factory Repo() => _instance;

  List<ProductModel> get getProductsList => _productsList;
  List<CartModel> get getCartList => _cart;

  void removeCart(int index) => _cart.removeAt(index);

  set addItemToCart(ProductModel product) => isItemInCart(product.id)
      ? _cart.map((element) {
          if (element.product.id == product.id) {
            element.quantity++;
            return;
          }
        }).toList()
      : _cart.add(
          CartModel(
            id: math.Random().nextInt(999999),
            userId: 0,
            quantity: 1,
            product: product,
          ),
        );

  bool isItemInCart(int id) => _cart.any((element) => element.product.id == id);

  Future<void> loadProducts() async => await ApiDataSource()
      .loadAllProducts()
      .then((jsonList) {
        if (jsonList.isEmpty) return;
        jsonList
            .map((item) => _productsList.add(ProductModel.fromJson(item)))
            .toList();
        log('add products to repo');
      })
      .onError((error, stackTrace) {
        log(error.toString());
      });

  Future<ProductModel?> loadSingleProduct(int id) async => await ApiDataSource()
      .loadSingleProducts(id)
      .then((map) => ProductModel.fromJson(map));
}
