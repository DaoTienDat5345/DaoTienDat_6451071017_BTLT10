import '../data/models/product_model.dart';
import '../data/repository/product_repository.dart';

class ProductController {
  final ProductRepository repository;

  ProductController({ProductRepository? repository})
      : repository = repository ?? ProductRepository();

  Future<ProductModel> getProductDetail(int productId) {
    return repository.fetchProductById(productId);
  }
}

