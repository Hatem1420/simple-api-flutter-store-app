import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_store_app/data/repo/repo.dart';
import 'package:flutter_store_app/model/product_model.dart';

class ProductProvider extends ChangeNotifier {
  ProductProvider() {
    startLoadingData();
  }

  bool isLoading = true;
  final Repo _repo = Repo();
  ProductModel? singleProductInfo;

  List<ProductModel> get getAllProducts => _repo.getProductsList;

  Future<void> startLoadingData() async =>
      await _repo.loadProducts().then((value) {
        isLoading = false;
        log(getAllProducts.toString());
        notifyListeners();
      });

  Future<void> loadProduct(int id) async =>
      await _repo.loadSingleProduct(id).then((product) {
        singleProductInfo = product;
        notifyListeners();
      });
}
