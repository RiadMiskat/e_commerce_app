class ProductDetailsModel {
  final String id;
  final String title;
  final String description;
  final List<String> photos;
  final List<String> colors;
  final List<String> sizes;
  final int currentPrice;
  final String rating = '4.5';

  ProductDetailsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.photos,
    required this.colors,
    required this.sizes,
    required this.currentPrice,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> jsonData) {
    return ProductDetailsModel(
      id: jsonData['_id'],
      title: jsonData['title'],
      description: jsonData['description'],
      photos: jsonData['photos'].map((e) => e).toString() as List<String>,
      colors: jsonData['colors'].map((e) => e).toString() as List<String>,
      sizes: jsonData['sizes'].map((e) => e).toString() as List<String>,
      currentPrice: jsonData['current_price'],
    );
  }
}
