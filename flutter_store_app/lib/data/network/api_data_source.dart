import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_store_app/data/network/api_endpoints.dart';

class ApiDataSource {
  ApiDataSource._();

  static final ApiDataSource _instance = ApiDataSource._();

  factory ApiDataSource() => _instance;

  final Dio dio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseProducts));

  Future<List> loadAllProducts() async => await dio
      .get(ApiEndpoints.allProducts)
      .then((response) {
        if (response.statusCode != 200) return [];
        return response.data;
      })
      .onError((error, stackTrace) {
        log(error.toString());
      });

      Future<Map<String, dynamic>> loadSingleProducts(int id) async => await dio
      .get(ApiEndpoints.singleProduct+id.toString())
      .then((response) {
        if (response.statusCode != 200) return [];
        return response.data;
      })
      .onError((error, stackTrace) {
        log(error.toString());
      });
}
