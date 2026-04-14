import 'package:http/http.dart' as http;

import '../../utils/constants.dart';

class ProductApiService {
  Future<http.Response> getProductById(int productId) async {
    return http.get(
      Uri.parse('${AppConstants.productBaseUrl}/products/$productId'),
      headers: {
        'Accept': 'application/json',
      },
    );
  }
}

