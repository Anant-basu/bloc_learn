import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/product_list/product_model.dart';

class ProductApiService {
  Future<List<Product>> fetchProducts(String category) async {
    final url = 'https://dummyjson.com/products/category/$category';

    final response = await http.get(
      Uri.parse(url),
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['products'];
      return list.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
