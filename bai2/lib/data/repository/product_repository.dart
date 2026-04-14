import 'dart:convert';

import '../models/product_model.dart';
import '../services/product_api_service.dart';

class ProductRepository {
  final ProductApiService apiService;

  ProductRepository({ProductApiService? apiService})
      : apiService = apiService ?? ProductApiService();

  Future<ProductModel> fetchProductById(int productId) async {
    final response = await apiService.getProductById(productId);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;
      return ProductModel.fromJson(data);
    }

    throw Exception(
      'Failed to load product detail. Status code: ${response.statusCode}',
    );
  }
}

