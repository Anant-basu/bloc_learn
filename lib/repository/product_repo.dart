

import '../api_services/product_api_service.dart';
import '../model/product_list/product_model.dart';

class ProductRepository {
  final ProductApiService apiService;

  ProductRepository(this.apiService);

  Future<List<Product>> getProducts(String category) {
    return apiService.fetchProducts(category);
  }
}
