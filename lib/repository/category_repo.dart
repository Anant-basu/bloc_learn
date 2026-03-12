import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/category/category_item.dart';


class CategoryRepository {
  final String url = "https://dummyjson.com/products/categories";

  Future<List<CategoryItem>> fetchCategories() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data
          .map((e) => CategoryItem.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }}
