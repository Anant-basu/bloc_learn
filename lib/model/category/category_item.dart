class CategoryItem {

  final String slug;
  final String name;
  final String url;

  CategoryItem({
    required this.slug,
    required this.name,
    required this.url
  });

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      slug: json['slug'] ?? '',
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'url': url,
    };
  }
}
