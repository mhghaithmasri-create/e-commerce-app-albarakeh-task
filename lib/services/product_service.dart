import 'package:dio/dio.dart';
import 'package:e_commerce/core/constants/api_constants.dart';
import 'package:e_commerce/models/product_model.dart';

class ProductService {
  Future<List<ProductModel>?> getAllProducts({required int skip}) async {
    try {
      Response response = await Dio().get(
        "https://dummyjson.com/products?limit=${ApiConstants.limit}&skip=$skip",
      );
      if (response.statusCode == 200) {
        return List.generate(
          response.data["products"].length,
          (index) => ProductModel.fromMap(response.data["products"][index]),
        );
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<List<ProductModel>?> getBySearch(String query) async {
    try {
      Response response = await Dio().get(
        "https://dummyjson.com/products/search?q=$query",
      );
      // print(response.data);
      if (response.statusCode == 200) {
        // response.data contains a map with "products" key
        final data = response.data;
        if (data == null || data["products"] == null) {
          return [];
        }
        final List productsJson = data["products"] as List;
        return productsJson.map((e) => ProductModel.fromMap(e)).toList();
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
