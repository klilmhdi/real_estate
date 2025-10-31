class EstateModel {
  final String id;
  final String title;
  final double price;
  final String location;
  final String imageUrl;
  final int bedrooms;
  final int bathrooms;
  final int area;
  final bool isFavorite;
  final DateTime dateAdded;
  final String description;
  final List<String> features;

  EstateModel({
    required this.id,
    required this.title,
    required this.price,
    required this.location,
    required this.imageUrl,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    this.isFavorite = false,
    required this.dateAdded,
    required this.description,
    this.features = const [],
  });

  String get formattedPrice {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(1)} مليون ر.س';
    } else if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(1)} ألف ر.س';
    }
    return '${price.toStringAsFixed(0)} ر.س';
  }

  EstateModel copyWith({
    String? id,
    String? title,
    double? price,
    String? location,
    String? imageUrl,
    int? bedrooms,
    int? bathrooms,
    int? area,
    bool? isFavorite,
    DateTime? dateAdded,
    String? description,
    List<String>? features,
  }) {
    return EstateModel(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      location: location ?? this.location,
      imageUrl: imageUrl ?? this.imageUrl,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      area: area ?? this.area,
      isFavorite: isFavorite ?? this.isFavorite,
      dateAdded: dateAdded ?? this.dateAdded,
      description: description ?? this.description,
      features: features ?? this.features,
    );
  }
}
