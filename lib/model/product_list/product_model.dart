import 'package:bloc_learn/model/product_list/reviews.dart';

class Product {
  final int id;
  final String? title;
  final double? price;
  final String? thumbnail;
  final String? category;
  final String? description;
  final double? rating;
  final String? brand;
  final String? returnPolicy;
  final String? warrantyInformation;
  final List<Review>? reviews;
  final List<String>? images;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.category,
    required this.brand,
    required this.description,
    required this.rating,
    required this.returnPolicy,
    required this.warrantyInformation,
    required this.reviews,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      category: json['category'],
      description: json['description'],
      rating: json['rating'],
      returnPolicy: json['returnPolicy'],
      brand: json['brand'],
      warrantyInformation: json['warrantyInformation'],
      reviews: json['reviews'] == null
          ? []
          : (json['reviews'] as List).map((e) => Review.fromJson(e)).toList(),
      images: json['images'] == null ? [] : List<String>.from(json['images']),
    );
  }
}
